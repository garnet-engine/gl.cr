module GL
  # Owns the source and compilation state of a single native shader stage.
  #
  # Instantiate a stage-specific subclass with GLSL source. Use `.create` to
  # compile immediately and `Program.create` to link multiple compiled stages.
  abstract class Shader
    # Identifies the shader stage executed by the pipeline.
    enum Stage : LibGL::Enum
      Compute        = LibGL::COMPUTE_SHADER
      Fragment       = LibGL::FRAGMENT_SHADER
      Geometry       = LibGL::GEOMETRY_SHADER
      TessControl    = LibGL::TESS_CONTROL_SHADER
      TessEvaluation = LibGL::TESS_EVALUATION_SHADER
      Vertex         = LibGL::VERTEX_SHADER

      # Returns the native GL enumerant for the stage.
      def to_unsafe
        value
      end
    end

    # Identifies shader properties queried through the native API.
    enum Parameter : LibGL::Enum
      Stage         = LibGL::SHADER_TYPE
      CompileStatus = LibGL::COMPILE_STATUS
      DeleteStatus  = LibGL::DELETE_STATUS
      InfoLogLength = LibGL::INFO_LOG_LENGTH
      SourceLength  = LibGL::SHADER_SOURCE_LENGTH

      # Returns the native GL enumerant for the property.
      def to_unsafe
        value
      end
    end

    @id : LibGL::Enum
    @@stage : Stage = Stage.new(0_u32)

    # Creates and compiles this stage from GLSL *source*.
    def self.create(source : String) : Shader
      self.new(source).tap { |s| s.compile }
    end

    # Creates an uncompiled shader and submits its GLSL *source* to the driver.
    def initialize(source : String)
      @id = LibGL.create_shader(@@stage)
      prepare_deletion("glDeleteShader", @id, true)
      ptr = source.to_unsafe
      LibGL.shader_source(@id, 1, pointerof(ptr), nil)
    end

    # Compiles the submitted source and raises with the driver log on failure.
    def compile
      LibGL.compile_shader(@id)
      raise info_log unless compiled?
    end

    # Returns the native stage reported by the driver.
    def shader_type : ShaderStage
      LibGL.get_shader_iv(@id, Parameter::Stage, out shader_stage)
      ShaderStage.new(shader_stage)
    end

    # Reports whether the most recent compilation succeeded.
    def compiled? : Bool
      LibGL.get_shader_iv(@id, Parameter::CompileStatus, out status)
      Boolean.new(status).true?
    end

    # Reports the driver's deletion status for the native shader.
    def deleted? : Bool
      LibGL.get_shader_iv(@id, Parameter::DeleteStatus, out status)
      Boolean.new(status).true?
    end

    private def info_log_length : Int32
      LibGL.get_shader_iv(@id, Parameter::InfoLogLength, out length)
      length
    end

    # Returns the driver log from compilation.
    def info_log : String
      length = info_log_length
      log = Array(UInt8).new(length, 0_u8).to_unsafe
      LibGL.get_shader_info_log(@id, length, nil, log)
      String.new(log)
    end

    private def source_length : Int32
      LibGL.get_shader_iv(@id, Parameter::SourceLength, out length)
      length
    end

    # Returns a copy of the source stored by the driver.
    def source : String
      length = source_length
      s = Array(UInt8).new(length, 0_u8).to_unsafe
      LibGL.get_shader_source(@id, length, nil, s)
      String.new(s)
    end

    # Returns the native handle for FFI calls, raising if the wrapper has been closed.
    def to_unsafe
      ensure_alive!
      @id
    end
  end
end
