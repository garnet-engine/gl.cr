module GL
  # :nodoc:
  # Allocated when the resource is created, so finalization only links a node.
  class Deletion
    property next : Deletion?
    getter action : Proc(Nil)

    def initialize(@action)
    end
  end

  # Defines shared lifetime handling for context-bound GL resource wrappers.
  #
  # An owning wrapper schedules native deletion on its original `Context`.
  # A borrowed wrapper leaves the native handle under the caller's ownership.
  module OwnedResource
    # Returns the dispatcher associated with this resource.
    getter native_context : Context = Context.current
    @owned = true
    @deleted = false
    @deletion : Deletion?
    @references = [] of OwnedResource
    # Resources retained per named binding slot (a VAO's element buffer, its
    # attribute sources). Rebinding a slot replaces what it held.
    @slots : Hash(String, OwnedResource)? = nil

    # :nodoc:
    def native_context=(value : Context)
      @native_context = value
    end

    # :nodoc:
    def owned=(value : Bool)
      @owned = value
    end

    protected def prepare_deletion(name : String, handle : UInt32, single = false)
      address = native_context.address(name)
      action = if single
                 single_entry = Proc(UInt32, Nil).new(address, Pointer(Void).null)
                 -> { single_entry.call(handle); nil }
               else
                 entry = Proc(Int32, Pointer(UInt32), Nil).new(address, Pointer(Void).null)
                 -> { entry.call(1, pointerof(handle)); nil }
               end
      @deletion = Deletion.new(action)
    end

    protected def prepare_deletion(name : String, handle : Pointer(Void), single = false)
      entry = Proc(Pointer(Void), Nil).new(native_context.address(name), Pointer(Void).null)
      @deletion = Deletion.new(-> { entry.call(handle); nil })
    end

    protected def ensure_alive!
      raise "GL resource is closed" if @deleted || native_context.closed?
    end

    # :nodoc:
    def retain(resource : OwnedResource)
      @references << resource unless resource.same?(self) || @references.includes?(resource)
    end

    # :nodoc:
    # Keeps *resource* reachable as long as it occupies *slot*, replacing the
    # slot's previous resource; `nil` empties the slot. Unlike `#retain`,
    # repeated binds don't accumulate.
    def retain_slot(slot : String, resource : OwnedResource?) : Nil
      if resource.nil? || resource.same?(self)
        @slots.try &.delete(slot)
      else
        (@slots ||= {} of String => OwnedResource)[slot] = resource
      end
    end

    # :nodoc:
    # Drops *resource* from this wrapper's retained references and slots.
    def forget(resource : OwnedResource) : Nil
      @references.delete(resource)
      @slots.try &.reject! { |_, value| value.same?(resource) }
    end

    # :nodoc:
    # Empties every slot whose name starts with *prefix*.
    def clear_slots(prefix : String) : Nil
      @slots.try &.reject! { |key, _| key.starts_with?(prefix) }
    end

    # :nodoc:
    # Number of resources this wrapper keeps reachable, for leak checks.
    def retained_count : Int32
      @references.size + (@slots.try(&.size) || 0)
    end

    # Invalidates this wrapper and immediately processes its pending native deletion.
    #
    # The resource's `#native_context` must be current for the first call.
    def delete
      return if @deleted
      native_context.ensure_current!
      # Deleting a buffer detaches it from the current bindings, including the
      # bound vertex array's element binding, as GL itself does.
      native_context.forget(self)
      finalize
      native_context.collect_garbage
      @references.clear
      @slots.try &.clear
    end

    # :nodoc:
    def finalize
      return if @deleted
      @deleted = true
      if @owned && (deletion = @deletion)
        native_context.enqueue(deletion)
      end
    end

    private def context : Context
      ensure_alive!
      native_context
    end
  end
end

module GL
  # Keeps *value* reachable through this call for native pointer interoperability.
  #
  # Call after the last native use of a pointer borrowed from *value*.
  @[AlwaysInline]
  def self.keep_alive(value) : Nil
    asm("" :: "r"(pointerof(value)) : "memory" : "volatile")
  end
end
