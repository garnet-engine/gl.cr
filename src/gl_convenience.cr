module GL
  class Context
    # Returns one integer from a scalar `glGetIntegerv` query selected by *name*.
    def integer(name : UInt32) : Int32
      value = 0_i32
      entry = Proc(UInt32, Pointer(Int32), Nil).new(address("glGetIntegerv"), Pointer(Void).null)
      entry.call(name, pointerof(value))
      value
    end

    # Returns a copy of the GL string selected by *name*, or `nil` if none is available.
    def string(name : UInt32) : String?
      entry = Proc(UInt32, Pointer(UInt8)).new(address("glGetString"), Pointer(Void).null)
      value = entry.call(name)
      value.null? ? nil : String.new(value)
    end

    # Reads *width* by *height* pixels from the current read framebuffer as packed RGBA8.
    #
    # The origin *x*, *y* uses framebuffer coordinates with rows starting at the
    # bottom. Leave the pixel pack buffer unbound when reading into CPU memory.
    # Sets pack alignment to 1 and pack row length to 0.
    def read_rgba8(x : Int32, y : Int32, width : Int32, height : Int32) : Bytes
      raise ArgumentError.new("Invalid pixel extent") if width < 0 || height < 0
      bytes = Bytes.new(width * height * 4)
      pixel_storei(LibGL::PACK_ALIGNMENT, 1)
      pixel_storei(LibGL::PACK_ROW_LENGTH, 0)
      read_pixels(x, y, width, height, LibGL::RGBA, LibGL::UNSIGNED_BYTE, bytes.to_unsafe.as(Void*))
      bytes
    end

    # Uploads one or more 4-by-4 matrices from *values* into the active program at *location*.
    #
    # Supplies 16 floats per matrix and forwards *transpose* to GL. OpenGL ES
    # requires the default `false` value.
    def uniform_matrix4(location : Int32, values : Array(Float32), transpose = false)
      raise ArgumentError.new("Matrix data must contain complete 4x4 matrices") unless values.size % 16 == 0
      uniform_matrix4fv(location, values.size // 16, transpose ? 1_u8 : 0_u8, values.to_unsafe)
    ensure
      GL.keep_alive(values)
    end

    # Draws *count* indices from the bound element buffer starting at the byte *offset*.
    #
    # *mode* selects the primitive topology and *type* selects the GL index representation.
    def draw_elements(mode : UInt32, count : Int32, type : UInt32, offset : Int = 0)
      raise ArgumentError.new("Negative index offset") if offset < 0
      draw_elements(mode, count, type, Pointer(Void).new(offset.to_u64))
    end
  end

  class Program
    @uniform_locations = {} of String => Int32

    # Returns the linked location of a uniform named *name*, or `-1` if it is inactive.
    # Locations are cached per program until it is linked again, since
    # renderers look up the same names for every draw.
    def uniform_location(name : String) : Int32
      @uniform_locations[name] ||= begin
        get_uniform_location(name.to_unsafe)
      ensure
        GL.keep_alive({self, name})
      end
    end

    # Forgets cached uniform locations; `link` calls this.
    def forget_uniform_locations : Nil
      @uniform_locations.clear
    end
  end

  class Buffer
    # Replaces the buffer's data store with the bytes of *values* using the *usage* hint.
    #
    # Temporarily binds this buffer to *target* and leaves that target unbound.
    # Upload index data through `Target::ElementArray` with its vertex array
    # bound: WebGL fixes a buffer's type on first bind, so a buffer staged
    # through `Target::Array` can never become an element buffer.
    def upload(values : Array(T), usage : UsageHint = UsageHint::StaticDraw, target : Target = Target::Array) forall T
      bind(target) { |_, bound| bound.buffer_data(values, usage) }
    end

    # Replaces the buffer's data store directly from raw *bytes* without staging copies.
    def upload_bytes(bytes : Bytes, usage : UsageHint = UsageHint::StaticDraw, target : Target = Target::Array) : Nil
      bind(target) do |_, bound|
        LibGL.buffer_data(bound, LibGL::IntPtr.new(bytes.size), bytes.to_unsafe.as(Void*), usage)
        GL.keep_alive(bytes)
      end
    end
  end

  class Texture
    # Defines level zero of a 2D texture, optionally uploading *pixels* in RGBA8 order.
    #
    # *width* and *height* are positive pixel counts. Pass `nil` to allocate without
    # uploading from CPU memory, or pass exactly four bytes per pixel. A nonzero
    # pixel unpack buffer changes how GL interprets the data pointer and must be unbound.
    # *srgb* selects the sRGB internal format. Sets unpack alignment to 1 and unpack
    # row length to 0, and leaves the 2D target unbound.
    def rgba8(width : Int32, height : Int32, pixels : Bytes? = nil, srgb = false)
      raise ArgumentError.new("Invalid pixel extent") unless width > 0 && height > 0
      if pixels && pixels.size.to_i64 != width.to_i64 * height * 4
        raise ArgumentError.new("RGBA8 pixel extent mismatch")
      end
      bind(Target::Texture2D) do
        context.pixel_storei(LibGL::UNPACK_ALIGNMENT, 1)
        context.pixel_storei(LibGL::UNPACK_ROW_LENGTH, 0)
        LibGL.tex_image_2d(LibGL::TEXTURE_2D, 0, (srgb ? LibGL::SRGB8_ALPHA8 : LibGL::RGBA8).to_i32, width, height, 0, LibGL::RGBA, LibGL::UNSIGNED_BYTE, pixels ? pixels.to_unsafe.as(Void*) : Pointer(Void).null)
      end
    ensure
      GL.keep_alive({self, pixels})
    end

    # Sets parameter *name* to *value* on the currently bound 2D texture.
    def parameter(name : UInt32, value : Int32)
      Target::Texture2D.tex_parameteri(name, value)
    end
  end

  class Framebuffer
    # Binds this framebuffer and attaches level zero of the 2D *texture*.
    #
    # *attachment* defaults to the first color slot. The framebuffer remains bound
    # and retains the texture so its native resource stays alive.
    def attach(texture : Texture, attachment : UInt32 = LibGL::COLOR_ATTACHMENT0)
      target = FramebufferTarget.new(LibGL::FRAMEBUFFER)
      target.bind_framebuffer(self)
      target.framebuffer_texture2_d(attachment, LibGL::TEXTURE_2D, texture, 0)
    end

    # Reports the completeness of the currently bound framebuffer.
    def complete? : Bool
      FramebufferTarget.new(LibGL::FRAMEBUFFER).check_framebuffer_status == LibGL::FRAMEBUFFER_COMPLETE
    end
  end

  class VertexArray
    @bound_buffers = {} of UInt32 => Buffer
    @index_buffer : Buffer?

    # Enables a vertex attribute at *location* and reads it from *buffer*.
    #
    # *count* and *type* describe one attribute's components. *stride* and *offset*
    # are measured in bytes. Leaves both the vertex array and array buffer bound.
    def attribute_buffer(location : UInt32, buffer : Buffer, count : Int32, type : UInt32, stride : Int32 = 0, offset : Int = 0, normalized = false)
      bind
      buffer.bind(Buffer::Target::Array)
      @bound_buffers[location] = buffer
      context.enable_vertex_attrib_array(location)
      context.vertex_attrib_pointer(location, count, type, normalized ? 1_u8 : 0_u8, stride, Pointer(Void).new(offset.to_u64))
    end

    # Binds *buffer* as this vertex array's element buffer and retains the wrapper.
    def index_buffer=(buffer : Buffer)
      bind
      @index_buffer = buffer
      LibGL.bind_buffer(LibGL::ELEMENT_ARRAY_BUFFER, buffer)
    end

    # Drops this helper's retained buffer references without changing driver state.
    def clear_buffers
      @bound_buffers.clear
      @index_buffer = nil
    end
  end
end
