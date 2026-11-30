module GL
  # Owns a vertex array object and groups vertex attribute and element bindings.
  #
  # Use `#attribute_buffer` with explicit byte layout when supplying an interleaved
  # or custom vertex format. Use the native context that created the array.
  class VertexArray
    @id : LibGL::Enum
    @bound : Bool
    @defining_attributes : Bool
    @attributes : Array(Attribute)

    # Allocates *n* owned vertex array handles in the current context.
    def self.generate(n : Int32)
      ids = Array(LibGL::Enum).new(n, 0_u32)
      LibGL.gen_vertex_arrays(n, ids.to_unsafe)
      ids.map { |id| VertexArray.new(id) }
    end

    # Allocates an owned vertex array handle in the current context.
    def initialize
      LibGL.gen_vertex_arrays(1, out id)
      @id = id
      prepare_deletion("glDeleteVertexArrays", @id, false)
      @bound = false
      @defining_attributes = false
      @attributes = Array(Attribute).new
    end

    protected def initialize(id : LibGL::Enum)
      @id = id
      prepare_deletion("glDeleteVertexArrays", @id, false)
      @bound = false
      @defining_attributes = false
      @attributes = Array(Attribute).new
    end

    # Reports whether this wrapper is recording attributes in `#define_attributes`.
    def defining_attributes?
      @defining_attributes
    end

    # Returns the live list of attributes recorded through `#define_attributes`.
    def attributes
      @attributes
    end

    # Makes this vertex array active, yields it, and unbinds on exit.
    def bind(&block)
      self.bind
      begin
        yield self
      ensure
        self.unbind
      end
    end

    # Makes this vertex array active and marks it bound in this wrapper.
    def bind
      raise "cannot double-bind vertex array" if bound?
      LibGL.bind_vertex_array(@id)
      @bound = true
    end

    # Clears the active vertex array, raising if this wrapper was already unbound.
    def unbind
      raise "cannot unbind unbound vertex array" unless bound?
      context.bind_reference("vertex_array", nil)
      LibGL.bind_vertex_array(0)
      @bound = false
    end

    private def attach_attributes
      stride = @attributes.reduce(0) { |memo, a| memo + (a.count * sizeof(typeof(a.data_type))) }
      @attributes.each_with_index do |a, i|
        a.stride = stride
        a.offset = @attributes[i - 1].offset + (@attributes[i - 1].count * sizeof(typeof(@attributes[i - 1].data_type))) unless i == 0
        a.register
        a.enable
      end
    end

    # Replaces the recorded attributes and registers them on this bound array.
    def define_attributes(&block)
      raise "must be bound to define attributes!" unless bound?
      @defining_attributes = true
      @attributes.clear
      clear_slots("attribute:")
      yield self
      attach_attributes
      @defining_attributes = false
    end

    # Records an attribute that reads *count* components of *data_type*.
    #
    # Call inside `#define_attributes` with the source array buffer bound.
    # *normalized* requests GL's conversion for integer input.
    def attribute(count : Int32, data_type : DataType, normalized : Bool)
      raise "must be specified within a define_attributes block!" unless defining_attributes?
      index = @attributes.size
      # One source buffer per attribute: redefining attributes replaces them.
      retain_slot("attribute:#{index}", context.bound_reference("buffer:#{LibGL::ARRAY_BUFFER}"))
      @attributes << Attribute.new(index, count, data_type, normalized)
    end

    private def bound?
      @bound
    end

    # Returns the native handle for FFI calls, raising if the wrapper has been closed.
    def to_unsafe
      ensure_alive!
      @id
    end

    # Describes one indexed attribute slot in a vertex layout.
    class Attribute
      @normalized : Bool

      # Returns the attribute's shader input location.
      getter index : Int32
      # Returns the number of scalar components in this attribute.
      getter count : Int32
      # Returns the components' storage type.
      getter data_type : DataType
      # Gets or sets the distance in bytes between successive vertices.
      property stride : Int32
      # Gets or sets the byte offset from the start of the source buffer.
      property offset : Int32

      # Creates a descriptor with zero byte stride and offset.
      def initialize(index : Int32, count : Int32, data_type : DataType, normalized : Bool)
        @index = index
        @count = count
        @data_type = data_type
        @normalized = normalized
        @stride = 0
        @offset = 0
      end

      # Reports whether GL should normalize integer input.
      def normalized?
        @normalized
      end

      # Registers this layout on the currently bound vertex array and source buffer.
      def register
        LibGL.vertex_attrib_pointer(@index, @count, @data_type, Boolean.from(@normalized), @stride, Pointer(Void).new(@offset.to_u64))
      end

      # Enables this attribute slot on the current vertex array.
      def enable
        LibGL.enable_vertex_attrib_array(@index)
      end

      # Disables this attribute slot on the current vertex array.
      def disable
        LibGL.disable_vertex_attrib_array(@index)
      end
    end
  end
end
