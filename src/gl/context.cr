module GL
  # Reports that the current context's resolver did not provide an entry point.
  class UnsupportedCommand < Exception
  end

  # Dispatches GL calls and manages resource lifetimes for a caller-owned native context.
  #
  # Keep the matching dispatcher in `.current` on the thread that owns the
  # current native context. Use a host resolver such as `eglGetProcAddress` or
  # `glfwGetProcAddress` for commands that require one.
  class Context
    @[ThreadLocal]
    @@current : Context?
    @pending : Deletion?
    @closed = false
    @pending_lock = Thread::Mutex.new
    @bindings = {} of String => OwnedResource

    # Reports whether this dispatcher has been closed.
    getter? closed

    @addresses = {} of String => Void*
    @resolver : Proc(String, Void*)

    # Creates a dispatcher using *resolver* to resolve native entry points by name.
    def initialize(&@resolver : String -> Void*)
    end

    # Installs a dispatcher backed by the process's GL symbols for the duration of the block.
    #
    # The host must keep its native context current throughout the block. The
    # dispatcher closes before the previous dispatcher's thread-local binding is restored.
    def self.open(&)
      previous = @@current
      context = new { |name| process_symbol(name) }
      @@current = context
      begin
        yield context
      ensure
        context.close
        @@current = previous
      end
    end

    # Returns this thread's dispatcher, creating a process-symbol dispatcher on first use.
    def self.current : Context
      @@current ||= new { |name| process_symbol(name) }
    end

    # Installs *context* as this thread's dispatcher after the host makes its native context current.
    def self.current=(context : Context)
      @@current = context
    end

    # Resolves *name* from the process's GL symbols. Emscripten has no
    # process-wide `dlsym`; WebGL entry points come from its own resolver.
    private def self.process_symbol(name : String) : Void*
      {% if flag?(:wasm32) %}
        LibGLLoader.emscripten_webgl_get_proc_address(name)
      {% else %}
        LibGLLoader.dlsym(default_library, name)
      {% end %}
    end

    private def self.default_library : Void*
      {% if flag?(:darwin) %}
        Pointer(Void).new(-2_i64.unsafe_as(UInt64))
      {% else %}
        Pointer(Void).null
      {% end %}
    end

    # Raises if this dispatcher is closed or is different from `.current`.
    def ensure_current!
      raise "GL context is closed" if @closed
      raise "GL context must be current" unless Context.current.same?(self)
    end

    # :nodoc:
    def enqueue(node : Deletion)
      return if @closed
      @pending_lock.synchronize do
        node.next = @pending
        @pending = node
        @has_pending.set(true)
      end
    end

    @buffer_keys = {} of UInt32 => String
    @texture_keys = {} of Tuple(Int32, UInt32) => String

    # :nodoc:
    def buffer_binding_key(target : UInt32) : String
      @buffer_keys[target] ||= "buffer:#{target}"
    end

    # :nodoc:
    def texture_binding_key(target : UInt32) : String
      unit = 0_i32
      entry = Proc(UInt32, Pointer(Int32), Nil).new(address("glGetIntegerv"), Pointer(Void).null)
      entry.call(LibGL::ACTIVE_TEXTURE, pointerof(unit))
      @texture_keys[{unit, target}] ||= "texture:#{unit}:#{target}"
    end

    # :nodoc:
    # Keeps a wrapper reachable while its native resource is bound.
    def bind_reference(key : String, resource : OwnedResource?)
      ensure_current!
      if resource
        @bindings[key] = resource
      else
        @bindings.delete(key)
      end
      # The bound vertex array records its element buffer: it holds exactly
      # the one currently bound, replaced on rebind and cleared on unbind.
      if key == ELEMENT_BINDING_KEY
        @bindings["vertex_array"]?.try(&.retain_slot(ELEMENT_SLOT, resource))
      end
    end

    # :nodoc:
    ELEMENT_BINDING_KEY = "buffer:#{LibGL::ELEMENT_ARRAY_BUFFER}"
    # :nodoc:
    ELEMENT_SLOT = "element_array_buffer"

    # :nodoc:
    # Drops *resource* from the current bindings and from the bound vertex
    # array, for a resource being deleted.
    def forget(resource : OwnedResource) : Nil
      @bindings["vertex_array"]?.try(&.forget(resource))
      @bindings.reject! { |_, value| value.same?(resource) }
    end

    # :nodoc:
    def bound_reference(key : String) : OwnedResource?
      @bindings[key]?
    end

    private def take_deletion : Deletion?
      @pending_lock.synchronize do
        node = @pending
        @pending = node.try(&.next)
        @has_pending.set(false) if @pending.nil?
        node
      end
    end

    # Runs deferred GL deletions with this dispatcher current.
    #
    # This drains pending native deletions independently of Crystal's garbage collector.
    @has_pending = Atomic(Bool).new(false)

    def collect_garbage
      ensure_current!
      # Every GL call passes through here; skip the lock when nothing is queued.
      return unless @has_pending.get
      while node = take_deletion
        node.next = nil
        node.action.call
      end
    end

    # Drains deferred deletions, drops binding references, and closes this dispatcher.
    #
    # Call while the native context is current, immediately before destroying it.
    # Repeated calls leave the dispatcher closed.
    def close
      return if @closed
      collect_garbage
      @bindings.clear
      @closed = true
    end

    # Resolves and caches the address of the native entry point named *name*.
    #
    # Raises `UnsupportedCommand` if the resolver returns a null pointer.
    def address(name : String) : Void*
      collect_garbage

      @addresses[name] ||= begin
        pointer = @resolver.call(name)
        raise UnsupportedCommand.new("#{name} is unavailable from this context's resolver") if pointer.null?
        pointer
      end
    end

    private def context : Context
      self
    end
  end
end

lib LibGLLoader
  {% if flag?(:wasm32) %}
    # Needs `-sGL_ENABLE_GET_PROC_ADDRESS` at link time.
    fun emscripten_webgl_get_proc_address(name : UInt8*) : Void*
  {% else %}
    fun dlsym(handle : Void*, name : UInt8*) : Void*
  {% end %}
end
