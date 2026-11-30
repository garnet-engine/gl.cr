module GL
  # Owns a GL texture handle and exposes allocation, binding, and parameter helpers.
  #
  # Texture storage is supplied separately, for example with `#rgba8`. Use the
  # wrapper while its `#native_context` is current.
  class Texture
    # Maps texture parameters to scalar, enumerated, or vector values accepted by GL.
    alias ParameterHash = Hash(ParameterName, ParameterValue | Float32 | Int32 | Enumerable(Float32) | Enumerable(Int32) | Enumerable(UInt32))

    # Identifies a texture binding point or an image target within a texture.
    enum Target : LibGL::Enum
      Texture1D                 = LibGL::TEXTURE_1D
      Texture2D                 = LibGL::TEXTURE_2D
      Texture3D                 = LibGL::TEXTURE_3D
      Texture1DArray            = LibGL::TEXTURE_1D_ARRAY
      Texture2DArray            = LibGL::TEXTURE_2D_ARRAY
      TextureRectangle          = LibGL::TEXTURE_RECTANGLE
      TextureCubeMap            = LibGL::TEXTURE_CUBE_MAP
      TextureCubeMapArray       = LibGL::TEXTURE_CUBE_MAP_ARRAY
      TextureBuffer             = LibGL::TEXTURE_BUFFER
      Texture2DMultisample      = LibGL::TEXTURE_2D_MULTISAMPLE
      Texture2DMultisampleArray = LibGL::TEXTURE_2D_MULTISAMPLE_ARRAY
      ProxyTexture2D            = LibGL::PROXY_TEXTURE_2D
      ProxyTexture1DArray       = LibGL::PROXY_TEXTURE_1D_ARRAY
      TextureCubeMapPositiveX   = LibGL::TEXTURE_CUBE_MAP_POSITIVE_X
      TextureCubeMapNegativeX   = LibGL::TEXTURE_CUBE_MAP_NEGATIVE_X
      TextureCubeMapPositiveY   = LibGL::TEXTURE_CUBE_MAP_POSITIVE_Y
      TextureCubeMapNegativeY   = LibGL::TEXTURE_CUBE_MAP_NEGATIVE_Y
      TextureCubeMapPositiveZ   = LibGL::TEXTURE_CUBE_MAP_POSITIVE_Z
      TextureCubeMapNegativeZ   = LibGL::TEXTURE_CUBE_MAP_NEGATIVE_Z
      ProxyTextureCubeMap       = LibGL::PROXY_TEXTURE_CUBE_MAP

      # Applies *params* to the texture currently bound to this target.
      def set_parameters(params : ParameterHash)
        params.each do |key, value|
          if value.is_a?(ParameterValue)
            LibGL.tex_parameter_i(self, key, value.as(ParameterValue))
          elsif value.is_a?(Int32)
            LibGL.tex_parameter_i(self, key, value.as(Int32))
          elsif value.is_a?(Float32)
            LibGL.tex_parameter_f(self, key, value.as(Float32))
          elsif value.is_a?(Enumerable(Float32))
            LibGL.tex_parameter_fv(self, key, value.to_a.to_unsafe)
          elsif value.is_a?(Enumerable(Int32))
            LibGL.tex_parameter_iv(self, key, value.to_a.to_unsafe)
          else
            LibGL.tex_parameter_iuiv(self, key, value.to_a.to_unsafe)
          end
        end
      end

      # Generates mip levels for the texture currently bound to this target.
      def generate_mipmap
        LibGL.generate_mipmap(self)
      end

      # Defines one 2D image level using the current pixel unpack state.
      #
      # *width* and *height* are in pixels. *data* must contain enough bytes for
      # the source *format*, *data_type*, and unpack settings.
      def image_2d(level_of_detail : Int32, internal_format : GL::InternalFormat, width : Int32, height : Int32, format : Format, data_type : DataType, data : Slice(UInt8))
        LibGL.tex_image_2d(self, level_of_detail, internal_format, width, height, 0, format, data_type, data)
      end
    end

    # Identifies texture parameters such as filtering, wrapping, or swizzling.
    enum ParameterName : LibGL::Enum
      DepthStencilTextureMode = LibGL::DEPTH_STENCIL_TEXTURE_MODE
      TextureBaseLevel        = LibGL::TEXTURE_BASE_LEVEL
      TextureBorderColor      = LibGL::TEXTURE_BORDER_COLOR
      TextureCompareFunc      = LibGL::TEXTURE_COMPARE_FUNC
      TextureCompareMode      = LibGL::TEXTURE_COMPARE_MODE
      TextureLODBias          = LibGL::TEXTURE_LOD_BIAS
      TextureMinFilter        = LibGL::TEXTURE_MIN_FILTER
      TextureMagFilter        = LibGL::TEXTURE_MAG_FILTER
      TextureMinLOD           = LibGL::TEXTURE_MIN_LOD
      TextureMaxLOD           = LibGL::TEXTURE_MAX_LOD
      TextureMaxLevel         = LibGL::TEXTURE_MAX_LEVEL
      TextureSwizzleR         = LibGL::TEXTURE_SWIZZLE_R
      TextureSwizzleG         = LibGL::TEXTURE_SWIZZLE_G
      TextureSwizzleB         = LibGL::TEXTURE_SWIZZLE_B
      TextureSwizzleA         = LibGL::TEXTURE_SWIZZLE_A
      TextureSwizzleRGBA      = LibGL::TEXTURE_SWIZZLE_RGBA
      TextureWrapS            = LibGL::TEXTURE_WRAP_S
      TextureWrapT            = LibGL::TEXTURE_WRAP_T
      TextureWrapR            = LibGL::TEXTURE_WRAP_R
    end

    # Supplies named values for texture parameters with enumerated GL values.
    enum ParameterValue : LibGL::Enum
      DepthComponent       = LibGL::DEPTH_COMPONENT
      StencilComponent     = LibGL::STENCIL_COMPONENT
      LEqual               = LibGL::LEQUAL
      GEqual               = LibGL::GEQUAL
      Less                 = LibGL::LESS
      Greater              = LibGL::GREATER
      Equal                = LibGL::EQUAL
      NotEqual             = LibGL::NOTEQUAL
      Always               = LibGL::ALWAYS
      Never                = LibGL::NEVER
      CompareRefToTexture  = LibGL::COMPARE_REF_TO_TEXTURE
      None                 = LibGL::NONE
      Nearest              = LibGL::NEAREST
      Linear               = LibGL::LINEAR
      NearestMipmapNearest = LibGL::NEAREST_MIPMAP_NEAREST
      LinearMipmapNearest  = LibGL::LINEAR_MIPMAP_NEAREST
      NearestMipmapLinear  = LibGL::NEAREST_MIPMAP_LINEAR
      LinearMipmapLinear   = LibGL::LINEAR_MIPMAP_LINEAR
      Red                  = LibGL::RED
      Green                = LibGL::GREEN
      Blue                 = LibGL::BLUE
      Alpha                = LibGL::ALPHA
      Zero                 = LibGL::ZERO
      One                  = LibGL::ONE
      ClampToEdge          = LibGL::CLAMP_TO_EDGE
      ClampToBorder        = LibGL::CLAMP_TO_BORDER
      MirroredRepeat       = LibGL::MIRRORED_REPEAT
      Repeat               = LibGL::REPEAT
      MirrorClampToEdge    = LibGL::MIRROR_CLAMP_TO_EDGE
    end

    # Identifies a texture unit relative to `Texture0`.
    enum Unit : LibGL::Enum
      Texture0 = LibGL::TEXTURE0

      # Makes the zero-based texture unit *n* active.
      def self.activate(n : Int32)
        Unit.from_int(n).activate
      end

      # Converts the zero-based texture unit index *n* to its GL enumerant.
      def self.from_int(n : Int32)
        Unit.new(Texture0.value + n)
      end

      # Makes this texture unit active for subsequent binding calls.
      def activate
        LibGL.active_texture(self)
      end
    end

    @id : LibGL::Enum
    @bound : Bool
    @target : Target = Target.new(0_u32)

    # Allocates *n* owned texture handles in the current context.
    def self.generate(n : Int32)
      ids = Array(LibGL::Enum).new(n, 0_u32)
      LibGL.gen_textures(n, ids.to_unsafe)
      ids.map { |id| Texture.new(id) }
    end

    # Allocates an owned texture handle in the current context.
    def initialize
      LibGL.gen_textures(1, out id)
      @id = id
      prepare_deletion("glDeleteTextures", @id, false)
      @bound = false
    end

    protected def initialize(id : LibGL::Enum)
      @id = id
      prepare_deletion("glDeleteTextures", @id, false)
      @bound = false
    end

    # Returns the last target recorded by this wrapper, or the zero sentinel when unbound.
    def target
      @target
    end

    # Applies *params* directly to this texture using direct state access.
    #
    # Requires a context that exposes the corresponding `glTextureParameter*` commands.
    def set_parameters(params : ParameterHash)
      params.each do |key, value|
        if value.is_a?(ParameterValue)
          LibGL.texture_parameter_i(self, key, value.as(ParameterValue))
        elsif value.is_a?(Int32)
          LibGL.texture_parameter_i(self, key, value.as(Int32))
        elsif value.is_a?(Float32)
          LibGL.texture_parameter_f(self, key, value.as(Float32))
        elsif value.is_a?(Enumerable(Float32))
          LibGL.texture_parameter_fv(self, key, value.to_a.to_unsafe)
        elsif value.is_a?(Enumerable(Int32))
          LibGL.texture_parameter_iv(self, key, value.to_a.to_unsafe)
        else
          LibGL.texture_parameter_iuiv(self, key, value.to_a.to_unsafe)
        end
      end
    end

    # Binds to *target*, yields this texture and the target, and unbinds on exit.
    #
    # Keep the active texture unit the same throughout the block.
    def bind(target : Target, &block)
      self.bind(target)
      begin
        yield self, target
      ensure
        self.unbind
      end
    end

    # Binds this texture to *target* on the active texture unit.
    def bind(target : Target)
      @target = target
      context.bind_reference(context.texture_binding_key(@target.value), self)
      LibGL.bind_texture(@target, self)
      @bound = true
    end

    # Clears the last recorded target binding on the current active texture unit.
    def unbind
      context.bind_reference(context.texture_binding_key(@target.value), nil)
      LibGL.bind_texture(@target, 0)
      @bound = false
      @target = Target.new(0_u32)
    end

    # Returns the native handle for FFI calls, raising if the wrapper has been closed.
    def to_unsafe
      ensure_alive!
      @id
    end
  end
end
