require "../lib_gl"

module GL
  # Owns an OpenGL buffer handle and exposes target-based upload helpers.
  #
  # Create and use it while its native context is current. See `OwnedResource`
  # for explicit deletion and deferred cleanup.
  class Buffer
    # Selects framebuffer planes affected by a clear operation.
    @[Flags]
    enum Bit : LibGL::Enum
      Color   = LibGL::COLOR_BUFFER_BIT
      Depth   = LibGL::DEPTH_BUFFER_BIT
      Stencil = LibGL::STENCIL_BUFFER_BIT
    end

    # Describes the expected access pattern for a mutable data store.
    enum UsageHint : LibGL::Enum
      StreamDraw  = LibGL::STREAM_DRAW
      StreamRead  = LibGL::STREAM_READ
      StreamCopy  = LibGL::STREAM_COPY
      StaticDraw  = LibGL::STATIC_DRAW
      StaticRead  = LibGL::STATIC_READ
      StaticCopy  = LibGL::STATIC_COPY
      DynamicDraw = LibGL::DYNAMIC_DRAW
      DynamicRead = LibGL::DYNAMIC_READ
      DynamicCopy = LibGL::DYNAMIC_COPY
    end

    # Identifies the pipeline binding point for a buffer.
    enum Target : LibGL::Enum
      Array             = LibGL::ARRAY_BUFFER
      AtomicCounter     = LibGL::ATOMIC_COUNTER_BUFFER
      CopyRead          = LibGL::COPY_READ_BUFFER
      CopyWrite         = LibGL::COPY_WRITE_BUFFER
      DrawIndirect      = LibGL::DRAW_INDIRECT_BUFFER
      DispatchIndirect  = LibGL::DISPATCH_INDIRECT_BUFFER
      ElementArray      = LibGL::ELEMENT_ARRAY_BUFFER
      PixelPack         = LibGL::PIXEL_PACK_BUFFER
      PixelUnpack       = LibGL::PIXEL_UNPACK_BUFFER
      Query             = LibGL::QUERY_BUFFER
      ShaderStorage     = LibGL::SHADER_STORAGE_BUFFER
      Texture           = LibGL::TEXTURE_BUFFER
      TransformFeedback = LibGL::TRANSFORM_FEEDBACK_BUFFER
      Uniform           = LibGL::UNIFORM_BUFFER

      # Replaces the bound buffer's data store with contiguous *data* using *usage_hint*.
      def buffer_data(data : Enumerable(T), usage_hint : UsageHint) forall T
        if data.is_a?(::Array(T)) || data.is_a?(::Slice(T))
          LibGL.buffer_data(self, LibGL::IntPtr.new(data.size) * sizeof(T), data.to_unsafe, usage_hint)
          GL.keep_alive(data)
        else
          staging = data.to_a
          LibGL.buffer_data(self, LibGL::IntPtr.new(staging.size) * sizeof(T), staging.to_unsafe, usage_hint)
          GL.keep_alive(staging)
        end
      end
    end

    @id : LibGL::Enum
    @bound : Bool
    @target : Target = Target.new(0_u32)

    # Allocates *n* owned buffer handles in the current context.
    def self.generate(n : Int32) : Array(Buffer)
      ids = Array(LibGL::Enum).new(n, 0_u32)
      LibGL.gen_buffers(n, ids.to_unsafe)
      ids.map { |id| Buffer.new(id) }
    end

    # Allocates an owned buffer handle in the current context.
    def initialize
      LibGL.gen_buffers(1, out id)
      @id = id
      prepare_deletion("glDeleteBuffers", @id, false)
      @bound = false
    end

    protected def initialize(id : LibGL::Enum)
      @id = id
      prepare_deletion("glDeleteBuffers", @id, false)
      @bound = false
    end

    # Binds the buffer to *target*, yields the buffer and target, and unbinds on exit.
    #
    # Leaves the target unbound even when the block raises.
    def bind(target : Target, &block)
      self.bind(target)
      begin
        yield self, target
      ensure
        self.unbind
      end
    end

    # Binds this buffer to *target* and retains its wrapper while bound.
    def bind(target : Target)
      @target = target
      LibGL.bind_buffer(@target, self)
      context.bind_reference(context.buffer_binding_key(target.value), self)
      @bound = true
    end

    # Clears the binding for the target used by `#bind`.
    def unbind
      context.bind_reference(context.buffer_binding_key(@target.value), nil)
      LibGL.bind_buffer(@target, 0)
      @bound = false
      @target = Target.new(0_u32)
    end

    # Returns the last target recorded by this wrapper, or the zero sentinel when unbound.
    def target
      @target
    end

    # Returns the native handle for FFI calls, raising if the wrapper has been closed.
    def to_unsafe
      ensure_alive!
      @id
    end
  end
end
