# Generated native parameter groups. Integer escape values remain accepted.
module GL::Enums
  enum AttribMask : UInt32
    CURRENT_BIT          =          1_u32
    POINT_BIT            =          2_u32
    LINE_BIT             =          4_u32
    POLYGON_BIT          =          8_u32
    POLYGON_STIPPLE_BIT  =         16_u32
    PIXEL_MODE_BIT       =         32_u32
    LIGHTING_BIT         =         64_u32
    FOG_BIT              =        128_u32
    DEPTH_BUFFER_BIT     =        256_u32
    ACCUM_BUFFER_BIT     =        512_u32
    STENCIL_BUFFER_BIT   =       1024_u32
    VIEWPORT_BIT         =       2048_u32
    TRANSFORM_BIT        =       4096_u32
    ENABLE_BIT           =       8192_u32
    COLOR_BUFFER_BIT     =      16384_u32
    HINT_BIT             =      32768_u32
    EVAL_BIT             =      65536_u32
    LIST_BIT             =     131072_u32
    TEXTURE_BIT          =     262144_u32
    SCISSOR_BIT          =     524288_u32
    MULTISAMPLE_BIT      =  536870912_u32
    MULTISAMPLE_BIT_ARB  =  536870912_u32
    MULTISAMPLE_BIT_EXT  =  536870912_u32
    MULTISAMPLE_BIT_3DFX =  536870912_u32
    ALL_ATTRIB_BITS      = 4294967295_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ClearBufferMask : UInt32
    DEPTH_BUFFER_BIT       =   256_u32
    ACCUM_BUFFER_BIT       =   512_u32
    STENCIL_BUFFER_BIT     =  1024_u32
    COLOR_BUFFER_BIT       = 16384_u32
    COVERAGE_BUFFER_BIT_NV = 32768_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BufferStorageMask : UInt32
    DYNAMIC_STORAGE_BIT           =   256_u32
    DYNAMIC_STORAGE_BIT_EXT       =   256_u32
    CLIENT_STORAGE_BIT            =   512_u32
    CLIENT_STORAGE_BIT_EXT        =   512_u32
    SPARSE_STORAGE_BIT_ARB        =  1024_u32
    LGPU_SEPARATE_STORAGE_BIT_NVX =  2048_u32
    PER_GPU_STORAGE_BIT_NV        =  2048_u32
    EXTERNAL_STORAGE_BIT_NVX      =  8192_u32
    MAP_READ_BIT                  =     1_u32
    MAP_READ_BIT_EXT              =     1_u32
    MAP_WRITE_BIT                 =     2_u32
    MAP_WRITE_BIT_EXT             =     2_u32
    MAP_PERSISTENT_BIT            =    64_u32
    MAP_PERSISTENT_BIT_EXT        =    64_u32
    MAP_COHERENT_BIT              =   128_u32
    MAP_COHERENT_BIT_EXT          =   128_u32
    MAP_CLIENT_POINTER_BIT_MESA   = 16384_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ClientAttribMask : UInt32
    CLIENT_PIXEL_STORE_BIT  =          1_u32
    CLIENT_VERTEX_ARRAY_BIT =          2_u32
    CLIENT_ALL_ATTRIB_BITS  = 4294967295_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ContextFlagMask : UInt32
    CONTEXT_FLAG_FORWARD_COMPATIBLE_BIT    =  1_u32
    CONTEXT_FLAG_DEBUG_BIT                 =  2_u32
    CONTEXT_FLAG_DEBUG_BIT_KHR             =  2_u32
    CONTEXT_FLAG_ROBUST_ACCESS_BIT         =  4_u32
    CONTEXT_FLAG_ROBUST_ACCESS_BIT_ARB     =  4_u32
    CONTEXT_FLAG_NO_ERROR_BIT              =  8_u32
    CONTEXT_FLAG_NO_ERROR_BIT_KHR          =  8_u32
    CONTEXT_FLAG_PROTECTED_CONTENT_BIT_EXT = 16_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ContextProfileMask : UInt32
    CONTEXT_CORE_PROFILE_BIT          = 1_u32
    CONTEXT_COMPATIBILITY_PROFILE_BIT = 2_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MapBufferAccessMask : UInt32
    MAP_READ_BIT                  =     1_u32
    MAP_READ_BIT_EXT              =     1_u32
    MAP_WRITE_BIT                 =     2_u32
    MAP_WRITE_BIT_EXT             =     2_u32
    MAP_INVALIDATE_RANGE_BIT      =     4_u32
    MAP_INVALIDATE_RANGE_BIT_EXT  =     4_u32
    MAP_INVALIDATE_BUFFER_BIT     =     8_u32
    MAP_INVALIDATE_BUFFER_BIT_EXT =     8_u32
    MAP_FLUSH_EXPLICIT_BIT        =    16_u32
    MAP_FLUSH_EXPLICIT_BIT_EXT    =    16_u32
    MAP_UNSYNCHRONIZED_BIT        =    32_u32
    MAP_UNSYNCHRONIZED_BIT_EXT    =    32_u32
    MAP_PERSISTENT_BIT            =    64_u32
    MAP_PERSISTENT_BIT_EXT        =    64_u32
    MAP_COHERENT_BIT              =   128_u32
    MAP_COHERENT_BIT_EXT          =   128_u32
    MAP_CLIENT_POINTER_BIT_MESA   = 16384_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MemoryBarrierMask : UInt32
    VERTEX_ATTRIB_ARRAY_BARRIER_BIT      =          1_u32
    VERTEX_ATTRIB_ARRAY_BARRIER_BIT_EXT  =          1_u32
    ELEMENT_ARRAY_BARRIER_BIT            =          2_u32
    ELEMENT_ARRAY_BARRIER_BIT_EXT        =          2_u32
    UNIFORM_BARRIER_BIT                  =          4_u32
    UNIFORM_BARRIER_BIT_EXT              =          4_u32
    TEXTURE_FETCH_BARRIER_BIT            =          8_u32
    TEXTURE_FETCH_BARRIER_BIT_EXT        =          8_u32
    SHADER_GLOBAL_ACCESS_BARRIER_BIT_NV  =         16_u32
    SHADER_IMAGE_ACCESS_BARRIER_BIT      =         32_u32
    SHADER_IMAGE_ACCESS_BARRIER_BIT_EXT  =         32_u32
    COMMAND_BARRIER_BIT                  =         64_u32
    COMMAND_BARRIER_BIT_EXT              =         64_u32
    PIXEL_BUFFER_BARRIER_BIT             =        128_u32
    PIXEL_BUFFER_BARRIER_BIT_EXT         =        128_u32
    TEXTURE_UPDATE_BARRIER_BIT           =        256_u32
    TEXTURE_UPDATE_BARRIER_BIT_EXT       =        256_u32
    BUFFER_UPDATE_BARRIER_BIT            =        512_u32
    BUFFER_UPDATE_BARRIER_BIT_EXT        =        512_u32
    FRAMEBUFFER_BARRIER_BIT              =       1024_u32
    FRAMEBUFFER_BARRIER_BIT_EXT          =       1024_u32
    TRANSFORM_FEEDBACK_BARRIER_BIT       =       2048_u32
    TRANSFORM_FEEDBACK_BARRIER_BIT_EXT   =       2048_u32
    ATOMIC_COUNTER_BARRIER_BIT           =       4096_u32
    ATOMIC_COUNTER_BARRIER_BIT_EXT       =       4096_u32
    SHADER_STORAGE_BARRIER_BIT           =       8192_u32
    CLIENT_MAPPED_BUFFER_BARRIER_BIT     =      16384_u32
    CLIENT_MAPPED_BUFFER_BARRIER_BIT_EXT =      16384_u32
    QUERY_BUFFER_BARRIER_BIT             =      32768_u32
    ALL_BARRIER_BITS                     = 4294967295_u32
    ALL_BARRIER_BITS_EXT                 = 4294967295_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum OcclusionQueryEventMaskAMD : UInt32
    QUERY_DEPTH_PASS_EVENT_BIT_AMD        =          1_u32
    QUERY_DEPTH_FAIL_EVENT_BIT_AMD        =          2_u32
    QUERY_STENCIL_FAIL_EVENT_BIT_AMD      =          4_u32
    QUERY_DEPTH_BOUNDS_FAIL_EVENT_BIT_AMD =          8_u32
    QUERY_ALL_EVENT_BITS_AMD              = 4294967295_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SyncObjectMask : UInt32
    SYNC_FLUSH_COMMANDS_BIT       = 1_u32
    SYNC_FLUSH_COMMANDS_BIT_APPLE = 1_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum UseProgramStageMask : UInt32
    VERTEX_SHADER_BIT              =          1_u32
    VERTEX_SHADER_BIT_EXT          =          1_u32
    FRAGMENT_SHADER_BIT            =          2_u32
    FRAGMENT_SHADER_BIT_EXT        =          2_u32
    GEOMETRY_SHADER_BIT            =          4_u32
    GEOMETRY_SHADER_BIT_EXT        =          4_u32
    GEOMETRY_SHADER_BIT_OES        =          4_u32
    TESS_CONTROL_SHADER_BIT        =          8_u32
    TESS_CONTROL_SHADER_BIT_EXT    =          8_u32
    TESS_CONTROL_SHADER_BIT_OES    =          8_u32
    TESS_EVALUATION_SHADER_BIT     =         16_u32
    TESS_EVALUATION_SHADER_BIT_EXT =         16_u32
    TESS_EVALUATION_SHADER_BIT_OES =         16_u32
    COMPUTE_SHADER_BIT             =         32_u32
    MESH_SHADER_BIT_NV             =         64_u32
    MESH_SHADER_BIT_EXT            =         64_u32
    TASK_SHADER_BIT_NV             =        128_u32
    TASK_SHADER_BIT_EXT            =        128_u32
    ALL_SHADER_BITS                = 4294967295_u32
    ALL_SHADER_BITS_EXT            = 4294967295_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SubgroupSupportedFeatures : UInt32
    SUBGROUP_FEATURE_BASIC_BIT_KHR            =   1_u32
    SUBGROUP_FEATURE_VOTE_BIT_KHR             =   2_u32
    SUBGROUP_FEATURE_ARITHMETIC_BIT_KHR       =   4_u32
    SUBGROUP_FEATURE_BALLOT_BIT_KHR           =   8_u32
    SUBGROUP_FEATURE_SHUFFLE_BIT_KHR          =  16_u32
    SUBGROUP_FEATURE_SHUFFLE_RELATIVE_BIT_KHR =  32_u32
    SUBGROUP_FEATURE_CLUSTERED_BIT_KHR        =  64_u32
    SUBGROUP_FEATURE_QUAD_BIT_KHR             = 128_u32
    SUBGROUP_FEATURE_PARTITIONED_BIT_NV       = 256_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureStorageMaskAMD : UInt32
    TEXTURE_STORAGE_SPARSE_BIT_AMD = 1_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentShaderDestMaskATI : UInt32
    RED_BIT_ATI   = 1_u32
    GREEN_BIT_ATI = 2_u32
    BLUE_BIT_ATI  = 4_u32
    NONE          = 0_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentShaderDestModMaskATI : UInt32
    TYPE_2X_BIT_ATI  =  1_u32
    TYPE_4X_BIT_ATI  =  2_u32
    TYPE_8X_BIT_ATI  =  4_u32
    HALF_BIT_ATI     =  8_u32
    QUARTER_BIT_ATI  = 16_u32
    EIGHTH_BIT_ATI   = 32_u32
    SATURATE_BIT_ATI = 64_u32
    NONE             =  0_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentShaderColorModMaskATI : UInt32
    TYPE_2X_BIT_ATI = 1_u32
    COMP_BIT_ATI    = 2_u32
    NEGATE_BIT_ATI  = 4_u32
    BIAS_BIT_ATI    = 8_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TraceMaskMESA : UInt32
    TRACE_OPERATIONS_BIT_MESA =     1_u32
    TRACE_PRIMITIVES_BIT_MESA =     2_u32
    TRACE_ARRAYS_BIT_MESA     =     4_u32
    TRACE_TEXTURES_BIT_MESA   =     8_u32
    TRACE_PIXELS_BIT_MESA     =    16_u32
    TRACE_ERRORS_BIT_MESA     =    32_u32
    TRACE_ALL_BITS_MESA       = 65535_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathFontStyle : UInt32
    BOLD_BIT_NV   = 1_u32
    ITALIC_BIT_NV = 2_u32
    NONE          = 0_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathMetricMask : UInt32
    GLYPH_WIDTH_BIT_NV                      =         1_u32
    GLYPH_HEIGHT_BIT_NV                     =         2_u32
    GLYPH_HORIZONTAL_BEARING_X_BIT_NV       =         4_u32
    GLYPH_HORIZONTAL_BEARING_Y_BIT_NV       =         8_u32
    GLYPH_HORIZONTAL_BEARING_ADVANCE_BIT_NV =        16_u32
    GLYPH_VERTICAL_BEARING_X_BIT_NV         =        32_u32
    GLYPH_VERTICAL_BEARING_Y_BIT_NV         =        64_u32
    GLYPH_VERTICAL_BEARING_ADVANCE_BIT_NV   =       128_u32
    GLYPH_HAS_KERNING_BIT_NV                =       256_u32
    FONT_X_MIN_BOUNDS_BIT_NV                =     65536_u32
    FONT_Y_MIN_BOUNDS_BIT_NV                =    131072_u32
    FONT_X_MAX_BOUNDS_BIT_NV                =    262144_u32
    FONT_Y_MAX_BOUNDS_BIT_NV                =    524288_u32
    FONT_UNITS_PER_EM_BIT_NV                =   1048576_u32
    FONT_ASCENDER_BIT_NV                    =   2097152_u32
    FONT_DESCENDER_BIT_NV                   =   4194304_u32
    FONT_HEIGHT_BIT_NV                      =   8388608_u32
    FONT_MAX_ADVANCE_WIDTH_BIT_NV           =  16777216_u32
    FONT_MAX_ADVANCE_HEIGHT_BIT_NV          =  33554432_u32
    FONT_UNDERLINE_POSITION_BIT_NV          =  67108864_u32
    FONT_UNDERLINE_THICKNESS_BIT_NV         = 134217728_u32
    FONT_HAS_KERNING_BIT_NV                 = 268435456_u32
    FONT_NUM_GLYPH_INDICES_BIT_NV           = 536870912_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PerformanceQueryCapsMaskINTEL : UInt32
    PERFQUERY_SINGLE_CONTEXT_INTEL = 0_u32
    PERFQUERY_GLOBAL_CONTEXT_INTEL = 1_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexHintsMaskPGI : UInt32
    VERTEX23_BIT_PGI                =          4_u32
    VERTEX4_BIT_PGI                 =          8_u32
    COLOR3_BIT_PGI                  =      65536_u32
    COLOR4_BIT_PGI                  =     131072_u32
    EDGEFLAG_BIT_PGI                =     262144_u32
    INDEX_BIT_PGI                   =     524288_u32
    MAT_AMBIENT_BIT_PGI             =    1048576_u32
    MAT_AMBIENT_AND_DIFFUSE_BIT_PGI =    2097152_u32
    MAT_DIFFUSE_BIT_PGI             =    4194304_u32
    MAT_EMISSION_BIT_PGI            =    8388608_u32
    MAT_COLOR_INDEXES_BIT_PGI       =   16777216_u32
    MAT_SHININESS_BIT_PGI           =   33554432_u32
    MAT_SPECULAR_BIT_PGI            =   67108864_u32
    NORMAL_BIT_PGI                  =  134217728_u32
    TEXCOORD1_BIT_PGI               =  268435456_u32
    TEXCOORD2_BIT_PGI               =  536870912_u32
    TEXCOORD3_BIT_PGI               = 1073741824_u32
    TEXCOORD4_BIT_PGI               = 2147483648_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BufferBitQCOM : UInt32
    COLOR_BUFFER_BIT0_QCOM       =          1_u32
    COLOR_BUFFER_BIT1_QCOM       =          2_u32
    COLOR_BUFFER_BIT2_QCOM       =          4_u32
    COLOR_BUFFER_BIT3_QCOM       =          8_u32
    COLOR_BUFFER_BIT4_QCOM       =         16_u32
    COLOR_BUFFER_BIT5_QCOM       =         32_u32
    COLOR_BUFFER_BIT6_QCOM       =         64_u32
    COLOR_BUFFER_BIT7_QCOM       =        128_u32
    DEPTH_BUFFER_BIT0_QCOM       =        256_u32
    DEPTH_BUFFER_BIT1_QCOM       =        512_u32
    DEPTH_BUFFER_BIT2_QCOM       =       1024_u32
    DEPTH_BUFFER_BIT3_QCOM       =       2048_u32
    DEPTH_BUFFER_BIT4_QCOM       =       4096_u32
    DEPTH_BUFFER_BIT5_QCOM       =       8192_u32
    DEPTH_BUFFER_BIT6_QCOM       =      16384_u32
    DEPTH_BUFFER_BIT7_QCOM       =      32768_u32
    STENCIL_BUFFER_BIT0_QCOM     =      65536_u32
    STENCIL_BUFFER_BIT1_QCOM     =     131072_u32
    STENCIL_BUFFER_BIT2_QCOM     =     262144_u32
    STENCIL_BUFFER_BIT3_QCOM     =     524288_u32
    STENCIL_BUFFER_BIT4_QCOM     =    1048576_u32
    STENCIL_BUFFER_BIT5_QCOM     =    2097152_u32
    STENCIL_BUFFER_BIT6_QCOM     =    4194304_u32
    STENCIL_BUFFER_BIT7_QCOM     =    8388608_u32
    MULTISAMPLE_BUFFER_BIT0_QCOM =   16777216_u32
    MULTISAMPLE_BUFFER_BIT1_QCOM =   33554432_u32
    MULTISAMPLE_BUFFER_BIT2_QCOM =   67108864_u32
    MULTISAMPLE_BUFFER_BIT3_QCOM =  134217728_u32
    MULTISAMPLE_BUFFER_BIT4_QCOM =  268435456_u32
    MULTISAMPLE_BUFFER_BIT5_QCOM =  536870912_u32
    MULTISAMPLE_BUFFER_BIT6_QCOM = 1073741824_u32
    MULTISAMPLE_BUFFER_BIT7_QCOM = 2147483648_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FoveationConfigBitQCOM : UInt32
    FOVEATION_ENABLE_BIT_QCOM                   = 1_u32
    FOVEATION_SCALED_BIN_METHOD_BIT_QCOM        = 2_u32
    FOVEATION_SUBSAMPLED_LAYOUT_METHOD_BIT_QCOM = 4_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FfdMaskSGIX : UInt32
    TEXTURE_DEFORMATION_BIT_SGIX  = 1_u32
    GEOMETRY_DEFORMATION_BIT_SGIX = 2_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ClientPointerFlagsMESA : UInt32
    CLIENT_POINTER_RELEASE_ALL_MESA = 1_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CommandOpcodesNV : UInt32
    TERMINATE_SEQUENCE_COMMAND_NV      =  0_u32
    NOP_COMMAND_NV                     =  1_u32
    DRAW_ELEMENTS_COMMAND_NV           =  2_u32
    DRAW_ARRAYS_COMMAND_NV             =  3_u32
    DRAW_ELEMENTS_STRIP_COMMAND_NV     =  4_u32
    DRAW_ARRAYS_STRIP_COMMAND_NV       =  5_u32
    DRAW_ELEMENTS_INSTANCED_COMMAND_NV =  6_u32
    DRAW_ARRAYS_INSTANCED_COMMAND_NV   =  7_u32
    ELEMENT_ADDRESS_COMMAND_NV         =  8_u32
    ATTRIBUTE_ADDRESS_COMMAND_NV       =  9_u32
    UNIFORM_ADDRESS_COMMAND_NV         = 10_u32
    BLEND_COLOR_COMMAND_NV             = 11_u32
    STENCIL_REF_COMMAND_NV             = 12_u32
    LINE_WIDTH_COMMAND_NV              = 13_u32
    POLYGON_OFFSET_COMMAND_NV          = 14_u32
    ALPHA_REF_COMMAND_NV               = 15_u32
    VIEWPORT_COMMAND_NV                = 16_u32
    SCISSOR_COMMAND_NV                 = 17_u32
    FRONT_FACE_COMMAND_NV              = 18_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MapTextureFormatINTEL : UInt32
    LAYOUT_DEFAULT_INTEL           = 0_u32
    LAYOUT_LINEAR_INTEL            = 1_u32
    LAYOUT_LINEAR_CPU_CACHED_INTEL = 2_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathCoordType : UInt32
    CLOSE_PATH_NV                         =   0_u32
    MOVE_TO_NV                            =   2_u32
    RELATIVE_MOVE_TO_NV                   =   3_u32
    LINE_TO_NV                            =   4_u32
    RELATIVE_LINE_TO_NV                   =   5_u32
    HORIZONTAL_LINE_TO_NV                 =   6_u32
    RELATIVE_HORIZONTAL_LINE_TO_NV        =   7_u32
    VERTICAL_LINE_TO_NV                   =   8_u32
    RELATIVE_VERTICAL_LINE_TO_NV          =   9_u32
    QUADRATIC_CURVE_TO_NV                 =  10_u32
    RELATIVE_QUADRATIC_CURVE_TO_NV        =  11_u32
    CUBIC_CURVE_TO_NV                     =  12_u32
    RELATIVE_CUBIC_CURVE_TO_NV            =  13_u32
    SMOOTH_QUADRATIC_CURVE_TO_NV          =  14_u32
    RELATIVE_SMOOTH_QUADRATIC_CURVE_TO_NV =  15_u32
    SMOOTH_CUBIC_CURVE_TO_NV              =  16_u32
    RELATIVE_SMOOTH_CUBIC_CURVE_TO_NV     =  17_u32
    SMALL_CCW_ARC_TO_NV                   =  18_u32
    RELATIVE_SMALL_CCW_ARC_TO_NV          =  19_u32
    SMALL_CW_ARC_TO_NV                    =  20_u32
    RELATIVE_SMALL_CW_ARC_TO_NV           =  21_u32
    LARGE_CCW_ARC_TO_NV                   =  22_u32
    RELATIVE_LARGE_CCW_ARC_TO_NV          =  23_u32
    LARGE_CW_ARC_TO_NV                    =  24_u32
    RELATIVE_LARGE_CW_ARC_TO_NV           =  25_u32
    CONIC_CURVE_TO_NV                     =  26_u32
    RELATIVE_CONIC_CURVE_TO_NV            =  27_u32
    ROUNDED_RECT_NV                       = 232_u32
    RELATIVE_ROUNDED_RECT_NV              = 233_u32
    ROUNDED_RECT2_NV                      = 234_u32
    RELATIVE_ROUNDED_RECT2_NV             = 235_u32
    ROUNDED_RECT4_NV                      = 236_u32
    RELATIVE_ROUNDED_RECT4_NV             = 237_u32
    ROUNDED_RECT8_NV                      = 238_u32
    RELATIVE_ROUNDED_RECT8_NV             = 239_u32
    RESTART_PATH_NV                       = 240_u32
    DUP_FIRST_CUBIC_CURVE_TO_NV           = 242_u32
    DUP_LAST_CUBIC_CURVE_TO_NV            = 244_u32
    RECT_NV                               = 246_u32
    RELATIVE_RECT_NV                      = 247_u32
    CIRCULAR_CCW_ARC_TO_NV                = 248_u32
    CIRCULAR_CW_ARC_TO_NV                 = 250_u32
    CIRCULAR_TANGENT_ARC_TO_NV            = 252_u32
    ARC_TO_NV                             = 254_u32
    RELATIVE_ARC_TO_NV                    = 255_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TransformFeedbackTokenNV : Int32
    NEXT_BUFFER_NV      = -2_i32
    SKIP_COMPONENTS4_NV = -3_i32
    SKIP_COMPONENTS3_NV = -4_i32
    SKIP_COMPONENTS2_NV = -5_i32
    SKIP_COMPONENTS1_NV = -6_i32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TriangleListSUN : UInt32
    RESTART_SUN        = 1_u32
    REPLACE_MIDDLE_SUN = 2_u32
    REPLACE_OLDEST_SUN = 3_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SpecialNumbers : UInt64
    FALSE                 =                    0_u64
    NO_ERROR              =                    0_u64
    ZERO                  =                    0_u64
    NONE                  =                    0_u64
    NONE_OES              =                    0_u64
    TRUE                  =                    1_u64
    ONE                   =                    1_u64
    INVALID_INDEX         =           4294967295_u64
    ALL_PIXELS_AMD        =           4294967295_u64
    TIMEOUT_IGNORED       = 18446744073709551615_u64
    TIMEOUT_IGNORED_APPLE = 18446744073709551615_u64
    VERSION_ES_CL_1_0     =                    1_u64
    VERSION_ES_CM_1_1     =                    1_u64
    VERSION_ES_CL_1_1     =                    1_u64
    UUID_SIZE_EXT         =                   16_u64
    LUID_SIZE_EXT         =                    8_u64

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum Boolean : UInt32
    FALSE = 0_u32
    TRUE  = 1_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexShaderWriteMaskEXT : UInt32
    FALSE = 0_u32
    TRUE  = 1_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ClampColorModeARB : UInt32
    FALSE          =     0_u32
    TRUE           =     1_u32
    FIXED_ONLY     = 35101_u32
    FIXED_ONLY_ARB = 35101_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GraphicsResetStatus : UInt32
    NO_ERROR               =     0_u32
    GUILTY_CONTEXT_RESET   = 33363_u32
    INNOCENT_CONTEXT_RESET = 33364_u32
    UNKNOWN_CONTEXT_RESET  = 33365_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ErrorCode : UInt32
    NO_ERROR                          =     0_u32
    INVALID_ENUM                      =  1280_u32
    INVALID_VALUE                     =  1281_u32
    INVALID_OPERATION                 =  1282_u32
    STACK_OVERFLOW                    =  1283_u32
    STACK_UNDERFLOW                   =  1284_u32
    OUT_OF_MEMORY                     =  1285_u32
    INVALID_FRAMEBUFFER_OPERATION     =  1286_u32
    INVALID_FRAMEBUFFER_OPERATION_EXT =  1286_u32
    INVALID_FRAMEBUFFER_OPERATION_OES =  1286_u32
    TABLE_TOO_LARGE_EXT               = 32817_u32
    TABLE_TOO_LARGE                   = 32817_u32
    TEXTURE_TOO_LARGE_EXT             = 32869_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureSwizzle : UInt32
    ZERO  =    0_u32
    ONE   =    1_u32
    RED   = 6403_u32
    GREEN = 6404_u32
    BLUE  = 6405_u32
    ALPHA = 6406_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum StencilOp : UInt32
    ZERO      =     0_u32
    INVERT    =  5386_u32
    KEEP      =  7680_u32
    REPLACE   =  7681_u32
    INCR      =  7682_u32
    DECR      =  7683_u32
    INCR_WRAP = 34055_u32
    DECR_WRAP = 34056_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BlendingFactor : UInt32
    ZERO                     =     0_u32
    ONE                      =     1_u32
    SRC_COLOR                =   768_u32
    ONE_MINUS_SRC_COLOR      =   769_u32
    SRC_ALPHA                =   770_u32
    ONE_MINUS_SRC_ALPHA      =   771_u32
    DST_ALPHA                =   772_u32
    ONE_MINUS_DST_ALPHA      =   773_u32
    DST_COLOR                =   774_u32
    ONE_MINUS_DST_COLOR      =   775_u32
    SRC_ALPHA_SATURATE       =   776_u32
    CONSTANT_COLOR           = 32769_u32
    ONE_MINUS_CONSTANT_COLOR = 32770_u32
    CONSTANT_ALPHA           = 32771_u32
    ONE_MINUS_CONSTANT_ALPHA = 32772_u32
    SRC1_ALPHA               = 34185_u32
    SRC1_COLOR               = 35065_u32
    ONE_MINUS_SRC1_COLOR     = 35066_u32
    ONE_MINUS_SRC1_ALPHA     = 35067_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentShaderGenericSourceATI : UInt32
    ZERO                       =     0_u32
    ONE                        =     1_u32
    PRIMARY_COLOR              = 34167_u32
    PRIMARY_COLOR_ARB          = 34167_u32
    PRIMARY_COLOR_EXT          = 34167_u32
    REG_0_ATI                  = 35105_u32
    REG_1_ATI                  = 35106_u32
    REG_2_ATI                  = 35107_u32
    REG_3_ATI                  = 35108_u32
    REG_4_ATI                  = 35109_u32
    REG_5_ATI                  = 35110_u32
    REG_6_ATI                  = 35111_u32
    REG_7_ATI                  = 35112_u32
    REG_8_ATI                  = 35113_u32
    REG_9_ATI                  = 35114_u32
    REG_10_ATI                 = 35115_u32
    REG_11_ATI                 = 35116_u32
    REG_12_ATI                 = 35117_u32
    REG_13_ATI                 = 35118_u32
    REG_14_ATI                 = 35119_u32
    REG_15_ATI                 = 35120_u32
    REG_16_ATI                 = 35121_u32
    REG_17_ATI                 = 35122_u32
    REG_18_ATI                 = 35123_u32
    REG_19_ATI                 = 35124_u32
    REG_20_ATI                 = 35125_u32
    REG_21_ATI                 = 35126_u32
    REG_22_ATI                 = 35127_u32
    REG_23_ATI                 = 35128_u32
    REG_24_ATI                 = 35129_u32
    REG_25_ATI                 = 35130_u32
    REG_26_ATI                 = 35131_u32
    REG_27_ATI                 = 35132_u32
    REG_28_ATI                 = 35133_u32
    REG_29_ATI                 = 35134_u32
    REG_30_ATI                 = 35135_u32
    REG_31_ATI                 = 35136_u32
    CON_0_ATI                  = 35137_u32
    CON_1_ATI                  = 35138_u32
    CON_2_ATI                  = 35139_u32
    CON_3_ATI                  = 35140_u32
    CON_4_ATI                  = 35141_u32
    CON_5_ATI                  = 35142_u32
    CON_6_ATI                  = 35143_u32
    CON_7_ATI                  = 35144_u32
    CON_8_ATI                  = 35145_u32
    CON_9_ATI                  = 35146_u32
    CON_10_ATI                 = 35147_u32
    CON_11_ATI                 = 35148_u32
    CON_12_ATI                 = 35149_u32
    CON_13_ATI                 = 35150_u32
    CON_14_ATI                 = 35151_u32
    CON_15_ATI                 = 35152_u32
    CON_16_ATI                 = 35153_u32
    CON_17_ATI                 = 35154_u32
    CON_18_ATI                 = 35155_u32
    CON_19_ATI                 = 35156_u32
    CON_20_ATI                 = 35157_u32
    CON_21_ATI                 = 35158_u32
    CON_22_ATI                 = 35159_u32
    CON_23_ATI                 = 35160_u32
    CON_24_ATI                 = 35161_u32
    CON_25_ATI                 = 35162_u32
    CON_26_ATI                 = 35163_u32
    CON_27_ATI                 = 35164_u32
    CON_28_ATI                 = 35165_u32
    CON_29_ATI                 = 35166_u32
    CON_30_ATI                 = 35167_u32
    CON_31_ATI                 = 35168_u32
    SECONDARY_INTERPOLATOR_ATI = 35181_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentShaderValueRepATI : UInt32
    NONE  =    0_u32
    RED   = 6403_u32
    GREEN = 6404_u32
    BLUE  = 6405_u32
    ALPHA = 6406_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SyncBehaviorFlags : UInt32
    NONE = 0_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureCompareMode : UInt32
    NONE                   =     0_u32
    COMPARE_R_TO_TEXTURE   = 34894_u32
    COMPARE_REF_TO_TEXTURE = 34894_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathColorFormat : UInt32
    NONE            =     0_u32
    ALPHA           =  6406_u32
    RGB             =  6407_u32
    RGBA            =  6408_u32
    LUMINANCE       =  6409_u32
    LUMINANCE_ALPHA =  6410_u32
    INTENSITY       = 32841_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CombinerBiasNV : UInt32
    NONE                         =     0_u32
    BIAS_BY_NEGATIVE_ONE_HALF_NV = 34113_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CombinerScaleNV : UInt32
    NONE                 =     0_u32
    SCALE_BY_TWO_NV      = 34110_u32
    SCALE_BY_FOUR_NV     = 34111_u32
    SCALE_BY_ONE_HALF_NV = 34112_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum DrawBufferMode : UInt32
    NONE                  =     0_u32
    NONE_OES              =     0_u32
    FRONT_LEFT            =  1024_u32
    FRONT_RIGHT           =  1025_u32
    BACK_LEFT             =  1026_u32
    BACK_RIGHT            =  1027_u32
    FRONT                 =  1028_u32
    BACK                  =  1029_u32
    LEFT                  =  1030_u32
    RIGHT                 =  1031_u32
    FRONT_AND_BACK        =  1032_u32
    AUX0                  =  1033_u32
    AUX1                  =  1034_u32
    AUX2                  =  1035_u32
    AUX3                  =  1036_u32
    COLOR_ATTACHMENT0     = 36064_u32
    COLOR_ATTACHMENT0_NV  = 36064_u32
    COLOR_ATTACHMENT1     = 36065_u32
    COLOR_ATTACHMENT1_NV  = 36065_u32
    COLOR_ATTACHMENT2     = 36066_u32
    COLOR_ATTACHMENT2_NV  = 36066_u32
    COLOR_ATTACHMENT3     = 36067_u32
    COLOR_ATTACHMENT3_NV  = 36067_u32
    COLOR_ATTACHMENT4     = 36068_u32
    COLOR_ATTACHMENT4_NV  = 36068_u32
    COLOR_ATTACHMENT5     = 36069_u32
    COLOR_ATTACHMENT5_NV  = 36069_u32
    COLOR_ATTACHMENT6     = 36070_u32
    COLOR_ATTACHMENT6_NV  = 36070_u32
    COLOR_ATTACHMENT7     = 36071_u32
    COLOR_ATTACHMENT7_NV  = 36071_u32
    COLOR_ATTACHMENT8     = 36072_u32
    COLOR_ATTACHMENT8_NV  = 36072_u32
    COLOR_ATTACHMENT9     = 36073_u32
    COLOR_ATTACHMENT9_NV  = 36073_u32
    COLOR_ATTACHMENT10    = 36074_u32
    COLOR_ATTACHMENT10_NV = 36074_u32
    COLOR_ATTACHMENT11    = 36075_u32
    COLOR_ATTACHMENT11_NV = 36075_u32
    COLOR_ATTACHMENT12    = 36076_u32
    COLOR_ATTACHMENT12_NV = 36076_u32
    COLOR_ATTACHMENT13    = 36077_u32
    COLOR_ATTACHMENT13_NV = 36077_u32
    COLOR_ATTACHMENT14    = 36078_u32
    COLOR_ATTACHMENT14_NV = 36078_u32
    COLOR_ATTACHMENT15    = 36079_u32
    COLOR_ATTACHMENT15_NV = 36079_u32
    COLOR_ATTACHMENT16    = 36080_u32
    COLOR_ATTACHMENT17    = 36081_u32
    COLOR_ATTACHMENT18    = 36082_u32
    COLOR_ATTACHMENT19    = 36083_u32
    COLOR_ATTACHMENT20    = 36084_u32
    COLOR_ATTACHMENT21    = 36085_u32
    COLOR_ATTACHMENT22    = 36086_u32
    COLOR_ATTACHMENT23    = 36087_u32
    COLOR_ATTACHMENT24    = 36088_u32
    COLOR_ATTACHMENT25    = 36089_u32
    COLOR_ATTACHMENT26    = 36090_u32
    COLOR_ATTACHMENT27    = 36091_u32
    COLOR_ATTACHMENT28    = 36092_u32
    COLOR_ATTACHMENT29    = 36093_u32
    COLOR_ATTACHMENT30    = 36094_u32
    COLOR_ATTACHMENT31    = 36095_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelTexGenModeSGIX : UInt32
    NONE                         =     0_u32
    ALPHA                        =  6406_u32
    RGB                          =  6407_u32
    RGBA                         =  6408_u32
    PIXEL_TEX_GEN_Q_CEILING_SGIX = 33156_u32
    PIXEL_TEX_GEN_Q_ROUND_SGIX   = 33157_u32
    PIXEL_TEX_GEN_Q_FLOOR_SGIX   = 33158_u32
    PIXEL_TEX_GEN_ALPHA_LS_SGIX  = 33161_u32
    PIXEL_TEX_GEN_ALPHA_MS_SGIX  = 33162_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ReadBufferMode : UInt32
    NONE               =     0_u32
    NONE_OES           =     0_u32
    FRONT_LEFT         =  1024_u32
    FRONT_RIGHT        =  1025_u32
    BACK_LEFT          =  1026_u32
    BACK_RIGHT         =  1027_u32
    FRONT              =  1028_u32
    BACK               =  1029_u32
    LEFT               =  1030_u32
    RIGHT              =  1031_u32
    AUX0               =  1033_u32
    AUX1               =  1034_u32
    AUX2               =  1035_u32
    AUX3               =  1036_u32
    COLOR_ATTACHMENT0  = 36064_u32
    COLOR_ATTACHMENT1  = 36065_u32
    COLOR_ATTACHMENT2  = 36066_u32
    COLOR_ATTACHMENT3  = 36067_u32
    COLOR_ATTACHMENT4  = 36068_u32
    COLOR_ATTACHMENT5  = 36069_u32
    COLOR_ATTACHMENT6  = 36070_u32
    COLOR_ATTACHMENT7  = 36071_u32
    COLOR_ATTACHMENT8  = 36072_u32
    COLOR_ATTACHMENT9  = 36073_u32
    COLOR_ATTACHMENT10 = 36074_u32
    COLOR_ATTACHMENT11 = 36075_u32
    COLOR_ATTACHMENT12 = 36076_u32
    COLOR_ATTACHMENT13 = 36077_u32
    COLOR_ATTACHMENT14 = 36078_u32
    COLOR_ATTACHMENT15 = 36079_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ColorBuffer : UInt32
    NONE               =     0_u32
    FRONT_LEFT         =  1024_u32
    FRONT_RIGHT        =  1025_u32
    BACK_LEFT          =  1026_u32
    BACK_RIGHT         =  1027_u32
    FRONT              =  1028_u32
    BACK               =  1029_u32
    LEFT               =  1030_u32
    RIGHT              =  1031_u32
    FRONT_AND_BACK     =  1032_u32
    COLOR_ATTACHMENT0  = 36064_u32
    COLOR_ATTACHMENT1  = 36065_u32
    COLOR_ATTACHMENT2  = 36066_u32
    COLOR_ATTACHMENT3  = 36067_u32
    COLOR_ATTACHMENT4  = 36068_u32
    COLOR_ATTACHMENT5  = 36069_u32
    COLOR_ATTACHMENT6  = 36070_u32
    COLOR_ATTACHMENT7  = 36071_u32
    COLOR_ATTACHMENT8  = 36072_u32
    COLOR_ATTACHMENT9  = 36073_u32
    COLOR_ATTACHMENT10 = 36074_u32
    COLOR_ATTACHMENT11 = 36075_u32
    COLOR_ATTACHMENT12 = 36076_u32
    COLOR_ATTACHMENT13 = 36077_u32
    COLOR_ATTACHMENT14 = 36078_u32
    COLOR_ATTACHMENT15 = 36079_u32
    COLOR_ATTACHMENT16 = 36080_u32
    COLOR_ATTACHMENT17 = 36081_u32
    COLOR_ATTACHMENT18 = 36082_u32
    COLOR_ATTACHMENT19 = 36083_u32
    COLOR_ATTACHMENT20 = 36084_u32
    COLOR_ATTACHMENT21 = 36085_u32
    COLOR_ATTACHMENT22 = 36086_u32
    COLOR_ATTACHMENT23 = 36087_u32
    COLOR_ATTACHMENT24 = 36088_u32
    COLOR_ATTACHMENT25 = 36089_u32
    COLOR_ATTACHMENT26 = 36090_u32
    COLOR_ATTACHMENT27 = 36091_u32
    COLOR_ATTACHMENT28 = 36092_u32
    COLOR_ATTACHMENT29 = 36093_u32
    COLOR_ATTACHMENT30 = 36094_u32
    COLOR_ATTACHMENT31 = 36095_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathGenMode : UInt32
    NONE                        =     0_u32
    EYE_LINEAR                  =  9216_u32
    OBJECT_LINEAR               =  9217_u32
    CONSTANT                    = 34166_u32
    PATH_OBJECT_BOUNDING_BOX_NV = 37002_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathTransformType : UInt32
    NONE                   =     0_u32
    TRANSLATE_X_NV         = 37006_u32
    TRANSLATE_Y_NV         = 37007_u32
    TRANSLATE_2D_NV        = 37008_u32
    TRANSLATE_3D_NV        = 37009_u32
    AFFINE_2D_NV           = 37010_u32
    AFFINE_3D_NV           = 37012_u32
    TRANSPOSE_AFFINE_2D_NV = 37014_u32
    TRANSPOSE_AFFINE_3D_NV = 37016_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PrimitiveType : UInt32
    POINTS                       =  0_u32
    LINES                        =  1_u32
    LINE_LOOP                    =  2_u32
    LINE_STRIP                   =  3_u32
    TRIANGLES                    =  4_u32
    TRIANGLE_STRIP               =  5_u32
    TRIANGLE_FAN                 =  6_u32
    QUADS                        =  7_u32
    QUADS_EXT                    =  7_u32
    QUAD_STRIP                   =  8_u32
    POLYGON                      =  9_u32
    LINES_ADJACENCY              = 10_u32
    LINES_ADJACENCY_ARB          = 10_u32
    LINES_ADJACENCY_EXT          = 10_u32
    LINE_STRIP_ADJACENCY         = 11_u32
    LINE_STRIP_ADJACENCY_ARB     = 11_u32
    LINE_STRIP_ADJACENCY_EXT     = 11_u32
    TRIANGLES_ADJACENCY          = 12_u32
    TRIANGLES_ADJACENCY_ARB      = 12_u32
    TRIANGLES_ADJACENCY_EXT      = 12_u32
    TRIANGLE_STRIP_ADJACENCY     = 13_u32
    TRIANGLE_STRIP_ADJACENCY_ARB = 13_u32
    TRIANGLE_STRIP_ADJACENCY_EXT = 13_u32
    PATCHES                      = 14_u32
    PATCHES_EXT                  = 14_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum AccumOp : UInt32
    ACCUM  = 256_u32
    LOAD   = 257_u32
    RETURN = 258_u32
    MULT   = 259_u32
    ADD    = 260_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureEnvMode : UInt32
    ADD                   =   260_u32
    BLEND                 =  3042_u32
    REPLACE               =  7681_u32
    MODULATE              =  8448_u32
    DECAL                 =  8449_u32
    REPLACE_EXT           = 32866_u32
    TEXTURE_ENV_BIAS_SGIX = 32958_u32
    COMBINE               = 34160_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum LightEnvModeSGIX : UInt32
    ADD      =  260_u32
    REPLACE  = 7681_u32
    MODULATE = 8448_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum StencilFunction : UInt32
    NEVER    = 512_u32
    LESS     = 513_u32
    EQUAL    = 514_u32
    LEQUAL   = 515_u32
    GREATER  = 516_u32
    NOTEQUAL = 517_u32
    GEQUAL   = 518_u32
    ALWAYS   = 519_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum IndexFunctionEXT : UInt32
    NEVER    = 512_u32
    LESS     = 513_u32
    EQUAL    = 514_u32
    LEQUAL   = 515_u32
    GREATER  = 516_u32
    NOTEQUAL = 517_u32
    GEQUAL   = 518_u32
    ALWAYS   = 519_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum AlphaFunction : UInt32
    NEVER    = 512_u32
    LESS     = 513_u32
    EQUAL    = 514_u32
    LEQUAL   = 515_u32
    GREATER  = 516_u32
    NOTEQUAL = 517_u32
    GEQUAL   = 518_u32
    ALWAYS   = 519_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum DepthFunction : UInt32
    NEVER    = 512_u32
    LESS     = 513_u32
    EQUAL    = 514_u32
    LEQUAL   = 515_u32
    GREATER  = 516_u32
    NOTEQUAL = 517_u32
    GEQUAL   = 518_u32
    ALWAYS   = 519_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TriangleFace : UInt32
    FRONT          = 1028_u32
    BACK           = 1029_u32
    FRONT_AND_BACK = 1032_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FeedbackType : UInt32
    TYPE_2D               = 1536_u32
    TYPE_3D               = 1537_u32
    TYPE_3D_COLOR         = 1538_u32
    TYPE_3D_COLOR_TEXTURE = 1539_u32
    TYPE_4D_COLOR_TEXTURE = 1540_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FeedBackToken : UInt32
    PASS_THROUGH_TOKEN = 1792_u32
    POINT_TOKEN        = 1793_u32
    LINE_TOKEN         = 1794_u32
    POLYGON_TOKEN      = 1795_u32
    BITMAP_TOKEN       = 1796_u32
    DRAW_PIXEL_TOKEN   = 1797_u32
    COPY_PIXEL_TOKEN   = 1798_u32
    LINE_RESET_TOKEN   = 1799_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FogMode : UInt32
    EXP           =  2048_u32
    EXP2          =  2049_u32
    LINEAR        =  9729_u32
    FOG_FUNC_SGIS = 33066_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FrontFaceDirection : UInt32
    CW  = 2304_u32
    CCW = 2305_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MapQuery : UInt32
    COEFF  = 2560_u32
    ORDER  = 2561_u32
    DOMAIN = 2562_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GetMapQuery : UInt32
    COEFF  = 2560_u32
    ORDER  = 2561_u32
    DOMAIN = 2562_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GetPName : UInt32
    CURRENT_COLOR                                                           =  2816_u32
    CURRENT_INDEX                                                           =  2817_u32
    CURRENT_NORMAL                                                          =  2818_u32
    CURRENT_TEXTURE_COORDS                                                  =  2819_u32
    CURRENT_RASTER_COLOR                                                    =  2820_u32
    CURRENT_RASTER_INDEX                                                    =  2821_u32
    CURRENT_RASTER_TEXTURE_COORDS                                           =  2822_u32
    CURRENT_RASTER_POSITION                                                 =  2823_u32
    CURRENT_RASTER_POSITION_VALID                                           =  2824_u32
    CURRENT_RASTER_DISTANCE                                                 =  2825_u32
    POINT_SMOOTH                                                            =  2832_u32
    POINT_SIZE                                                              =  2833_u32
    POINT_SIZE_RANGE                                                        =  2834_u32
    SMOOTH_POINT_SIZE_RANGE                                                 =  2834_u32
    POINT_SIZE_GRANULARITY                                                  =  2835_u32
    SMOOTH_POINT_SIZE_GRANULARITY                                           =  2835_u32
    LINE_SMOOTH                                                             =  2848_u32
    LINE_WIDTH                                                              =  2849_u32
    LINE_WIDTH_RANGE                                                        =  2850_u32
    SMOOTH_LINE_WIDTH_RANGE                                                 =  2850_u32
    LINE_WIDTH_GRANULARITY                                                  =  2851_u32
    SMOOTH_LINE_WIDTH_GRANULARITY                                           =  2851_u32
    LINE_STIPPLE                                                            =  2852_u32
    LINE_STIPPLE_PATTERN                                                    =  2853_u32
    LINE_STIPPLE_REPEAT                                                     =  2854_u32
    LIST_MODE                                                               =  2864_u32
    MAX_LIST_NESTING                                                        =  2865_u32
    LIST_BASE                                                               =  2866_u32
    LIST_INDEX                                                              =  2867_u32
    POLYGON_MODE                                                            =  2880_u32
    POLYGON_SMOOTH                                                          =  2881_u32
    POLYGON_STIPPLE                                                         =  2882_u32
    EDGE_FLAG                                                               =  2883_u32
    CULL_FACE                                                               =  2884_u32
    CULL_FACE_MODE                                                          =  2885_u32
    FRONT_FACE                                                              =  2886_u32
    LIGHTING                                                                =  2896_u32
    LIGHT_MODEL_LOCAL_VIEWER                                                =  2897_u32
    LIGHT_MODEL_TWO_SIDE                                                    =  2898_u32
    LIGHT_MODEL_AMBIENT                                                     =  2899_u32
    SHADE_MODEL                                                             =  2900_u32
    COLOR_MATERIAL_FACE                                                     =  2901_u32
    COLOR_MATERIAL_PARAMETER                                                =  2902_u32
    COLOR_MATERIAL                                                          =  2903_u32
    FOG                                                                     =  2912_u32
    FOG_INDEX                                                               =  2913_u32
    FOG_DENSITY                                                             =  2914_u32
    FOG_START                                                               =  2915_u32
    FOG_END                                                                 =  2916_u32
    FOG_MODE                                                                =  2917_u32
    FOG_COLOR                                                               =  2918_u32
    DEPTH_RANGE                                                             =  2928_u32
    DEPTH_TEST                                                              =  2929_u32
    DEPTH_WRITEMASK                                                         =  2930_u32
    DEPTH_CLEAR_VALUE                                                       =  2931_u32
    DEPTH_FUNC                                                              =  2932_u32
    ACCUM_CLEAR_VALUE                                                       =  2944_u32
    STENCIL_TEST                                                            =  2960_u32
    STENCIL_CLEAR_VALUE                                                     =  2961_u32
    STENCIL_FUNC                                                            =  2962_u32
    STENCIL_VALUE_MASK                                                      =  2963_u32
    STENCIL_FAIL                                                            =  2964_u32
    STENCIL_PASS_DEPTH_FAIL                                                 =  2965_u32
    STENCIL_PASS_DEPTH_PASS                                                 =  2966_u32
    STENCIL_REF                                                             =  2967_u32
    STENCIL_WRITEMASK                                                       =  2968_u32
    MATRIX_MODE                                                             =  2976_u32
    NORMALIZE                                                               =  2977_u32
    VIEWPORT                                                                =  2978_u32
    MODELVIEW_STACK_DEPTH                                                   =  2979_u32
    MODELVIEW0_STACK_DEPTH_EXT                                              =  2979_u32
    PROJECTION_STACK_DEPTH                                                  =  2980_u32
    TEXTURE_STACK_DEPTH                                                     =  2981_u32
    MODELVIEW_MATRIX                                                        =  2982_u32
    MODELVIEW0_MATRIX_EXT                                                   =  2982_u32
    PROJECTION_MATRIX                                                       =  2983_u32
    TEXTURE_MATRIX                                                          =  2984_u32
    ATTRIB_STACK_DEPTH                                                      =  2992_u32
    CLIENT_ATTRIB_STACK_DEPTH                                               =  2993_u32
    ALPHA_TEST                                                              =  3008_u32
    ALPHA_TEST_QCOM                                                         =  3008_u32
    ALPHA_TEST_FUNC                                                         =  3009_u32
    ALPHA_TEST_FUNC_QCOM                                                    =  3009_u32
    ALPHA_TEST_REF                                                          =  3010_u32
    ALPHA_TEST_REF_QCOM                                                     =  3010_u32
    DITHER                                                                  =  3024_u32
    BLEND_DST                                                               =  3040_u32
    BLEND_SRC                                                               =  3041_u32
    BLEND                                                                   =  3042_u32
    LOGIC_OP_MODE                                                           =  3056_u32
    INDEX_LOGIC_OP                                                          =  3057_u32
    LOGIC_OP                                                                =  3057_u32
    COLOR_LOGIC_OP                                                          =  3058_u32
    AUX_BUFFERS                                                             =  3072_u32
    DRAW_BUFFER                                                             =  3073_u32
    DRAW_BUFFER_EXT                                                         =  3073_u32
    READ_BUFFER                                                             =  3074_u32
    READ_BUFFER_EXT                                                         =  3074_u32
    READ_BUFFER_NV                                                          =  3074_u32
    SCISSOR_BOX                                                             =  3088_u32
    SCISSOR_TEST                                                            =  3089_u32
    INDEX_CLEAR_VALUE                                                       =  3104_u32
    INDEX_WRITEMASK                                                         =  3105_u32
    COLOR_CLEAR_VALUE                                                       =  3106_u32
    COLOR_WRITEMASK                                                         =  3107_u32
    INDEX_MODE                                                              =  3120_u32
    RGBA_MODE                                                               =  3121_u32
    DOUBLEBUFFER                                                            =  3122_u32
    STEREO                                                                  =  3123_u32
    RENDER_MODE                                                             =  3136_u32
    PERSPECTIVE_CORRECTION_HINT                                             =  3152_u32
    POINT_SMOOTH_HINT                                                       =  3153_u32
    LINE_SMOOTH_HINT                                                        =  3154_u32
    POLYGON_SMOOTH_HINT                                                     =  3155_u32
    FOG_HINT                                                                =  3156_u32
    TEXTURE_GEN_S                                                           =  3168_u32
    TEXTURE_GEN_T                                                           =  3169_u32
    TEXTURE_GEN_R                                                           =  3170_u32
    TEXTURE_GEN_Q                                                           =  3171_u32
    PIXEL_MAP_I_TO_I_SIZE                                                   =  3248_u32
    PIXEL_MAP_S_TO_S_SIZE                                                   =  3249_u32
    PIXEL_MAP_I_TO_R_SIZE                                                   =  3250_u32
    PIXEL_MAP_I_TO_G_SIZE                                                   =  3251_u32
    PIXEL_MAP_I_TO_B_SIZE                                                   =  3252_u32
    PIXEL_MAP_I_TO_A_SIZE                                                   =  3253_u32
    PIXEL_MAP_R_TO_R_SIZE                                                   =  3254_u32
    PIXEL_MAP_G_TO_G_SIZE                                                   =  3255_u32
    PIXEL_MAP_B_TO_B_SIZE                                                   =  3256_u32
    PIXEL_MAP_A_TO_A_SIZE                                                   =  3257_u32
    UNPACK_SWAP_BYTES                                                       =  3312_u32
    UNPACK_LSB_FIRST                                                        =  3313_u32
    UNPACK_ROW_LENGTH                                                       =  3314_u32
    UNPACK_SKIP_ROWS                                                        =  3315_u32
    UNPACK_SKIP_PIXELS                                                      =  3316_u32
    UNPACK_ALIGNMENT                                                        =  3317_u32
    PACK_SWAP_BYTES                                                         =  3328_u32
    PACK_LSB_FIRST                                                          =  3329_u32
    PACK_ROW_LENGTH                                                         =  3330_u32
    PACK_ROW_LENGTH_NV                                                      =  3330_u32
    PACK_SKIP_ROWS                                                          =  3331_u32
    PACK_SKIP_ROWS_NV                                                       =  3331_u32
    PACK_SKIP_PIXELS                                                        =  3332_u32
    PACK_SKIP_PIXELS_NV                                                     =  3332_u32
    PACK_ALIGNMENT                                                          =  3333_u32
    MAP_COLOR                                                               =  3344_u32
    MAP_STENCIL                                                             =  3345_u32
    INDEX_SHIFT                                                             =  3346_u32
    INDEX_OFFSET                                                            =  3347_u32
    RED_SCALE                                                               =  3348_u32
    RED_BIAS                                                                =  3349_u32
    ZOOM_X                                                                  =  3350_u32
    ZOOM_Y                                                                  =  3351_u32
    GREEN_SCALE                                                             =  3352_u32
    GREEN_BIAS                                                              =  3353_u32
    BLUE_SCALE                                                              =  3354_u32
    BLUE_BIAS                                                               =  3355_u32
    ALPHA_SCALE                                                             =  3356_u32
    ALPHA_BIAS                                                              =  3357_u32
    DEPTH_SCALE                                                             =  3358_u32
    DEPTH_BIAS                                                              =  3359_u32
    MAX_EVAL_ORDER                                                          =  3376_u32
    MAX_LIGHTS                                                              =  3377_u32
    MAX_CLIP_PLANES                                                         =  3378_u32
    MAX_CLIP_DISTANCES                                                      =  3378_u32
    MAX_TEXTURE_SIZE                                                        =  3379_u32
    MAX_PIXEL_MAP_TABLE                                                     =  3380_u32
    MAX_ATTRIB_STACK_DEPTH                                                  =  3381_u32
    MAX_MODELVIEW_STACK_DEPTH                                               =  3382_u32
    MAX_NAME_STACK_DEPTH                                                    =  3383_u32
    MAX_PROJECTION_STACK_DEPTH                                              =  3384_u32
    MAX_TEXTURE_STACK_DEPTH                                                 =  3385_u32
    MAX_VIEWPORT_DIMS                                                       =  3386_u32
    MAX_CLIENT_ATTRIB_STACK_DEPTH                                           =  3387_u32
    SUBPIXEL_BITS                                                           =  3408_u32
    INDEX_BITS                                                              =  3409_u32
    RED_BITS                                                                =  3410_u32
    GREEN_BITS                                                              =  3411_u32
    BLUE_BITS                                                               =  3412_u32
    ALPHA_BITS                                                              =  3413_u32
    DEPTH_BITS                                                              =  3414_u32
    STENCIL_BITS                                                            =  3415_u32
    ACCUM_RED_BITS                                                          =  3416_u32
    ACCUM_GREEN_BITS                                                        =  3417_u32
    ACCUM_BLUE_BITS                                                         =  3418_u32
    ACCUM_ALPHA_BITS                                                        =  3419_u32
    NAME_STACK_DEPTH                                                        =  3440_u32
    AUTO_NORMAL                                                             =  3456_u32
    MAP1_COLOR_4                                                            =  3472_u32
    MAP1_INDEX                                                              =  3473_u32
    MAP1_NORMAL                                                             =  3474_u32
    MAP1_TEXTURE_COORD_1                                                    =  3475_u32
    MAP1_TEXTURE_COORD_2                                                    =  3476_u32
    MAP1_TEXTURE_COORD_3                                                    =  3477_u32
    MAP1_TEXTURE_COORD_4                                                    =  3478_u32
    MAP1_VERTEX_3                                                           =  3479_u32
    MAP1_VERTEX_4                                                           =  3480_u32
    MAP2_COLOR_4                                                            =  3504_u32
    MAP2_INDEX                                                              =  3505_u32
    MAP2_NORMAL                                                             =  3506_u32
    MAP2_TEXTURE_COORD_1                                                    =  3507_u32
    MAP2_TEXTURE_COORD_2                                                    =  3508_u32
    MAP2_TEXTURE_COORD_3                                                    =  3509_u32
    MAP2_TEXTURE_COORD_4                                                    =  3510_u32
    MAP2_VERTEX_3                                                           =  3511_u32
    MAP2_VERTEX_4                                                           =  3512_u32
    MAP1_GRID_DOMAIN                                                        =  3536_u32
    MAP1_GRID_SEGMENTS                                                      =  3537_u32
    MAP2_GRID_DOMAIN                                                        =  3538_u32
    MAP2_GRID_SEGMENTS                                                      =  3539_u32
    TEXTURE_1D                                                              =  3552_u32
    TEXTURE_2D                                                              =  3553_u32
    FEEDBACK_BUFFER_SIZE                                                    =  3569_u32
    FEEDBACK_BUFFER_TYPE                                                    =  3570_u32
    SELECTION_BUFFER_SIZE                                                   =  3572_u32
    POLYGON_OFFSET_UNITS                                                    = 10752_u32
    POLYGON_OFFSET_POINT                                                    = 10753_u32
    POLYGON_OFFSET_LINE                                                     = 10754_u32
    CLIP_PLANE0                                                             = 12288_u32
    CLIP_PLANE1                                                             = 12289_u32
    CLIP_PLANE2                                                             = 12290_u32
    CLIP_PLANE3                                                             = 12291_u32
    CLIP_PLANE4                                                             = 12292_u32
    CLIP_PLANE5                                                             = 12293_u32
    LIGHT0                                                                  = 16384_u32
    LIGHT1                                                                  = 16385_u32
    LIGHT2                                                                  = 16386_u32
    LIGHT3                                                                  = 16387_u32
    LIGHT4                                                                  = 16388_u32
    LIGHT5                                                                  = 16389_u32
    LIGHT6                                                                  = 16390_u32
    LIGHT7                                                                  = 16391_u32
    BLEND_COLOR                                                             = 32773_u32
    BLEND_COLOR_EXT                                                         = 32773_u32
    BLEND_EQUATION                                                          = 32777_u32
    BLEND_EQUATION_EXT                                                      = 32777_u32
    BLEND_EQUATION_OES                                                      = 32777_u32
    BLEND_EQUATION_RGB                                                      = 32777_u32
    PACK_CMYK_HINT_EXT                                                      = 32782_u32
    UNPACK_CMYK_HINT_EXT                                                    = 32783_u32
    CONVOLUTION_1D_EXT                                                      = 32784_u32
    CONVOLUTION_2D_EXT                                                      = 32785_u32
    SEPARABLE_2D_EXT                                                        = 32786_u32
    POST_CONVOLUTION_RED_SCALE_EXT                                          = 32796_u32
    POST_CONVOLUTION_GREEN_SCALE_EXT                                        = 32797_u32
    POST_CONVOLUTION_BLUE_SCALE_EXT                                         = 32798_u32
    POST_CONVOLUTION_ALPHA_SCALE_EXT                                        = 32799_u32
    POST_CONVOLUTION_RED_BIAS_EXT                                           = 32800_u32
    POST_CONVOLUTION_GREEN_BIAS_EXT                                         = 32801_u32
    POST_CONVOLUTION_BLUE_BIAS_EXT                                          = 32802_u32
    POST_CONVOLUTION_ALPHA_BIAS_EXT                                         = 32803_u32
    HISTOGRAM_EXT                                                           = 32804_u32
    MINMAX_EXT                                                              = 32814_u32
    POLYGON_OFFSET_FILL                                                     = 32823_u32
    POLYGON_OFFSET_FACTOR                                                   = 32824_u32
    POLYGON_OFFSET_BIAS_EXT                                                 = 32825_u32
    RESCALE_NORMAL_EXT                                                      = 32826_u32
    TEXTURE_BINDING_1D                                                      = 32872_u32
    TEXTURE_BINDING_2D                                                      = 32873_u32
    TEXTURE_3D_BINDING_EXT                                                  = 32874_u32
    TEXTURE_BINDING_3D                                                      = 32874_u32
    PACK_SKIP_IMAGES                                                        = 32875_u32
    PACK_SKIP_IMAGES_EXT                                                    = 32875_u32
    PACK_IMAGE_HEIGHT                                                       = 32876_u32
    PACK_IMAGE_HEIGHT_EXT                                                   = 32876_u32
    UNPACK_SKIP_IMAGES                                                      = 32877_u32
    UNPACK_SKIP_IMAGES_EXT                                                  = 32877_u32
    UNPACK_IMAGE_HEIGHT                                                     = 32878_u32
    UNPACK_IMAGE_HEIGHT_EXT                                                 = 32878_u32
    TEXTURE_3D_EXT                                                          = 32879_u32
    MAX_3D_TEXTURE_SIZE                                                     = 32883_u32
    MAX_3D_TEXTURE_SIZE_EXT                                                 = 32883_u32
    VERTEX_ARRAY                                                            = 32884_u32
    NORMAL_ARRAY                                                            = 32885_u32
    COLOR_ARRAY                                                             = 32886_u32
    INDEX_ARRAY                                                             = 32887_u32
    TEXTURE_COORD_ARRAY                                                     = 32888_u32
    EDGE_FLAG_ARRAY                                                         = 32889_u32
    VERTEX_ARRAY_SIZE                                                       = 32890_u32
    VERTEX_ARRAY_TYPE                                                       = 32891_u32
    VERTEX_ARRAY_STRIDE                                                     = 32892_u32
    VERTEX_ARRAY_COUNT_EXT                                                  = 32893_u32
    NORMAL_ARRAY_TYPE                                                       = 32894_u32
    NORMAL_ARRAY_STRIDE                                                     = 32895_u32
    NORMAL_ARRAY_COUNT_EXT                                                  = 32896_u32
    COLOR_ARRAY_SIZE                                                        = 32897_u32
    COLOR_ARRAY_TYPE                                                        = 32898_u32
    COLOR_ARRAY_STRIDE                                                      = 32899_u32
    COLOR_ARRAY_COUNT_EXT                                                   = 32900_u32
    INDEX_ARRAY_TYPE                                                        = 32901_u32
    INDEX_ARRAY_STRIDE                                                      = 32902_u32
    INDEX_ARRAY_COUNT_EXT                                                   = 32903_u32
    TEXTURE_COORD_ARRAY_SIZE                                                = 32904_u32
    TEXTURE_COORD_ARRAY_TYPE                                                = 32905_u32
    TEXTURE_COORD_ARRAY_STRIDE                                              = 32906_u32
    TEXTURE_COORD_ARRAY_COUNT_EXT                                           = 32907_u32
    EDGE_FLAG_ARRAY_STRIDE                                                  = 32908_u32
    EDGE_FLAG_ARRAY_COUNT_EXT                                               = 32909_u32
    INTERLACE_SGIX                                                          = 32916_u32
    DETAIL_TEXTURE_2D_BINDING_SGIS                                          = 32918_u32
    MULTISAMPLE_SGIS                                                        = 32925_u32
    SAMPLE_ALPHA_TO_MASK_SGIS                                               = 32926_u32
    SAMPLE_ALPHA_TO_ONE_SGIS                                                = 32927_u32
    SAMPLE_MASK_SGIS                                                        = 32928_u32
    SAMPLE_BUFFERS                                                          = 32936_u32
    SAMPLE_BUFFERS_SGIS                                                     = 32936_u32
    SAMPLES                                                                 = 32937_u32
    SAMPLES_SGIS                                                            = 32937_u32
    SAMPLE_COVERAGE_VALUE                                                   = 32938_u32
    SAMPLE_MASK_VALUE_SGIS                                                  = 32938_u32
    SAMPLE_COVERAGE_INVERT                                                  = 32939_u32
    SAMPLE_MASK_INVERT_SGIS                                                 = 32939_u32
    SAMPLE_PATTERN_SGIS                                                     = 32940_u32
    COLOR_MATRIX_SGI                                                        = 32945_u32
    COLOR_MATRIX_STACK_DEPTH_SGI                                            = 32946_u32
    MAX_COLOR_MATRIX_STACK_DEPTH_SGI                                        = 32947_u32
    POST_COLOR_MATRIX_RED_SCALE_SGI                                         = 32948_u32
    POST_COLOR_MATRIX_GREEN_SCALE_SGI                                       = 32949_u32
    POST_COLOR_MATRIX_BLUE_SCALE_SGI                                        = 32950_u32
    POST_COLOR_MATRIX_ALPHA_SCALE_SGI                                       = 32951_u32
    POST_COLOR_MATRIX_RED_BIAS_SGI                                          = 32952_u32
    POST_COLOR_MATRIX_GREEN_BIAS_SGI                                        = 32953_u32
    POST_COLOR_MATRIX_BLUE_BIAS_SGI                                         = 32954_u32
    POST_COLOR_MATRIX_ALPHA_BIAS_SGI                                        = 32955_u32
    TEXTURE_COLOR_TABLE_SGI                                                 = 32956_u32
    BLEND_DST_RGB                                                           = 32968_u32
    BLEND_SRC_RGB                                                           = 32969_u32
    BLEND_DST_ALPHA                                                         = 32970_u32
    BLEND_SRC_ALPHA                                                         = 32971_u32
    COLOR_TABLE_SGI                                                         = 32976_u32
    POST_CONVOLUTION_COLOR_TABLE_SGI                                        = 32977_u32
    POST_COLOR_MATRIX_COLOR_TABLE_SGI                                       = 32978_u32
    MAX_ELEMENTS_VERTICES                                                   = 33000_u32
    MAX_ELEMENTS_INDICES                                                    = 33001_u32
    POINT_SIZE_MIN                                                          = 33062_u32
    POINT_SIZE_MIN_ARB                                                      = 33062_u32
    POINT_SIZE_MIN_EXT                                                      = 33062_u32
    POINT_SIZE_MIN_SGIS                                                     = 33062_u32
    POINT_SIZE_MAX                                                          = 33063_u32
    POINT_SIZE_MAX_ARB                                                      = 33063_u32
    POINT_SIZE_MAX_EXT                                                      = 33063_u32
    POINT_SIZE_MAX_SGIS                                                     = 33063_u32
    POINT_FADE_THRESHOLD_SIZE                                               = 33064_u32
    POINT_FADE_THRESHOLD_SIZE_ARB                                           = 33064_u32
    POINT_FADE_THRESHOLD_SIZE_EXT                                           = 33064_u32
    POINT_FADE_THRESHOLD_SIZE_SGIS                                          = 33064_u32
    DISTANCE_ATTENUATION_EXT                                                = 33065_u32
    DISTANCE_ATTENUATION_SGIS                                               = 33065_u32
    POINT_DISTANCE_ATTENUATION                                              = 33065_u32
    POINT_DISTANCE_ATTENUATION_ARB                                          = 33065_u32
    FOG_FUNC_POINTS_SGIS                                                    = 33067_u32
    MAX_FOG_FUNC_POINTS_SGIS                                                = 33068_u32
    PACK_SKIP_VOLUMES_SGIS                                                  = 33072_u32
    PACK_IMAGE_DEPTH_SGIS                                                   = 33073_u32
    UNPACK_SKIP_VOLUMES_SGIS                                                = 33074_u32
    UNPACK_IMAGE_DEPTH_SGIS                                                 = 33075_u32
    TEXTURE_4D_SGIS                                                         = 33076_u32
    MAX_4D_TEXTURE_SIZE_SGIS                                                = 33080_u32
    PIXEL_TEX_GEN_SGIX                                                      = 33081_u32
    PIXEL_TILE_BEST_ALIGNMENT_SGIX                                          = 33086_u32
    PIXEL_TILE_CACHE_INCREMENT_SGIX                                         = 33087_u32
    PIXEL_TILE_WIDTH_SGIX                                                   = 33088_u32
    PIXEL_TILE_HEIGHT_SGIX                                                  = 33089_u32
    PIXEL_TILE_GRID_WIDTH_SGIX                                              = 33090_u32
    PIXEL_TILE_GRID_HEIGHT_SGIX                                             = 33091_u32
    PIXEL_TILE_GRID_DEPTH_SGIX                                              = 33092_u32
    PIXEL_TILE_CACHE_SIZE_SGIX                                              = 33093_u32
    SPRITE_SGIX                                                             = 33096_u32
    SPRITE_MODE_SGIX                                                        = 33097_u32
    SPRITE_AXIS_SGIX                                                        = 33098_u32
    SPRITE_TRANSLATION_SGIX                                                 = 33099_u32
    TEXTURE_4D_BINDING_SGIS                                                 = 33103_u32
    MAX_CLIPMAP_DEPTH_SGIX                                                  = 33143_u32
    MAX_CLIPMAP_VIRTUAL_DEPTH_SGIX                                          = 33144_u32
    POST_TEXTURE_FILTER_BIAS_RANGE_SGIX                                     = 33147_u32
    POST_TEXTURE_FILTER_SCALE_RANGE_SGIX                                    = 33148_u32
    REFERENCE_PLANE_SGIX                                                    = 33149_u32
    REFERENCE_PLANE_EQUATION_SGIX                                           = 33150_u32
    IR_INSTRUMENT1_SGIX                                                     = 33151_u32
    INSTRUMENT_MEASUREMENTS_SGIX                                            = 33153_u32
    CALLIGRAPHIC_FRAGMENT_SGIX                                              = 33155_u32
    FRAMEZOOM_SGIX                                                          = 33163_u32
    FRAMEZOOM_FACTOR_SGIX                                                   = 33164_u32
    MAX_FRAMEZOOM_FACTOR_SGIX                                               = 33165_u32
    GENERATE_MIPMAP_HINT_SGIS                                               = 33170_u32
    DEFORMATIONS_MASK_SGIX                                                  = 33174_u32
    FOG_OFFSET_SGIX                                                         = 33176_u32
    FOG_OFFSET_VALUE_SGIX                                                   = 33177_u32
    LIGHT_MODEL_COLOR_CONTROL                                               = 33272_u32
    SHARED_TEXTURE_PALETTE_EXT                                              = 33275_u32
    MAJOR_VERSION                                                           = 33307_u32
    MINOR_VERSION                                                           = 33308_u32
    NUM_EXTENSIONS                                                          = 33309_u32
    CONTEXT_FLAGS                                                           = 33310_u32
    PROGRAM_PIPELINE_BINDING                                                = 33370_u32
    MAX_VIEWPORTS                                                           = 33371_u32
    VIEWPORT_SUBPIXEL_BITS                                                  = 33372_u32
    VIEWPORT_BOUNDS_RANGE                                                   = 33373_u32
    LAYER_PROVOKING_VERTEX                                                  = 33374_u32
    VIEWPORT_INDEX_PROVOKING_VERTEX                                         = 33375_u32
    MAX_COMPUTE_UNIFORM_COMPONENTS                                          = 33379_u32
    MAX_COMPUTE_ATOMIC_COUNTER_BUFFERS                                      = 33380_u32
    MAX_COMPUTE_ATOMIC_COUNTERS                                             = 33381_u32
    MAX_COMBINED_COMPUTE_UNIFORM_COMPONENTS                                 = 33382_u32
    MAX_DEBUG_GROUP_STACK_DEPTH                                             = 33388_u32
    DEBUG_GROUP_STACK_DEPTH                                                 = 33389_u32
    MAX_UNIFORM_LOCATIONS                                                   = 33390_u32
    VERTEX_BINDING_DIVISOR                                                  = 33494_u32
    VERTEX_BINDING_OFFSET                                                   = 33495_u32
    VERTEX_BINDING_STRIDE                                                   = 33496_u32
    MAX_VERTEX_ATTRIB_RELATIVE_OFFSET                                       = 33497_u32
    MAX_VERTEX_ATTRIB_BINDINGS                                              = 33498_u32
    MAX_LABEL_LENGTH                                                        = 33512_u32
    CONVOLUTION_HINT_SGIX                                                   = 33558_u32
    ASYNC_MARKER_SGIX                                                       = 33577_u32
    PIXEL_TEX_GEN_MODE_SGIX                                                 = 33579_u32
    ASYNC_HISTOGRAM_SGIX                                                    = 33580_u32
    MAX_ASYNC_HISTOGRAM_SGIX                                                = 33581_u32
    PIXEL_TEXTURE_SGIS                                                      = 33619_u32
    ASYNC_TEX_IMAGE_SGIX                                                    = 33628_u32
    ASYNC_DRAW_PIXELS_SGIX                                                  = 33629_u32
    ASYNC_READ_PIXELS_SGIX                                                  = 33630_u32
    MAX_ASYNC_TEX_IMAGE_SGIX                                                = 33631_u32
    MAX_ASYNC_DRAW_PIXELS_SGIX                                              = 33632_u32
    MAX_ASYNC_READ_PIXELS_SGIX                                              = 33633_u32
    VERTEX_PRECLIP_SGIX                                                     = 33774_u32
    VERTEX_PRECLIP_HINT_SGIX                                                = 33775_u32
    FRAGMENT_LIGHTING_SGIX                                                  = 33792_u32
    FRAGMENT_COLOR_MATERIAL_SGIX                                            = 33793_u32
    FRAGMENT_COLOR_MATERIAL_FACE_SGIX                                       = 33794_u32
    FRAGMENT_COLOR_MATERIAL_PARAMETER_SGIX                                  = 33795_u32
    MAX_FRAGMENT_LIGHTS_SGIX                                                = 33796_u32
    MAX_ACTIVE_LIGHTS_SGIX                                                  = 33797_u32
    LIGHT_ENV_MODE_SGIX                                                     = 33799_u32
    FRAGMENT_LIGHT_MODEL_LOCAL_VIEWER_SGIX                                  = 33800_u32
    FRAGMENT_LIGHT_MODEL_TWO_SIDE_SGIX                                      = 33801_u32
    FRAGMENT_LIGHT_MODEL_AMBIENT_SGIX                                       = 33802_u32
    FRAGMENT_LIGHT_MODEL_NORMAL_INTERPOLATION_SGIX                          = 33803_u32
    FRAGMENT_LIGHT0_SGIX                                                    = 33804_u32
    PACK_RESAMPLE_SGIX                                                      = 33838_u32
    UNPACK_RESAMPLE_SGIX                                                    = 33839_u32
    ALIASED_POINT_SIZE_RANGE                                                = 33901_u32
    ALIASED_LINE_WIDTH_RANGE                                                = 33902_u32
    ACTIVE_TEXTURE                                                          = 34016_u32
    MAX_RENDERBUFFER_SIZE                                                   = 34024_u32
    TEXTURE_COMPRESSION_HINT                                                = 34031_u32
    TEXTURE_BINDING_RECTANGLE                                               = 34038_u32
    TEXTURE_BINDING_RECTANGLE_ARB                                           = 34038_u32
    TEXTURE_BINDING_RECTANGLE_NV                                            = 34038_u32
    MAX_RECTANGLE_TEXTURE_SIZE                                              = 34040_u32
    MAX_TEXTURE_LOD_BIAS                                                    = 34045_u32
    TEXTURE_BINDING_CUBE_MAP                                                = 34068_u32
    TEXTURE_BINDING_CUBE_MAP_ARB                                            = 34068_u32
    TEXTURE_BINDING_CUBE_MAP_EXT                                            = 34068_u32
    TEXTURE_BINDING_CUBE_MAP_OES                                            = 34068_u32
    MAX_CUBE_MAP_TEXTURE_SIZE                                               = 34076_u32
    MAX_CUBE_MAP_TEXTURE_SIZE_ARB                                           = 34076_u32
    MAX_CUBE_MAP_TEXTURE_SIZE_EXT                                           = 34076_u32
    MAX_CUBE_MAP_TEXTURE_SIZE_OES                                           = 34076_u32
    PACK_SUBSAMPLE_RATE_SGIX                                                = 34208_u32
    UNPACK_SUBSAMPLE_RATE_SGIX                                              = 34209_u32
    VERTEX_ARRAY_BINDING                                                    = 34229_u32
    PROGRAM_POINT_SIZE                                                      = 34370_u32
    NUM_COMPRESSED_TEXTURE_FORMATS                                          = 34466_u32
    COMPRESSED_TEXTURE_FORMATS                                              = 34467_u32
    NUM_PROGRAM_BINARY_FORMATS                                              = 34814_u32
    PROGRAM_BINARY_FORMATS                                                  = 34815_u32
    STENCIL_BACK_FUNC                                                       = 34816_u32
    STENCIL_BACK_FAIL                                                       = 34817_u32
    STENCIL_BACK_PASS_DEPTH_FAIL                                            = 34818_u32
    STENCIL_BACK_PASS_DEPTH_PASS                                            = 34819_u32
    MAX_DRAW_BUFFERS                                                        = 34852_u32
    BLEND_EQUATION_ALPHA                                                    = 34877_u32
    MAX_VERTEX_ATTRIBS                                                      = 34921_u32
    MAX_TEXTURE_IMAGE_UNITS                                                 = 34930_u32
    ARRAY_BUFFER_BINDING                                                    = 34964_u32
    ELEMENT_ARRAY_BUFFER_BINDING                                            = 34965_u32
    PIXEL_PACK_BUFFER_BINDING                                               = 35053_u32
    PIXEL_UNPACK_BUFFER_BINDING                                             = 35055_u32
    MAX_DUAL_SOURCE_DRAW_BUFFERS                                            = 35068_u32
    MAX_ARRAY_TEXTURE_LAYERS                                                = 35071_u32
    MIN_PROGRAM_TEXEL_OFFSET                                                = 35076_u32
    MAX_PROGRAM_TEXEL_OFFSET                                                = 35077_u32
    SAMPLER_BINDING                                                         = 35097_u32
    FRAGMENT_SHADER_ATI                                                     = 35104_u32
    UNIFORM_BUFFER_BINDING                                                  = 35368_u32
    UNIFORM_BUFFER_START                                                    = 35369_u32
    UNIFORM_BUFFER_SIZE                                                     = 35370_u32
    MAX_VERTEX_UNIFORM_BLOCKS                                               = 35371_u32
    MAX_GEOMETRY_UNIFORM_BLOCKS                                             = 35372_u32
    MAX_FRAGMENT_UNIFORM_BLOCKS                                             = 35373_u32
    MAX_COMBINED_UNIFORM_BLOCKS                                             = 35374_u32
    MAX_UNIFORM_BUFFER_BINDINGS                                             = 35375_u32
    MAX_UNIFORM_BLOCK_SIZE                                                  = 35376_u32
    MAX_COMBINED_VERTEX_UNIFORM_COMPONENTS                                  = 35377_u32
    MAX_COMBINED_GEOMETRY_UNIFORM_COMPONENTS                                = 35378_u32
    MAX_COMBINED_FRAGMENT_UNIFORM_COMPONENTS                                = 35379_u32
    UNIFORM_BUFFER_OFFSET_ALIGNMENT                                         = 35380_u32
    MAX_FRAGMENT_UNIFORM_COMPONENTS                                         = 35657_u32
    MAX_VERTEX_UNIFORM_COMPONENTS                                           = 35658_u32
    MAX_VARYING_FLOATS                                                      = 35659_u32
    MAX_VARYING_COMPONENTS                                                  = 35659_u32
    MAX_VERTEX_TEXTURE_IMAGE_UNITS                                          = 35660_u32
    MAX_COMBINED_TEXTURE_IMAGE_UNITS                                        = 35661_u32
    FRAGMENT_SHADER_DERIVATIVE_HINT                                         = 35723_u32
    CURRENT_PROGRAM                                                         = 35725_u32
    IMPLEMENTATION_COLOR_READ_TYPE                                          = 35738_u32
    IMPLEMENTATION_COLOR_READ_FORMAT                                        = 35739_u32
    TEXTURE_BINDING_1D_ARRAY                                                = 35868_u32
    TEXTURE_BINDING_2D_ARRAY                                                = 35869_u32
    MAX_GEOMETRY_TEXTURE_IMAGE_UNITS                                        = 35881_u32
    MAX_TEXTURE_BUFFER_SIZE                                                 = 35883_u32
    TEXTURE_BINDING_BUFFER                                                  = 35884_u32
    TRANSFORM_FEEDBACK_BUFFER_START                                         = 35972_u32
    TRANSFORM_FEEDBACK_BUFFER_SIZE                                          = 35973_u32
    TRANSFORM_FEEDBACK_BUFFER_BINDING                                       = 35983_u32
    MOTION_ESTIMATION_SEARCH_BLOCK_X_QCOM                                   = 35984_u32
    MOTION_ESTIMATION_SEARCH_BLOCK_Y_QCOM                                   = 35985_u32
    STENCIL_BACK_REF                                                        = 36003_u32
    STENCIL_BACK_VALUE_MASK                                                 = 36004_u32
    STENCIL_BACK_WRITEMASK                                                  = 36005_u32
    DRAW_FRAMEBUFFER_BINDING                                                = 36006_u32
    RENDERBUFFER_BINDING                                                    = 36007_u32
    READ_FRAMEBUFFER_BINDING                                                = 36010_u32
    MAX_COLOR_ATTACHMENTS                                                   = 36063_u32
    MAX_COLOR_ATTACHMENTS_EXT                                               = 36063_u32
    MAX_COLOR_ATTACHMENTS_NV                                                = 36063_u32
    TEXTURE_GEN_STR_OES                                                     = 36192_u32
    MAX_ELEMENT_INDEX                                                       = 36203_u32
    MAX_GEOMETRY_UNIFORM_COMPONENTS                                         = 36319_u32
    SHADER_BINARY_FORMATS                                                   = 36344_u32
    NUM_SHADER_BINARY_FORMATS                                               = 36345_u32
    SHADER_COMPILER                                                         = 36346_u32
    MAX_VERTEX_UNIFORM_VECTORS                                              = 36347_u32
    MAX_VARYING_VECTORS                                                     = 36348_u32
    MAX_FRAGMENT_UNIFORM_VECTORS                                            = 36349_u32
    TIMESTAMP                                                               = 36392_u32
    TIMESTAMP_EXT                                                           = 36392_u32
    PROVOKING_VERTEX                                                        = 36431_u32
    MAX_SAMPLE_MASK_WORDS                                                   = 36441_u32
    MAX_TESS_CONTROL_UNIFORM_BLOCKS                                         = 36489_u32
    MAX_TESS_EVALUATION_UNIFORM_BLOCKS                                      = 36490_u32
    FETCH_PER_SAMPLE_ARM                                                    = 36709_u32
    FRAGMENT_SHADER_FRAMEBUFFER_FETCH_MRT_ARM                               = 36710_u32
    FRAGMENT_SHADING_RATE_NON_TRIVIAL_COMBINERS_SUPPORTED_EXT               = 36719_u32
    PRIMITIVE_RESTART_INDEX                                                 = 36766_u32
    MIN_MAP_BUFFER_ALIGNMENT                                                = 37052_u32
    SHADER_STORAGE_BUFFER_BINDING                                           = 37075_u32
    SHADER_STORAGE_BUFFER_START                                             = 37076_u32
    SHADER_STORAGE_BUFFER_SIZE                                              = 37077_u32
    MAX_VERTEX_SHADER_STORAGE_BLOCKS                                        = 37078_u32
    MAX_GEOMETRY_SHADER_STORAGE_BLOCKS                                      = 37079_u32
    MAX_TESS_CONTROL_SHADER_STORAGE_BLOCKS                                  = 37080_u32
    MAX_TESS_EVALUATION_SHADER_STORAGE_BLOCKS                               = 37081_u32
    MAX_FRAGMENT_SHADER_STORAGE_BLOCKS                                      = 37082_u32
    MAX_COMPUTE_SHADER_STORAGE_BLOCKS                                       = 37083_u32
    MAX_COMBINED_SHADER_STORAGE_BLOCKS                                      = 37084_u32
    MAX_SHADER_STORAGE_BUFFER_BINDINGS                                      = 37085_u32
    SHADER_STORAGE_BUFFER_OFFSET_ALIGNMENT                                  = 37087_u32
    MAX_COMPUTE_WORK_GROUP_INVOCATIONS                                      = 37099_u32
    DISPATCH_INDIRECT_BUFFER_BINDING                                        = 37103_u32
    TEXTURE_BINDING_2D_MULTISAMPLE                                          = 37124_u32
    TEXTURE_BINDING_2D_MULTISAMPLE_ARRAY                                    = 37125_u32
    MAX_COLOR_TEXTURE_SAMPLES                                               = 37134_u32
    MAX_DEPTH_TEXTURE_SAMPLES                                               = 37135_u32
    MAX_INTEGER_SAMPLES                                                     = 37136_u32
    MAX_SERVER_WAIT_TIMEOUT                                                 = 37137_u32
    MAX_VERTEX_OUTPUT_COMPONENTS                                            = 37154_u32
    MAX_GEOMETRY_INPUT_COMPONENTS                                           = 37155_u32
    MAX_GEOMETRY_OUTPUT_COMPONENTS                                          = 37156_u32
    MAX_FRAGMENT_INPUT_COMPONENTS                                           = 37157_u32
    CONTEXT_PROFILE_MASK                                                    = 37158_u32
    TEXTURE_BUFFER_OFFSET_ALIGNMENT                                         = 37279_u32
    MAX_COMPUTE_UNIFORM_BLOCKS                                              = 37307_u32
    MAX_COMPUTE_TEXTURE_IMAGE_UNITS                                         = 37308_u32
    MAX_COMPUTE_WORK_GROUP_COUNT                                            = 37310_u32
    MAX_COMPUTE_WORK_GROUP_SIZE                                             = 37311_u32
    MAX_VERTEX_ATOMIC_COUNTERS                                              = 37586_u32
    MAX_TESS_CONTROL_ATOMIC_COUNTERS                                        = 37587_u32
    MAX_TESS_EVALUATION_ATOMIC_COUNTERS                                     = 37588_u32
    MAX_GEOMETRY_ATOMIC_COUNTERS                                            = 37589_u32
    MAX_FRAGMENT_ATOMIC_COUNTERS                                            = 37590_u32
    MAX_COMBINED_ATOMIC_COUNTERS                                            = 37591_u32
    MAX_FRAMEBUFFER_WIDTH                                                   = 37653_u32
    MAX_FRAMEBUFFER_HEIGHT                                                  = 37654_u32
    MAX_FRAMEBUFFER_LAYERS                                                  = 37655_u32
    MAX_FRAMEBUFFER_SAMPLES                                                 = 37656_u32
    CLIP_ORIGIN                                                             = 37724_u32
    CLIP_ORIGIN_EXT                                                         = 37724_u32
    CLIP_DEPTH_MODE                                                         = 37725_u32
    CLIP_DEPTH_MODE_EXT                                                     = 37725_u32
    NUM_DEVICE_UUIDS_EXT                                                    = 38294_u32
    DEVICE_UUID_EXT                                                         = 38295_u32
    DRIVER_UUID_EXT                                                         = 38296_u32
    DEVICE_LUID_EXT                                                         = 38297_u32
    DEVICE_NODE_MASK_EXT                                                    = 38298_u32
    SHADING_RATE_IMAGE_PER_PRIMITIVE_NV                                     = 38321_u32
    SHADING_RATE_IMAGE_PALETTE_COUNT_NV                                     = 38322_u32
    MAX_TIMELINE_SEMAPHORE_VALUE_DIFFERENCE_NV                              = 38326_u32
    FRAMEBUFFER_FETCH_NONCOHERENT_QCOM                                      = 38562_u32
    SHADING_RATE_QCOM                                                       = 38564_u32
    SHADING_RATE_EXT                                                        = 38608_u32
    MIN_FRAGMENT_SHADING_RATE_ATTACHMENT_TEXEL_WIDTH_EXT                    = 38615_u32
    MAX_FRAGMENT_SHADING_RATE_ATTACHMENT_TEXEL_WIDTH_EXT                    = 38616_u32
    MIN_FRAGMENT_SHADING_RATE_ATTACHMENT_TEXEL_HEIGHT_EXT                   = 38617_u32
    MAX_FRAGMENT_SHADING_RATE_ATTACHMENT_TEXEL_HEIGHT_EXT                   = 38618_u32
    MAX_FRAGMENT_SHADING_RATE_ATTACHMENT_TEXEL_ASPECT_RATIO_EXT             = 38619_u32
    MAX_FRAGMENT_SHADING_RATE_ATTACHMENT_LAYERS_EXT                         = 38620_u32
    FRAGMENT_SHADING_RATE_WITH_SHADER_DEPTH_STENCIL_WRITES_SUPPORTED_EXT    = 38621_u32
    FRAGMENT_SHADING_RATE_WITH_SAMPLE_MASK_SUPPORTED_EXT                    = 38622_u32
    FRAGMENT_SHADING_RATE_ATTACHMENT_WITH_DEFAULT_FRAMEBUFFER_SUPPORTED_EXT = 38623_u32
    SHADER_CORE_COUNT_ARM                                                   = 38640_u32
    SHADER_CORE_ACTIVE_COUNT_ARM                                            = 38641_u32
    SHADER_CORE_PRESENT_MASK_ARM                                            = 38642_u32
    SHADER_CORE_MAX_WARP_COUNT_ARM                                          = 38643_u32
    SHADER_CORE_PIXEL_RATE_ARM                                              = 38644_u32
    SHADER_CORE_TEXEL_RATE_ARM                                              = 38645_u32
    SHADER_CORE_FMA_RATE_ARM                                                = 38646_u32
    MAX_TASK_WORK_GROUP_TOTAL_COUNT_EXT                                     = 38720_u32
    MAX_MESH_WORK_GROUP_TOTAL_COUNT_EXT                                     = 38721_u32
    MAX_TASK_PAYLOAD_SIZE_EXT                                               = 38722_u32
    MAX_TASK_SHARED_MEMORY_SIZE_EXT                                         = 38723_u32
    MAX_MESH_SHARED_MEMORY_SIZE_EXT                                         = 38724_u32
    MAX_TASK_PAYLOAD_AND_SHARED_MEMORY_SIZE_EXT                             = 38725_u32
    MAX_MESH_PAYLOAD_AND_SHARED_MEMORY_SIZE_EXT                             = 38726_u32
    MAX_MESH_OUTPUT_MEMORY_SIZE_EXT                                         = 38727_u32
    MAX_MESH_PAYLOAD_AND_OUTPUT_MEMORY_SIZE_EXT                             = 38728_u32
    MAX_MESH_OUTPUT_COMPONENTS_EXT                                          = 38729_u32
    MAX_MESH_OUTPUT_LAYERS_EXT                                              = 38730_u32
    MAX_PREFERRED_TASK_WORK_GROUP_INVOCATIONS_EXT                           = 38731_u32
    MAX_PREFERRED_MESH_WORK_GROUP_INVOCATIONS_EXT                           = 38732_u32
    MESH_PREFERS_LOCAL_INVOCATION_VERTEX_OUTPUT_EXT                         = 38733_u32
    MESH_PREFERS_LOCAL_INVOCATION_PRIMITIVE_OUTPUT_EXT                      = 38734_u32
    MESH_PREFERS_COMPACT_VERTEX_OUTPUT_EXT                                  = 38735_u32
    MESH_PREFERS_COMPACT_PRIMITIVE_OUTPUT_EXT                               = 38736_u32
    MAX_TASK_WORK_GROUP_COUNT_EXT                                           = 38737_u32
    MAX_MESH_WORK_GROUP_COUNT_EXT                                           = 38738_u32
    MAX_MESH_OUTPUT_PRIMITIVES_EXT                                          = 38742_u32
    MAX_MESH_WORK_GROUP_INVOCATIONS_EXT                                     = 38743_u32
    MAX_MESH_WORK_GROUP_SIZE_EXT                                            = 38744_u32
    MAX_TASK_WORK_GROUP_INVOCATIONS_EXT                                     = 38745_u32
    MAX_TASK_WORK_GROUP_SIZE_EXT                                            = 38746_u32
    FRAGMENT_SHADING_RATE_PRIMITIVE_RATE_WITH_MULTI_VIEWPORT_SUPPORTED_EXT  = 38784_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexShaderTextureUnitParameter : UInt32
    CURRENT_TEXTURE_COORDS = 2819_u32
    TEXTURE_MATRIX         = 2984_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum EnableCap : UInt32
    POINT_SMOOTH                            =  2832_u32
    LINE_SMOOTH                             =  2848_u32
    LINE_STIPPLE                            =  2852_u32
    POLYGON_SMOOTH                          =  2881_u32
    POLYGON_STIPPLE                         =  2882_u32
    CULL_FACE                               =  2884_u32
    LIGHTING                                =  2896_u32
    COLOR_MATERIAL                          =  2903_u32
    FOG                                     =  2912_u32
    DEPTH_TEST                              =  2929_u32
    STENCIL_TEST                            =  2960_u32
    NORMALIZE                               =  2977_u32
    ALPHA_TEST                              =  3008_u32
    DITHER                                  =  3024_u32
    BLEND                                   =  3042_u32
    INDEX_LOGIC_OP                          =  3057_u32
    COLOR_LOGIC_OP                          =  3058_u32
    SCISSOR_TEST                            =  3089_u32
    TEXTURE_GEN_S                           =  3168_u32
    TEXTURE_GEN_T                           =  3169_u32
    TEXTURE_GEN_R                           =  3170_u32
    TEXTURE_GEN_Q                           =  3171_u32
    AUTO_NORMAL                             =  3456_u32
    MAP1_COLOR_4                            =  3472_u32
    MAP1_INDEX                              =  3473_u32
    MAP1_NORMAL                             =  3474_u32
    MAP1_TEXTURE_COORD_1                    =  3475_u32
    MAP1_TEXTURE_COORD_2                    =  3476_u32
    MAP1_TEXTURE_COORD_3                    =  3477_u32
    MAP1_TEXTURE_COORD_4                    =  3478_u32
    MAP1_VERTEX_3                           =  3479_u32
    MAP1_VERTEX_4                           =  3480_u32
    MAP2_COLOR_4                            =  3504_u32
    MAP2_INDEX                              =  3505_u32
    MAP2_NORMAL                             =  3506_u32
    MAP2_TEXTURE_COORD_1                    =  3507_u32
    MAP2_TEXTURE_COORD_2                    =  3508_u32
    MAP2_TEXTURE_COORD_3                    =  3509_u32
    MAP2_TEXTURE_COORD_4                    =  3510_u32
    MAP2_VERTEX_3                           =  3511_u32
    MAP2_VERTEX_4                           =  3512_u32
    TEXTURE_1D                              =  3552_u32
    TEXTURE_2D                              =  3553_u32
    POLYGON_OFFSET_POINT                    = 10753_u32
    POLYGON_OFFSET_LINE                     = 10754_u32
    CLIP_PLANE0                             = 12288_u32
    CLIP_DISTANCE0                          = 12288_u32
    CLIP_PLANE1                             = 12289_u32
    CLIP_DISTANCE1                          = 12289_u32
    CLIP_PLANE2                             = 12290_u32
    CLIP_DISTANCE2                          = 12290_u32
    CLIP_PLANE3                             = 12291_u32
    CLIP_DISTANCE3                          = 12291_u32
    CLIP_PLANE4                             = 12292_u32
    CLIP_DISTANCE4                          = 12292_u32
    CLIP_PLANE5                             = 12293_u32
    CLIP_DISTANCE5                          = 12293_u32
    CLIP_DISTANCE6                          = 12294_u32
    CLIP_DISTANCE7                          = 12295_u32
    LIGHT0                                  = 16384_u32
    LIGHT1                                  = 16385_u32
    LIGHT2                                  = 16386_u32
    LIGHT3                                  = 16387_u32
    LIGHT4                                  = 16388_u32
    LIGHT5                                  = 16389_u32
    LIGHT6                                  = 16390_u32
    LIGHT7                                  = 16391_u32
    CONVOLUTION_1D_EXT                      = 32784_u32
    CONVOLUTION_2D_EXT                      = 32785_u32
    SEPARABLE_2D_EXT                        = 32786_u32
    HISTOGRAM_EXT                           = 32804_u32
    MINMAX_EXT                              = 32814_u32
    POLYGON_OFFSET_FILL                     = 32823_u32
    RESCALE_NORMAL_EXT                      = 32826_u32
    TEXTURE_3D_EXT                          = 32879_u32
    VERTEX_ARRAY                            = 32884_u32
    NORMAL_ARRAY                            = 32885_u32
    COLOR_ARRAY                             = 32886_u32
    INDEX_ARRAY                             = 32887_u32
    TEXTURE_COORD_ARRAY                     = 32888_u32
    EDGE_FLAG_ARRAY                         = 32889_u32
    INTERLACE_SGIX                          = 32916_u32
    MULTISAMPLE                             = 32925_u32
    MULTISAMPLE_SGIS                        = 32925_u32
    SAMPLE_ALPHA_TO_COVERAGE                = 32926_u32
    SAMPLE_ALPHA_TO_MASK_SGIS               = 32926_u32
    SAMPLE_ALPHA_TO_ONE                     = 32927_u32
    SAMPLE_ALPHA_TO_ONE_SGIS                = 32927_u32
    SAMPLE_COVERAGE                         = 32928_u32
    SAMPLE_MASK_SGIS                        = 32928_u32
    TEXTURE_COLOR_TABLE_SGI                 = 32956_u32
    COLOR_TABLE                             = 32976_u32
    COLOR_TABLE_SGI                         = 32976_u32
    POST_CONVOLUTION_COLOR_TABLE            = 32977_u32
    POST_CONVOLUTION_COLOR_TABLE_SGI        = 32977_u32
    POST_COLOR_MATRIX_COLOR_TABLE           = 32978_u32
    POST_COLOR_MATRIX_COLOR_TABLE_SGI       = 32978_u32
    TEXTURE_4D_SGIS                         = 33076_u32
    PIXEL_TEX_GEN_SGIX                      = 33081_u32
    SPRITE_SGIX                             = 33096_u32
    REFERENCE_PLANE_SGIX                    = 33149_u32
    IR_INSTRUMENT1_SGIX                     = 33151_u32
    CALLIGRAPHIC_FRAGMENT_SGIX              = 33155_u32
    FRAMEZOOM_SGIX                          = 33163_u32
    FOG_OFFSET_SGIX                         = 33176_u32
    SHARED_TEXTURE_PALETTE_EXT              = 33275_u32
    DEBUG_OUTPUT_SYNCHRONOUS                = 33346_u32
    ASYNC_HISTOGRAM_SGIX                    = 33580_u32
    PIXEL_TEXTURE_SGIS                      = 33619_u32
    ASYNC_TEX_IMAGE_SGIX                    = 33628_u32
    ASYNC_DRAW_PIXELS_SGIX                  = 33629_u32
    ASYNC_READ_PIXELS_SGIX                  = 33630_u32
    FRAGMENT_LIGHTING_SGIX                  = 33792_u32
    FRAGMENT_COLOR_MATERIAL_SGIX            = 33793_u32
    FRAGMENT_LIGHT0_SGIX                    = 33804_u32
    FRAGMENT_LIGHT1_SGIX                    = 33805_u32
    FRAGMENT_LIGHT2_SGIX                    = 33806_u32
    FRAGMENT_LIGHT3_SGIX                    = 33807_u32
    FRAGMENT_LIGHT4_SGIX                    = 33808_u32
    FRAGMENT_LIGHT5_SGIX                    = 33809_u32
    FRAGMENT_LIGHT6_SGIX                    = 33810_u32
    FRAGMENT_LIGHT7_SGIX                    = 33811_u32
    TEXTURE_RECTANGLE                       = 34037_u32
    TEXTURE_RECTANGLE_ARB                   = 34037_u32
    TEXTURE_RECTANGLE_NV                    = 34037_u32
    TEXTURE_CUBE_MAP                        = 34067_u32
    TEXTURE_CUBE_MAP_ARB                    = 34067_u32
    TEXTURE_CUBE_MAP_EXT                    = 34067_u32
    TEXTURE_CUBE_MAP_OES                    = 34067_u32
    PROGRAM_POINT_SIZE                      = 34370_u32
    DEPTH_CLAMP                             = 34383_u32
    TEXTURE_CUBE_MAP_SEAMLESS               = 34895_u32
    SAMPLE_SHADING                          = 35894_u32
    RASTERIZER_DISCARD                      = 35977_u32
    TEXTURE_GEN_STR_OES                     = 36192_u32
    PRIMITIVE_RESTART_FIXED_INDEX           = 36201_u32
    FRAMEBUFFER_SRGB                        = 36281_u32
    SAMPLE_MASK                             = 36433_u32
    FETCH_PER_SAMPLE_ARM                    = 36709_u32
    PRIMITIVE_RESTART                       = 36765_u32
    DEBUG_OUTPUT                            = 37600_u32
    SHADING_RATE_IMAGE_PER_PRIMITIVE_NV     = 38321_u32
    FRAMEBUFFER_FETCH_NONCOHERENT_QCOM      = 38562_u32
    SHADING_RATE_PRESERVE_ASPECT_RATIO_QCOM = 38565_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum LightModelParameter : UInt32
    LIGHT_MODEL_LOCAL_VIEWER      =  2897_u32
    LIGHT_MODEL_TWO_SIDE          =  2898_u32
    LIGHT_MODEL_AMBIENT           =  2899_u32
    LIGHT_MODEL_COLOR_CONTROL     = 33272_u32
    LIGHT_MODEL_COLOR_CONTROL_EXT = 33272_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FogPName : UInt32
    FOG_INDEX     =  2913_u32
    FOG_DENSITY   =  2914_u32
    FOG_START     =  2915_u32
    FOG_END       =  2916_u32
    FOG_MODE      =  2917_u32
    FOG_COORD_SRC = 33872_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FogParameter : UInt32
    FOG_INDEX             =  2913_u32
    FOG_DENSITY           =  2914_u32
    FOG_START             =  2915_u32
    FOG_END               =  2916_u32
    FOG_MODE              =  2917_u32
    FOG_COLOR             =  2918_u32
    FOG_OFFSET_VALUE_SGIX = 33177_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GetFramebufferParameter : UInt32
    DOUBLEBUFFER                               =  3122_u32
    STEREO                                     =  3123_u32
    SAMPLE_BUFFERS                             = 32936_u32
    SAMPLES                                    = 32937_u32
    IMPLEMENTATION_COLOR_READ_TYPE             = 35738_u32
    IMPLEMENTATION_COLOR_READ_FORMAT           = 35739_u32
    FRAMEBUFFER_DEFAULT_WIDTH                  = 37648_u32
    FRAMEBUFFER_DEFAULT_HEIGHT                 = 37649_u32
    FRAMEBUFFER_DEFAULT_LAYERS                 = 37650_u32
    FRAMEBUFFER_DEFAULT_SAMPLES                = 37651_u32
    FRAMEBUFFER_DEFAULT_FIXED_SAMPLE_LOCATIONS = 37652_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum HintTarget : UInt32
    PERSPECTIVE_CORRECTION_HINT         =   3152_u32
    POINT_SMOOTH_HINT                   =   3153_u32
    LINE_SMOOTH_HINT                    =   3154_u32
    POLYGON_SMOOTH_HINT                 =   3155_u32
    FOG_HINT                            =   3156_u32
    PACK_CMYK_HINT_EXT                  =  32782_u32
    UNPACK_CMYK_HINT_EXT                =  32783_u32
    PHONG_HINT_WIN                      =  33003_u32
    CLIP_VOLUME_CLIPPING_HINT_EXT       =  33008_u32
    TEXTURE_MULTI_BUFFER_HINT_SGIX      =  33070_u32
    GENERATE_MIPMAP_HINT                =  33170_u32
    GENERATE_MIPMAP_HINT_SGIS           =  33170_u32
    PROGRAM_BINARY_RETRIEVABLE_HINT     =  33367_u32
    CONVOLUTION_HINT_SGIX               =  33558_u32
    SCALEBIAS_HINT_SGIX                 =  33570_u32
    LINE_QUALITY_HINT_SGIX              =  33627_u32
    VERTEX_PRECLIP_SGIX                 =  33774_u32
    VERTEX_PRECLIP_HINT_SGIX            =  33775_u32
    TEXTURE_COMPRESSION_HINT            =  34031_u32
    TEXTURE_COMPRESSION_HINT_ARB        =  34031_u32
    VERTEX_ARRAY_STORAGE_HINT_APPLE     =  34079_u32
    MULTISAMPLE_FILTER_HINT_NV          =  34100_u32
    TRANSFORM_HINT_APPLE                =  34225_u32
    TEXTURE_STORAGE_HINT_APPLE          =  34236_u32
    FRAGMENT_SHADER_DERIVATIVE_HINT     =  35723_u32
    FRAGMENT_SHADER_DERIVATIVE_HINT_ARB =  35723_u32
    FRAGMENT_SHADER_DERIVATIVE_HINT_OES =  35723_u32
    BINNING_CONTROL_HINT_QCOM           =  36784_u32
    PREFER_DOUBLEBUFFER_HINT_PGI        = 107000_u32
    CONSERVE_MEMORY_HINT_PGI            = 107005_u32
    RECLAIM_MEMORY_HINT_PGI             = 107006_u32
    NATIVE_GRAPHICS_BEGIN_HINT_PGI      = 107011_u32
    NATIVE_GRAPHICS_END_HINT_PGI        = 107012_u32
    ALWAYS_FAST_HINT_PGI                = 107020_u32
    ALWAYS_SOFT_HINT_PGI                = 107021_u32
    ALLOW_DRAW_OBJ_HINT_PGI             = 107022_u32
    ALLOW_DRAW_WIN_HINT_PGI             = 107023_u32
    ALLOW_DRAW_FRG_HINT_PGI             = 107024_u32
    ALLOW_DRAW_MEM_HINT_PGI             = 107025_u32
    STRICT_DEPTHFUNC_HINT_PGI           = 107030_u32
    STRICT_LIGHTING_HINT_PGI            = 107031_u32
    STRICT_SCISSOR_HINT_PGI             = 107032_u32
    FULL_STIPPLE_HINT_PGI               = 107033_u32
    CLIP_NEAR_HINT_PGI                  = 107040_u32
    CLIP_FAR_HINT_PGI                   = 107041_u32
    WIDE_LINE_HINT_PGI                  = 107042_u32
    BACK_NORMALS_HINT_PGI               = 107043_u32
    VERTEX_DATA_HINT_PGI                = 107050_u32
    VERTEX_CONSISTENT_HINT_PGI          = 107051_u32
    MATERIAL_SIDE_HINT_PGI              = 107052_u32
    MAX_VERTEX_HINT_PGI                 = 107053_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelMap : UInt32
    PIXEL_MAP_I_TO_I = 3184_u32
    PIXEL_MAP_S_TO_S = 3185_u32
    PIXEL_MAP_I_TO_R = 3186_u32
    PIXEL_MAP_I_TO_G = 3187_u32
    PIXEL_MAP_I_TO_B = 3188_u32
    PIXEL_MAP_I_TO_A = 3189_u32
    PIXEL_MAP_R_TO_R = 3190_u32
    PIXEL_MAP_G_TO_G = 3191_u32
    PIXEL_MAP_B_TO_B = 3192_u32
    PIXEL_MAP_A_TO_A = 3193_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelStoreParameter : UInt32
    UNPACK_SWAP_BYTES           =  3312_u32
    UNPACK_LSB_FIRST            =  3313_u32
    UNPACK_ROW_LENGTH           =  3314_u32
    UNPACK_ROW_LENGTH_EXT       =  3314_u32
    UNPACK_SKIP_ROWS            =  3315_u32
    UNPACK_SKIP_ROWS_EXT        =  3315_u32
    UNPACK_SKIP_PIXELS          =  3316_u32
    UNPACK_SKIP_PIXELS_EXT      =  3316_u32
    UNPACK_ALIGNMENT            =  3317_u32
    PACK_SWAP_BYTES             =  3328_u32
    PACK_LSB_FIRST              =  3329_u32
    PACK_ROW_LENGTH             =  3330_u32
    PACK_ROW_LENGTH_NV          =  3330_u32
    PACK_SKIP_ROWS              =  3331_u32
    PACK_SKIP_ROWS_NV           =  3331_u32
    PACK_SKIP_PIXELS            =  3332_u32
    PACK_SKIP_PIXELS_NV         =  3332_u32
    PACK_ALIGNMENT              =  3333_u32
    PACK_SKIP_IMAGES            = 32875_u32
    PACK_SKIP_IMAGES_EXT        = 32875_u32
    PACK_IMAGE_HEIGHT           = 32876_u32
    PACK_IMAGE_HEIGHT_EXT       = 32876_u32
    UNPACK_SKIP_IMAGES          = 32877_u32
    UNPACK_SKIP_IMAGES_EXT      = 32877_u32
    UNPACK_IMAGE_HEIGHT         = 32878_u32
    UNPACK_IMAGE_HEIGHT_EXT     = 32878_u32
    PACK_SKIP_VOLUMES_SGIS      = 33072_u32
    PACK_IMAGE_DEPTH_SGIS       = 33073_u32
    UNPACK_SKIP_VOLUMES_SGIS    = 33074_u32
    UNPACK_IMAGE_DEPTH_SGIS     = 33075_u32
    PIXEL_TILE_WIDTH_SGIX       = 33088_u32
    PIXEL_TILE_HEIGHT_SGIX      = 33089_u32
    PIXEL_TILE_GRID_WIDTH_SGIX  = 33090_u32
    PIXEL_TILE_GRID_HEIGHT_SGIX = 33091_u32
    PIXEL_TILE_GRID_DEPTH_SGIX  = 33092_u32
    PIXEL_TILE_CACHE_SIZE_SGIX  = 33093_u32
    PACK_RESAMPLE_SGIX          = 33838_u32
    UNPACK_RESAMPLE_SGIX        = 33839_u32
    PACK_SUBSAMPLE_RATE_SGIX    = 34208_u32
    UNPACK_SUBSAMPLE_RATE_SGIX  = 34209_u32
    PACK_RESAMPLE_OML           = 35204_u32
    UNPACK_RESAMPLE_OML         = 35205_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelTransferParameter : UInt32
    MAP_COLOR                         =  3344_u32
    MAP_STENCIL                       =  3345_u32
    INDEX_SHIFT                       =  3346_u32
    INDEX_OFFSET                      =  3347_u32
    RED_SCALE                         =  3348_u32
    RED_BIAS                          =  3349_u32
    GREEN_SCALE                       =  3352_u32
    GREEN_BIAS                        =  3353_u32
    BLUE_SCALE                        =  3354_u32
    BLUE_BIAS                         =  3355_u32
    ALPHA_SCALE                       =  3356_u32
    ALPHA_BIAS                        =  3357_u32
    DEPTH_SCALE                       =  3358_u32
    DEPTH_BIAS                        =  3359_u32
    POST_CONVOLUTION_RED_SCALE        = 32796_u32
    POST_CONVOLUTION_RED_SCALE_EXT    = 32796_u32
    POST_CONVOLUTION_GREEN_SCALE      = 32797_u32
    POST_CONVOLUTION_GREEN_SCALE_EXT  = 32797_u32
    POST_CONVOLUTION_BLUE_SCALE       = 32798_u32
    POST_CONVOLUTION_BLUE_SCALE_EXT   = 32798_u32
    POST_CONVOLUTION_ALPHA_SCALE      = 32799_u32
    POST_CONVOLUTION_ALPHA_SCALE_EXT  = 32799_u32
    POST_CONVOLUTION_RED_BIAS         = 32800_u32
    POST_CONVOLUTION_RED_BIAS_EXT     = 32800_u32
    POST_CONVOLUTION_GREEN_BIAS       = 32801_u32
    POST_CONVOLUTION_GREEN_BIAS_EXT   = 32801_u32
    POST_CONVOLUTION_BLUE_BIAS        = 32802_u32
    POST_CONVOLUTION_BLUE_BIAS_EXT    = 32802_u32
    POST_CONVOLUTION_ALPHA_BIAS       = 32803_u32
    POST_CONVOLUTION_ALPHA_BIAS_EXT   = 32803_u32
    POST_COLOR_MATRIX_RED_SCALE       = 32948_u32
    POST_COLOR_MATRIX_RED_SCALE_SGI   = 32948_u32
    POST_COLOR_MATRIX_GREEN_SCALE     = 32949_u32
    POST_COLOR_MATRIX_GREEN_SCALE_SGI = 32949_u32
    POST_COLOR_MATRIX_BLUE_SCALE      = 32950_u32
    POST_COLOR_MATRIX_BLUE_SCALE_SGI  = 32950_u32
    POST_COLOR_MATRIX_ALPHA_SCALE     = 32951_u32
    POST_COLOR_MATRIX_ALPHA_SCALE_SGI = 32951_u32
    POST_COLOR_MATRIX_RED_BIAS        = 32952_u32
    POST_COLOR_MATRIX_RED_BIAS_SGI    = 32952_u32
    POST_COLOR_MATRIX_GREEN_BIAS      = 32953_u32
    POST_COLOR_MATRIX_GREEN_BIAS_SGI  = 32953_u32
    POST_COLOR_MATRIX_BLUE_BIAS       = 32954_u32
    POST_COLOR_MATRIX_BLUE_BIAS_SGI   = 32954_u32
    POST_COLOR_MATRIX_ALPHA_BIAS      = 32955_u32
    POST_COLOR_MATRIX_ALPHA_BIAS_SGI  = 32955_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum IndexMaterialParameterEXT : UInt32
    INDEX_OFFSET = 3347_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureEnvParameter : UInt32
    ALPHA_SCALE        =  3356_u32
    TEXTURE_ENV_MODE   =  8704_u32
    TEXTURE_ENV_COLOR  =  8705_u32
    TEXTURE_LOD_BIAS   = 34049_u32
    COMBINE            = 34160_u32
    COMBINE_ARB        = 34160_u32
    COMBINE_EXT        = 34160_u32
    COMBINE_RGB        = 34161_u32
    COMBINE_RGB_ARB    = 34161_u32
    COMBINE_RGB_EXT    = 34161_u32
    COMBINE_ALPHA      = 34162_u32
    COMBINE_ALPHA_ARB  = 34162_u32
    COMBINE_ALPHA_EXT  = 34162_u32
    RGB_SCALE          = 34163_u32
    RGB_SCALE_ARB      = 34163_u32
    RGB_SCALE_EXT      = 34163_u32
    ADD_SIGNED         = 34164_u32
    ADD_SIGNED_ARB     = 34164_u32
    ADD_SIGNED_EXT     = 34164_u32
    INTERPOLATE        = 34165_u32
    INTERPOLATE_ARB    = 34165_u32
    INTERPOLATE_EXT    = 34165_u32
    CONSTANT           = 34166_u32
    CONSTANT_ARB       = 34166_u32
    CONSTANT_EXT       = 34166_u32
    CONSTANT_NV        = 34166_u32
    PRIMARY_COLOR      = 34167_u32
    PRIMARY_COLOR_ARB  = 34167_u32
    PRIMARY_COLOR_EXT  = 34167_u32
    PREVIOUS           = 34168_u32
    PREVIOUS_ARB       = 34168_u32
    PREVIOUS_EXT       = 34168_u32
    SOURCE0_RGB        = 34176_u32
    SOURCE0_RGB_ARB    = 34176_u32
    SOURCE0_RGB_EXT    = 34176_u32
    SRC0_RGB           = 34176_u32
    SOURCE1_RGB        = 34177_u32
    SOURCE1_RGB_ARB    = 34177_u32
    SOURCE1_RGB_EXT    = 34177_u32
    SRC1_RGB           = 34177_u32
    SOURCE2_RGB        = 34178_u32
    SOURCE2_RGB_ARB    = 34178_u32
    SOURCE2_RGB_EXT    = 34178_u32
    SRC2_RGB           = 34178_u32
    SOURCE3_RGB_NV     = 34179_u32
    SOURCE0_ALPHA      = 34184_u32
    SOURCE0_ALPHA_ARB  = 34184_u32
    SOURCE0_ALPHA_EXT  = 34184_u32
    SRC0_ALPHA         = 34184_u32
    SOURCE1_ALPHA      = 34185_u32
    SOURCE1_ALPHA_ARB  = 34185_u32
    SOURCE1_ALPHA_EXT  = 34185_u32
    SRC1_ALPHA         = 34185_u32
    SRC1_ALPHA_EXT     = 34185_u32
    SOURCE2_ALPHA      = 34186_u32
    SOURCE2_ALPHA_ARB  = 34186_u32
    SOURCE2_ALPHA_EXT  = 34186_u32
    SRC2_ALPHA         = 34186_u32
    SOURCE3_ALPHA_NV   = 34187_u32
    OPERAND0_RGB       = 34192_u32
    OPERAND0_RGB_ARB   = 34192_u32
    OPERAND0_RGB_EXT   = 34192_u32
    OPERAND1_RGB       = 34193_u32
    OPERAND1_RGB_ARB   = 34193_u32
    OPERAND1_RGB_EXT   = 34193_u32
    OPERAND2_RGB       = 34194_u32
    OPERAND2_RGB_ARB   = 34194_u32
    OPERAND2_RGB_EXT   = 34194_u32
    OPERAND3_RGB_NV    = 34195_u32
    OPERAND0_ALPHA     = 34200_u32
    OPERAND0_ALPHA_ARB = 34200_u32
    OPERAND0_ALPHA_EXT = 34200_u32
    OPERAND1_ALPHA     = 34201_u32
    OPERAND1_ALPHA_ARB = 34201_u32
    OPERAND1_ALPHA_EXT = 34201_u32
    OPERAND2_ALPHA     = 34202_u32
    OPERAND2_ALPHA_ARB = 34202_u32
    OPERAND2_ALPHA_EXT = 34202_u32
    OPERAND3_ALPHA_NV  = 34203_u32
    COORD_REPLACE      = 34914_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MapTarget : UInt32
    MAP1_COLOR_4              =  3472_u32
    MAP1_INDEX                =  3473_u32
    MAP1_NORMAL               =  3474_u32
    MAP1_TEXTURE_COORD_1      =  3475_u32
    MAP1_TEXTURE_COORD_2      =  3476_u32
    MAP1_TEXTURE_COORD_3      =  3477_u32
    MAP1_TEXTURE_COORD_4      =  3478_u32
    MAP1_VERTEX_3             =  3479_u32
    MAP1_VERTEX_4             =  3480_u32
    MAP2_COLOR_4              =  3504_u32
    MAP2_INDEX                =  3505_u32
    MAP2_NORMAL               =  3506_u32
    MAP2_TEXTURE_COORD_1      =  3507_u32
    MAP2_TEXTURE_COORD_2      =  3508_u32
    MAP2_TEXTURE_COORD_3      =  3509_u32
    MAP2_TEXTURE_COORD_4      =  3510_u32
    MAP2_VERTEX_3             =  3511_u32
    MAP2_VERTEX_4             =  3512_u32
    GEOMETRY_DEFORMATION_SGIX = 33172_u32
    TEXTURE_DEFORMATION_SGIX  = 33173_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CopyImageSubDataTarget : UInt32
    TEXTURE_1D                   =  3552_u32
    TEXTURE_2D                   =  3553_u32
    TEXTURE_3D                   = 32879_u32
    TEXTURE_RECTANGLE            = 34037_u32
    TEXTURE_CUBE_MAP             = 34067_u32
    TEXTURE_1D_ARRAY             = 35864_u32
    TEXTURE_2D_ARRAY             = 35866_u32
    RENDERBUFFER                 = 36161_u32
    TEXTURE_CUBE_MAP_ARRAY       = 36873_u32
    TEXTURE_2D_MULTISAMPLE       = 37120_u32
    TEXTURE_2D_MULTISAMPLE_ARRAY = 37122_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureTarget : UInt32
    TEXTURE_1D                         =  3552_u32
    TEXTURE_2D                         =  3553_u32
    PROXY_TEXTURE_1D                   = 32867_u32
    PROXY_TEXTURE_1D_EXT               = 32867_u32
    PROXY_TEXTURE_2D                   = 32868_u32
    PROXY_TEXTURE_2D_EXT               = 32868_u32
    TEXTURE_3D                         = 32879_u32
    TEXTURE_3D_EXT                     = 32879_u32
    TEXTURE_3D_OES                     = 32879_u32
    PROXY_TEXTURE_3D                   = 32880_u32
    PROXY_TEXTURE_3D_EXT               = 32880_u32
    DETAIL_TEXTURE_2D_SGIS             = 32917_u32
    TEXTURE_4D_SGIS                    = 33076_u32
    PROXY_TEXTURE_4D_SGIS              = 33077_u32
    TEXTURE_RECTANGLE                  = 34037_u32
    TEXTURE_RECTANGLE_ARB              = 34037_u32
    TEXTURE_RECTANGLE_NV               = 34037_u32
    PROXY_TEXTURE_RECTANGLE            = 34039_u32
    PROXY_TEXTURE_RECTANGLE_ARB        = 34039_u32
    PROXY_TEXTURE_RECTANGLE_NV         = 34039_u32
    TEXTURE_CUBE_MAP                   = 34067_u32
    TEXTURE_CUBE_MAP_ARB               = 34067_u32
    TEXTURE_CUBE_MAP_EXT               = 34067_u32
    TEXTURE_CUBE_MAP_OES               = 34067_u32
    TEXTURE_CUBE_MAP_POSITIVE_X        = 34069_u32
    TEXTURE_CUBE_MAP_POSITIVE_X_ARB    = 34069_u32
    TEXTURE_CUBE_MAP_POSITIVE_X_EXT    = 34069_u32
    TEXTURE_CUBE_MAP_POSITIVE_X_OES    = 34069_u32
    TEXTURE_CUBE_MAP_NEGATIVE_X        = 34070_u32
    TEXTURE_CUBE_MAP_NEGATIVE_X_ARB    = 34070_u32
    TEXTURE_CUBE_MAP_NEGATIVE_X_EXT    = 34070_u32
    TEXTURE_CUBE_MAP_NEGATIVE_X_OES    = 34070_u32
    TEXTURE_CUBE_MAP_POSITIVE_Y        = 34071_u32
    TEXTURE_CUBE_MAP_POSITIVE_Y_ARB    = 34071_u32
    TEXTURE_CUBE_MAP_POSITIVE_Y_EXT    = 34071_u32
    TEXTURE_CUBE_MAP_POSITIVE_Y_OES    = 34071_u32
    TEXTURE_CUBE_MAP_NEGATIVE_Y        = 34072_u32
    TEXTURE_CUBE_MAP_NEGATIVE_Y_ARB    = 34072_u32
    TEXTURE_CUBE_MAP_NEGATIVE_Y_EXT    = 34072_u32
    TEXTURE_CUBE_MAP_NEGATIVE_Y_OES    = 34072_u32
    TEXTURE_CUBE_MAP_POSITIVE_Z        = 34073_u32
    TEXTURE_CUBE_MAP_POSITIVE_Z_ARB    = 34073_u32
    TEXTURE_CUBE_MAP_POSITIVE_Z_EXT    = 34073_u32
    TEXTURE_CUBE_MAP_POSITIVE_Z_OES    = 34073_u32
    TEXTURE_CUBE_MAP_NEGATIVE_Z        = 34074_u32
    TEXTURE_CUBE_MAP_NEGATIVE_Z_ARB    = 34074_u32
    TEXTURE_CUBE_MAP_NEGATIVE_Z_EXT    = 34074_u32
    TEXTURE_CUBE_MAP_NEGATIVE_Z_OES    = 34074_u32
    PROXY_TEXTURE_CUBE_MAP             = 34075_u32
    PROXY_TEXTURE_CUBE_MAP_ARB         = 34075_u32
    PROXY_TEXTURE_CUBE_MAP_EXT         = 34075_u32
    TEXTURE_1D_ARRAY                   = 35864_u32
    PROXY_TEXTURE_1D_ARRAY             = 35865_u32
    PROXY_TEXTURE_1D_ARRAY_EXT         = 35865_u32
    TEXTURE_2D_ARRAY                   = 35866_u32
    PROXY_TEXTURE_2D_ARRAY             = 35867_u32
    PROXY_TEXTURE_2D_ARRAY_EXT         = 35867_u32
    TEXTURE_BUFFER                     = 35882_u32
    RENDERBUFFER                       = 36161_u32
    TEXTURE_CUBE_MAP_ARRAY             = 36873_u32
    TEXTURE_CUBE_MAP_ARRAY_ARB         = 36873_u32
    TEXTURE_CUBE_MAP_ARRAY_EXT         = 36873_u32
    TEXTURE_CUBE_MAP_ARRAY_OES         = 36873_u32
    PROXY_TEXTURE_CUBE_MAP_ARRAY       = 36875_u32
    PROXY_TEXTURE_CUBE_MAP_ARRAY_ARB   = 36875_u32
    TEXTURE_2D_MULTISAMPLE             = 37120_u32
    PROXY_TEXTURE_2D_MULTISAMPLE       = 37121_u32
    TEXTURE_2D_MULTISAMPLE_ARRAY       = 37122_u32
    PROXY_TEXTURE_2D_MULTISAMPLE_ARRAY = 37123_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GetPointervPName : UInt32
    FEEDBACK_BUFFER_POINTER         =  3568_u32
    SELECTION_BUFFER_POINTER        =  3571_u32
    VERTEX_ARRAY_POINTER            = 32910_u32
    VERTEX_ARRAY_POINTER_EXT        = 32910_u32
    NORMAL_ARRAY_POINTER            = 32911_u32
    NORMAL_ARRAY_POINTER_EXT        = 32911_u32
    COLOR_ARRAY_POINTER             = 32912_u32
    COLOR_ARRAY_POINTER_EXT         = 32912_u32
    INDEX_ARRAY_POINTER             = 32913_u32
    INDEX_ARRAY_POINTER_EXT         = 32913_u32
    TEXTURE_COORD_ARRAY_POINTER     = 32914_u32
    TEXTURE_COORD_ARRAY_POINTER_EXT = 32914_u32
    EDGE_FLAG_ARRAY_POINTER         = 32915_u32
    EDGE_FLAG_ARRAY_POINTER_EXT     = 32915_u32
    INSTRUMENT_BUFFER_POINTER_SGIX  = 33152_u32
    DEBUG_CALLBACK_FUNCTION         = 33348_u32
    DEBUG_CALLBACK_USER_PARAM       = 33349_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureParameterName : UInt32
    TEXTURE_WIDTH                        =  4096_u32
    TEXTURE_HEIGHT                       =  4097_u32
    TEXTURE_INTERNAL_FORMAT              =  4099_u32
    TEXTURE_COMPONENTS                   =  4099_u32
    TEXTURE_BORDER_COLOR                 =  4100_u32
    TEXTURE_BORDER_COLOR_NV              =  4100_u32
    TEXTURE_BORDER                       =  4101_u32
    TEXTURE_MAG_FILTER                   = 10240_u32
    TEXTURE_MIN_FILTER                   = 10241_u32
    TEXTURE_WRAP_S                       = 10242_u32
    TEXTURE_WRAP_T                       = 10243_u32
    TEXTURE_RED_SIZE                     = 32860_u32
    TEXTURE_GREEN_SIZE                   = 32861_u32
    TEXTURE_BLUE_SIZE                    = 32862_u32
    TEXTURE_ALPHA_SIZE                   = 32863_u32
    TEXTURE_LUMINANCE_SIZE               = 32864_u32
    TEXTURE_INTENSITY_SIZE               = 32865_u32
    TEXTURE_PRIORITY                     = 32870_u32
    TEXTURE_PRIORITY_EXT                 = 32870_u32
    TEXTURE_RESIDENT                     = 32871_u32
    TEXTURE_DEPTH_EXT                    = 32881_u32
    TEXTURE_WRAP_R                       = 32882_u32
    TEXTURE_WRAP_R_EXT                   = 32882_u32
    TEXTURE_WRAP_R_OES                   = 32882_u32
    DETAIL_TEXTURE_LEVEL_SGIS            = 32922_u32
    DETAIL_TEXTURE_MODE_SGIS             = 32923_u32
    DETAIL_TEXTURE_FUNC_POINTS_SGIS      = 32924_u32
    SHARPEN_TEXTURE_FUNC_POINTS_SGIS     = 32944_u32
    SHADOW_AMBIENT_SGIX                  = 32959_u32
    DUAL_TEXTURE_SELECT_SGIS             = 33060_u32
    QUAD_TEXTURE_SELECT_SGIS             = 33061_u32
    TEXTURE_4DSIZE_SGIS                  = 33078_u32
    TEXTURE_WRAP_Q_SGIS                  = 33079_u32
    TEXTURE_MIN_LOD                      = 33082_u32
    TEXTURE_MIN_LOD_SGIS                 = 33082_u32
    TEXTURE_MAX_LOD                      = 33083_u32
    TEXTURE_MAX_LOD_SGIS                 = 33083_u32
    TEXTURE_BASE_LEVEL                   = 33084_u32
    TEXTURE_BASE_LEVEL_SGIS              = 33084_u32
    TEXTURE_MAX_LEVEL                    = 33085_u32
    TEXTURE_MAX_LEVEL_SGIS               = 33085_u32
    TEXTURE_FILTER4_SIZE_SGIS            = 33095_u32
    TEXTURE_CLIPMAP_CENTER_SGIX          = 33137_u32
    TEXTURE_CLIPMAP_FRAME_SGIX           = 33138_u32
    TEXTURE_CLIPMAP_OFFSET_SGIX          = 33139_u32
    TEXTURE_CLIPMAP_VIRTUAL_DEPTH_SGIX   = 33140_u32
    TEXTURE_CLIPMAP_LOD_OFFSET_SGIX      = 33141_u32
    TEXTURE_CLIPMAP_DEPTH_SGIX           = 33142_u32
    POST_TEXTURE_FILTER_BIAS_SGIX        = 33145_u32
    POST_TEXTURE_FILTER_SCALE_SGIX       = 33146_u32
    TEXTURE_LOD_BIAS_S_SGIX              = 33166_u32
    TEXTURE_LOD_BIAS_T_SGIX              = 33167_u32
    TEXTURE_LOD_BIAS_R_SGIX              = 33168_u32
    GENERATE_MIPMAP                      = 33169_u32
    GENERATE_MIPMAP_SGIS                 = 33169_u32
    TEXTURE_COMPARE_SGIX                 = 33178_u32
    TEXTURE_COMPARE_OPERATOR_SGIX        = 33179_u32
    TEXTURE_LEQUAL_R_SGIX                = 33180_u32
    TEXTURE_GEQUAL_R_SGIX                = 33181_u32
    TEXTURE_MAX_CLAMP_S_SGIX             = 33641_u32
    TEXTURE_MAX_CLAMP_T_SGIX             = 33642_u32
    TEXTURE_MAX_CLAMP_R_SGIX             = 33643_u32
    TEXTURE_MEMORY_LAYOUT_INTEL          = 33791_u32
    TEXTURE_MAX_ANISOTROPY               = 34046_u32
    TEXTURE_LOD_BIAS                     = 34049_u32
    TEXTURE_COMPARE_MODE                 = 34892_u32
    TEXTURE_COMPARE_FUNC                 = 34893_u32
    TEXTURE_SWIZZLE_R                    = 36418_u32
    TEXTURE_SWIZZLE_G                    = 36419_u32
    TEXTURE_SWIZZLE_B                    = 36420_u32
    TEXTURE_SWIZZLE_A                    = 36421_u32
    TEXTURE_SWIZZLE_RGBA                 = 36422_u32
    TEXTURE_UNNORMALIZED_COORDINATES_ARM = 36714_u32
    DEPTH_STENCIL_TEXTURE_MODE           = 37098_u32
    TEXTURE_TILING_EXT                   = 38272_u32
    TEXTURE_FOVEATED_CUTOFF_DENSITY_QCOM = 38560_u32
    TEXTURE_Y_DEGAMMA_QCOM               = 38672_u32
    TEXTURE_CBCR_DEGAMMA_QCOM            = 38673_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GetTextureParameter : UInt32
    TEXTURE_WIDTH                        =  4096_u32
    TEXTURE_HEIGHT                       =  4097_u32
    TEXTURE_INTERNAL_FORMAT              =  4099_u32
    TEXTURE_COMPONENTS                   =  4099_u32
    TEXTURE_BORDER_COLOR                 =  4100_u32
    TEXTURE_BORDER_COLOR_NV              =  4100_u32
    TEXTURE_BORDER                       =  4101_u32
    TEXTURE_MAG_FILTER                   = 10240_u32
    TEXTURE_MIN_FILTER                   = 10241_u32
    TEXTURE_WRAP_S                       = 10242_u32
    TEXTURE_WRAP_T                       = 10243_u32
    TEXTURE_RED_SIZE                     = 32860_u32
    TEXTURE_GREEN_SIZE                   = 32861_u32
    TEXTURE_BLUE_SIZE                    = 32862_u32
    TEXTURE_ALPHA_SIZE                   = 32863_u32
    TEXTURE_LUMINANCE_SIZE               = 32864_u32
    TEXTURE_INTENSITY_SIZE               = 32865_u32
    TEXTURE_PRIORITY                     = 32870_u32
    TEXTURE_RESIDENT                     = 32871_u32
    TEXTURE_DEPTH_EXT                    = 32881_u32
    TEXTURE_WRAP_R_EXT                   = 32882_u32
    DETAIL_TEXTURE_LEVEL_SGIS            = 32922_u32
    DETAIL_TEXTURE_MODE_SGIS             = 32923_u32
    DETAIL_TEXTURE_FUNC_POINTS_SGIS      = 32924_u32
    SHARPEN_TEXTURE_FUNC_POINTS_SGIS     = 32944_u32
    SHADOW_AMBIENT_SGIX                  = 32959_u32
    DUAL_TEXTURE_SELECT_SGIS             = 33060_u32
    QUAD_TEXTURE_SELECT_SGIS             = 33061_u32
    TEXTURE_4DSIZE_SGIS                  = 33078_u32
    TEXTURE_WRAP_Q_SGIS                  = 33079_u32
    TEXTURE_MIN_LOD_SGIS                 = 33082_u32
    TEXTURE_MAX_LOD_SGIS                 = 33083_u32
    TEXTURE_BASE_LEVEL_SGIS              = 33084_u32
    TEXTURE_MAX_LEVEL_SGIS               = 33085_u32
    TEXTURE_FILTER4_SIZE_SGIS            = 33095_u32
    TEXTURE_CLIPMAP_CENTER_SGIX          = 33137_u32
    TEXTURE_CLIPMAP_FRAME_SGIX           = 33138_u32
    TEXTURE_CLIPMAP_OFFSET_SGIX          = 33139_u32
    TEXTURE_CLIPMAP_VIRTUAL_DEPTH_SGIX   = 33140_u32
    TEXTURE_CLIPMAP_LOD_OFFSET_SGIX      = 33141_u32
    TEXTURE_CLIPMAP_DEPTH_SGIX           = 33142_u32
    POST_TEXTURE_FILTER_BIAS_SGIX        = 33145_u32
    POST_TEXTURE_FILTER_SCALE_SGIX       = 33146_u32
    TEXTURE_LOD_BIAS_S_SGIX              = 33166_u32
    TEXTURE_LOD_BIAS_T_SGIX              = 33167_u32
    TEXTURE_LOD_BIAS_R_SGIX              = 33168_u32
    GENERATE_MIPMAP_SGIS                 = 33169_u32
    TEXTURE_COMPARE_SGIX                 = 33178_u32
    TEXTURE_COMPARE_OPERATOR_SGIX        = 33179_u32
    TEXTURE_LEQUAL_R_SGIX                = 33180_u32
    TEXTURE_GEQUAL_R_SGIX                = 33181_u32
    TEXTURE_MAX_CLAMP_S_SGIX             = 33641_u32
    TEXTURE_MAX_CLAMP_T_SGIX             = 33642_u32
    TEXTURE_MAX_CLAMP_R_SGIX             = 33643_u32
    NORMAL_MAP                           = 34065_u32
    NORMAL_MAP_ARB                       = 34065_u32
    NORMAL_MAP_EXT                       = 34065_u32
    NORMAL_MAP_NV                        = 34065_u32
    NORMAL_MAP_OES                       = 34065_u32
    REFLECTION_MAP                       = 34066_u32
    REFLECTION_MAP_ARB                   = 34066_u32
    REFLECTION_MAP_EXT                   = 34066_u32
    REFLECTION_MAP_NV                    = 34066_u32
    REFLECTION_MAP_OES                   = 34066_u32
    TEXTURE_UNNORMALIZED_COORDINATES_ARM = 36714_u32
    SURFACE_COMPRESSION_EXT              = 38592_u32
    TEXTURE_Y_DEGAMMA_QCOM               = 38672_u32
    TEXTURE_CBCR_DEGAMMA_QCOM            = 38673_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SamplerParameterF : UInt32
    TEXTURE_BORDER_COLOR                 =  4100_u32
    TEXTURE_MIN_LOD                      = 33082_u32
    TEXTURE_MAX_LOD                      = 33083_u32
    TEXTURE_MAX_ANISOTROPY               = 34046_u32
    TEXTURE_LOD_BIAS                     = 34049_u32
    TEXTURE_UNNORMALIZED_COORDINATES_ARM = 36714_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum DebugSeverity : UInt32
    DONT_CARE                   =  4352_u32
    DEBUG_SEVERITY_NOTIFICATION = 33387_u32
    DEBUG_SEVERITY_HIGH         = 37190_u32
    DEBUG_SEVERITY_MEDIUM       = 37191_u32
    DEBUG_SEVERITY_LOW          = 37192_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum HintMode : UInt32
    DONT_CARE = 4352_u32
    FASTEST   = 4353_u32
    NICEST    = 4354_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum DebugSource : UInt32
    DONT_CARE                    =  4352_u32
    DEBUG_SOURCE_API             = 33350_u32
    DEBUG_SOURCE_WINDOW_SYSTEM   = 33351_u32
    DEBUG_SOURCE_SHADER_COMPILER = 33352_u32
    DEBUG_SOURCE_THIRD_PARTY     = 33353_u32
    DEBUG_SOURCE_APPLICATION     = 33354_u32
    DEBUG_SOURCE_OTHER           = 33355_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum DebugType : UInt32
    DONT_CARE                      =  4352_u32
    DEBUG_TYPE_ERROR               = 33356_u32
    DEBUG_TYPE_DEPRECATED_BEHAVIOR = 33357_u32
    DEBUG_TYPE_UNDEFINED_BEHAVIOR  = 33358_u32
    DEBUG_TYPE_PORTABILITY         = 33359_u32
    DEBUG_TYPE_PERFORMANCE         = 33360_u32
    DEBUG_TYPE_OTHER               = 33361_u32
    DEBUG_TYPE_MARKER              = 33384_u32
    DEBUG_TYPE_PUSH_GROUP          = 33385_u32
    DEBUG_TYPE_POP_GROUP           = 33386_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum LightParameter : UInt32
    AMBIENT               = 4608_u32
    DIFFUSE               = 4609_u32
    SPECULAR              = 4610_u32
    POSITION              = 4611_u32
    SPOT_DIRECTION        = 4612_u32
    SPOT_EXPONENT         = 4613_u32
    SPOT_CUTOFF           = 4614_u32
    CONSTANT_ATTENUATION  = 4615_u32
    LINEAR_ATTENUATION    = 4616_u32
    QUADRATIC_ATTENUATION = 4617_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MaterialParameter : UInt32
    AMBIENT             = 4608_u32
    DIFFUSE             = 4609_u32
    SPECULAR            = 4610_u32
    EMISSION            = 5632_u32
    SHININESS           = 5633_u32
    AMBIENT_AND_DIFFUSE = 5634_u32
    COLOR_INDEXES       = 5635_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentLightParameterSGIX : UInt32
    AMBIENT               = 4608_u32
    DIFFUSE               = 4609_u32
    SPECULAR              = 4610_u32
    POSITION              = 4611_u32
    SPOT_DIRECTION        = 4612_u32
    SPOT_EXPONENT         = 4613_u32
    SPOT_CUTOFF           = 4614_u32
    CONSTANT_ATTENUATION  = 4615_u32
    LINEAR_ATTENUATION    = 4616_u32
    QUADRATIC_ATTENUATION = 4617_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ColorMaterialParameter : UInt32
    AMBIENT             = 4608_u32
    DIFFUSE             = 4609_u32
    SPECULAR            = 4610_u32
    EMISSION            = 5632_u32
    AMBIENT_AND_DIFFUSE = 5634_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ListMode : UInt32
    COMPILE             = 4864_u32
    COMPILE_AND_EXECUTE = 4865_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexAttribIType : UInt32
    BYTE           = 5120_u32
    UNSIGNED_BYTE  = 5121_u32
    SHORT          = 5122_u32
    UNSIGNED_SHORT = 5123_u32
    INT            = 5124_u32
    UNSIGNED_INT   = 5125_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum WeightPointerTypeARB : UInt32
    BYTE           = 5120_u32
    UNSIGNED_BYTE  = 5121_u32
    SHORT          = 5122_u32
    UNSIGNED_SHORT = 5123_u32
    INT            = 5124_u32
    UNSIGNED_INT   = 5125_u32
    FLOAT          = 5126_u32
    DOUBLE         = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TangentPointerTypeEXT : UInt32
    BYTE       = 5120_u32
    SHORT      = 5122_u32
    INT        = 5124_u32
    FLOAT      = 5126_u32
    DOUBLE     = 5130_u32
    DOUBLE_EXT = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BinormalPointerTypeEXT : UInt32
    BYTE       = 5120_u32
    SHORT      = 5122_u32
    INT        = 5124_u32
    FLOAT      = 5126_u32
    DOUBLE     = 5130_u32
    DOUBLE_EXT = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ColorPointerType : UInt32
    BYTE           = 5120_u32
    UNSIGNED_BYTE  = 5121_u32
    SHORT          = 5122_u32
    UNSIGNED_SHORT = 5123_u32
    INT            = 5124_u32
    UNSIGNED_INT   = 5125_u32
    FLOAT          = 5126_u32
    DOUBLE         = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ListNameType : UInt32
    BYTE           = 5120_u32
    UNSIGNED_BYTE  = 5121_u32
    SHORT          = 5122_u32
    UNSIGNED_SHORT = 5123_u32
    INT            = 5124_u32
    UNSIGNED_INT   = 5125_u32
    FLOAT          = 5126_u32
    TYPE_2_BYTES   = 5127_u32
    TYPE_3_BYTES   = 5128_u32
    TYPE_4_BYTES   = 5129_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum NormalPointerType : UInt32
    BYTE   = 5120_u32
    SHORT  = 5122_u32
    INT    = 5124_u32
    FLOAT  = 5126_u32
    DOUBLE = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelType : UInt32
    BYTE                               =  5120_u32
    UNSIGNED_BYTE                      =  5121_u32
    SHORT                              =  5122_u32
    UNSIGNED_SHORT                     =  5123_u32
    INT                                =  5124_u32
    UNSIGNED_INT                       =  5125_u32
    FLOAT                              =  5126_u32
    HALF_FLOAT                         =  5131_u32
    HALF_FLOAT_ARB                     =  5131_u32
    HALF_FLOAT_NV                      =  5131_u32
    HALF_APPLE                         =  5131_u32
    BITMAP                             =  6656_u32
    UNSIGNED_BYTE_3_3_2                = 32818_u32
    UNSIGNED_BYTE_3_3_2_EXT            = 32818_u32
    UNSIGNED_SHORT_4_4_4_4             = 32819_u32
    UNSIGNED_SHORT_4_4_4_4_EXT         = 32819_u32
    UNSIGNED_SHORT_5_5_5_1             = 32820_u32
    UNSIGNED_SHORT_5_5_5_1_EXT         = 32820_u32
    UNSIGNED_INT_8_8_8_8               = 32821_u32
    UNSIGNED_INT_8_8_8_8_EXT           = 32821_u32
    UNSIGNED_INT_10_10_10_2            = 32822_u32
    UNSIGNED_INT_10_10_10_2_EXT        = 32822_u32
    UNSIGNED_BYTE_2_3_3_REV            = 33634_u32
    UNSIGNED_BYTE_2_3_3_REV_EXT        = 33634_u32
    UNSIGNED_SHORT_5_6_5               = 33635_u32
    UNSIGNED_SHORT_5_6_5_EXT           = 33635_u32
    UNSIGNED_SHORT_5_6_5_REV           = 33636_u32
    UNSIGNED_SHORT_5_6_5_REV_EXT       = 33636_u32
    UNSIGNED_SHORT_4_4_4_4_REV         = 33637_u32
    UNSIGNED_SHORT_4_4_4_4_REV_EXT     = 33637_u32
    UNSIGNED_SHORT_4_4_4_4_REV_IMG     = 33637_u32
    UNSIGNED_SHORT_1_5_5_5_REV         = 33638_u32
    UNSIGNED_SHORT_1_5_5_5_REV_EXT     = 33638_u32
    UNSIGNED_INT_8_8_8_8_REV           = 33639_u32
    UNSIGNED_INT_8_8_8_8_REV_EXT       = 33639_u32
    UNSIGNED_INT_2_10_10_10_REV        = 33640_u32
    UNSIGNED_INT_2_10_10_10_REV_EXT    = 33640_u32
    UNSIGNED_INT_24_8                  = 34042_u32
    UNSIGNED_INT_24_8_EXT              = 34042_u32
    UNSIGNED_INT_24_8_NV               = 34042_u32
    UNSIGNED_INT_24_8_OES              = 34042_u32
    UNSIGNED_INT_10F_11F_11F_REV       = 35899_u32
    UNSIGNED_INT_10F_11F_11F_REV_APPLE = 35899_u32
    UNSIGNED_INT_10F_11F_11F_REV_EXT   = 35899_u32
    UNSIGNED_INT_5_9_9_9_REV           = 35902_u32
    UNSIGNED_INT_5_9_9_9_REV_APPLE     = 35902_u32
    UNSIGNED_INT_5_9_9_9_REV_EXT       = 35902_u32
    FLOAT_32_UNSIGNED_INT_24_8_REV     = 36269_u32
    FLOAT_32_UNSIGNED_INT_24_8_REV_NV  = 36269_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexAttribType : UInt32
    BYTE                            =  5120_u32
    UNSIGNED_BYTE                   =  5121_u32
    SHORT                           =  5122_u32
    UNSIGNED_SHORT                  =  5123_u32
    INT                             =  5124_u32
    UNSIGNED_INT                    =  5125_u32
    FLOAT                           =  5126_u32
    DOUBLE                          =  5130_u32
    HALF_FLOAT                      =  5131_u32
    FIXED                           =  5132_u32
    UNSIGNED_INT_2_10_10_10_REV     = 33640_u32
    UNSIGNED_INT_2_10_10_10_REV_EXT = 33640_u32
    UNSIGNED_INT_10F_11F_11F_REV    = 35899_u32
    INT_2_10_10_10_REV              = 36255_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexAttribPointerType : UInt32
    BYTE                            =  5120_u32
    UNSIGNED_BYTE                   =  5121_u32
    SHORT                           =  5122_u32
    UNSIGNED_SHORT                  =  5123_u32
    INT                             =  5124_u32
    UNSIGNED_INT                    =  5125_u32
    FLOAT                           =  5126_u32
    DOUBLE                          =  5130_u32
    HALF_FLOAT                      =  5131_u32
    FIXED                           =  5132_u32
    INT64_ARB                       =  5134_u32
    INT64_NV                        =  5134_u32
    UNSIGNED_INT64_ARB              =  5135_u32
    UNSIGNED_INT64_NV               =  5135_u32
    UNSIGNED_INT_2_10_10_10_REV     = 33640_u32
    UNSIGNED_INT_2_10_10_10_REV_EXT = 33640_u32
    UNSIGNED_INT_10F_11F_11F_REV    = 35899_u32
    INT_2_10_10_10_REV              = 36255_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ScalarType : UInt32
    UNSIGNED_BYTE  = 5121_u32
    UNSIGNED_SHORT = 5123_u32
    UNSIGNED_INT   = 5125_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ReplacementCodeTypeSUN : UInt32
    UNSIGNED_BYTE  = 5121_u32
    UNSIGNED_SHORT = 5123_u32
    UNSIGNED_INT   = 5125_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ElementPointerTypeATI : UInt32
    UNSIGNED_BYTE  = 5121_u32
    UNSIGNED_SHORT = 5123_u32
    UNSIGNED_INT   = 5125_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MatrixIndexPointerTypeARB : UInt32
    UNSIGNED_BYTE  = 5121_u32
    UNSIGNED_SHORT = 5123_u32
    UNSIGNED_INT   = 5125_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum DrawElementsType : UInt32
    UNSIGNED_BYTE  = 5121_u32
    UNSIGNED_SHORT = 5123_u32
    UNSIGNED_INT   = 5125_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SecondaryColorPointerTypeIBM : UInt32
    SHORT  = 5122_u32
    INT    = 5124_u32
    FLOAT  = 5126_u32
    DOUBLE = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum IndexPointerType : UInt32
    SHORT  = 5122_u32
    INT    = 5124_u32
    FLOAT  = 5126_u32
    DOUBLE = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TexCoordPointerType : UInt32
    SHORT  = 5122_u32
    INT    = 5124_u32
    FLOAT  = 5126_u32
    DOUBLE = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexPointerType : UInt32
    SHORT  = 5122_u32
    INT    = 5124_u32
    FLOAT  = 5126_u32
    DOUBLE = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelFormat : UInt32
    UNSIGNED_SHORT  =  5123_u32
    UNSIGNED_INT    =  5125_u32
    COLOR_INDEX     =  6400_u32
    STENCIL_INDEX   =  6401_u32
    DEPTH_COMPONENT =  6402_u32
    RED             =  6403_u32
    RED_EXT         =  6403_u32
    GREEN           =  6404_u32
    BLUE            =  6405_u32
    ALPHA           =  6406_u32
    RGB             =  6407_u32
    RGBA            =  6408_u32
    LUMINANCE       =  6409_u32
    LUMINANCE_ALPHA =  6410_u32
    ABGR_EXT        = 32768_u32
    CMYK_EXT        = 32780_u32
    CMYKA_EXT       = 32781_u32
    BGR             = 32992_u32
    BGR_EXT         = 32992_u32
    BGRA            = 32993_u32
    BGRA_EXT        = 32993_u32
    BGRA_IMG        = 32993_u32
    YCRCB_422_SGIX  = 33211_u32
    YCRCB_444_SGIX  = 33212_u32
    RG              = 33319_u32
    RG_INTEGER      = 33320_u32
    DEPTH_STENCIL   = 34041_u32
    RED_INTEGER     = 36244_u32
    GREEN_INTEGER   = 36245_u32
    BLUE_INTEGER    = 36246_u32
    RGB_INTEGER     = 36248_u32
    RGBA_INTEGER    = 36249_u32
    BGR_INTEGER     = 36250_u32
    BGRA_INTEGER    = 36251_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum AttributeType : UInt32
    INT                                       =  5124_u32
    UNSIGNED_INT                              =  5125_u32
    FLOAT                                     =  5126_u32
    DOUBLE                                    =  5130_u32
    INT64_ARB                                 =  5134_u32
    INT64_NV                                  =  5134_u32
    UNSIGNED_INT64_ARB                        =  5135_u32
    UNSIGNED_INT64_NV                         =  5135_u32
    FLOAT_VEC2                                = 35664_u32
    FLOAT_VEC2_ARB                            = 35664_u32
    FLOAT_VEC3                                = 35665_u32
    FLOAT_VEC3_ARB                            = 35665_u32
    FLOAT_VEC4                                = 35666_u32
    FLOAT_VEC4_ARB                            = 35666_u32
    INT_VEC2                                  = 35667_u32
    INT_VEC2_ARB                              = 35667_u32
    INT_VEC3                                  = 35668_u32
    INT_VEC3_ARB                              = 35668_u32
    INT_VEC4                                  = 35669_u32
    INT_VEC4_ARB                              = 35669_u32
    BOOL                                      = 35670_u32
    BOOL_ARB                                  = 35670_u32
    BOOL_VEC2                                 = 35671_u32
    BOOL_VEC2_ARB                             = 35671_u32
    BOOL_VEC3                                 = 35672_u32
    BOOL_VEC3_ARB                             = 35672_u32
    BOOL_VEC4                                 = 35673_u32
    BOOL_VEC4_ARB                             = 35673_u32
    FLOAT_MAT2                                = 35674_u32
    FLOAT_MAT2_ARB                            = 35674_u32
    FLOAT_MAT3                                = 35675_u32
    FLOAT_MAT3_ARB                            = 35675_u32
    FLOAT_MAT4                                = 35676_u32
    FLOAT_MAT4_ARB                            = 35676_u32
    SAMPLER_1D                                = 35677_u32
    SAMPLER_1D_ARB                            = 35677_u32
    SAMPLER_2D                                = 35678_u32
    SAMPLER_2D_ARB                            = 35678_u32
    SAMPLER_3D                                = 35679_u32
    SAMPLER_3D_ARB                            = 35679_u32
    SAMPLER_3D_OES                            = 35679_u32
    SAMPLER_CUBE                              = 35680_u32
    SAMPLER_CUBE_ARB                          = 35680_u32
    SAMPLER_1D_SHADOW                         = 35681_u32
    SAMPLER_1D_SHADOW_ARB                     = 35681_u32
    SAMPLER_2D_SHADOW                         = 35682_u32
    SAMPLER_2D_SHADOW_ARB                     = 35682_u32
    SAMPLER_2D_SHADOW_EXT                     = 35682_u32
    SAMPLER_2D_RECT                           = 35683_u32
    SAMPLER_2D_RECT_ARB                       = 35683_u32
    SAMPLER_2D_RECT_SHADOW                    = 35684_u32
    SAMPLER_2D_RECT_SHADOW_ARB                = 35684_u32
    FLOAT_MAT2x3                              = 35685_u32
    FLOAT_MAT2x3_NV                           = 35685_u32
    FLOAT_MAT2x4                              = 35686_u32
    FLOAT_MAT2x4_NV                           = 35686_u32
    FLOAT_MAT3x2                              = 35687_u32
    FLOAT_MAT3x2_NV                           = 35687_u32
    FLOAT_MAT3x4                              = 35688_u32
    FLOAT_MAT3x4_NV                           = 35688_u32
    FLOAT_MAT4x2                              = 35689_u32
    FLOAT_MAT4x2_NV                           = 35689_u32
    FLOAT_MAT4x3                              = 35690_u32
    FLOAT_MAT4x3_NV                           = 35690_u32
    SAMPLER_BUFFER                            = 36290_u32
    SAMPLER_1D_ARRAY_SHADOW                   = 36291_u32
    SAMPLER_2D_ARRAY_SHADOW                   = 36292_u32
    SAMPLER_CUBE_SHADOW                       = 36293_u32
    UNSIGNED_INT_VEC2                         = 36294_u32
    UNSIGNED_INT_VEC3                         = 36295_u32
    UNSIGNED_INT_VEC4                         = 36296_u32
    INT_SAMPLER_1D                            = 36297_u32
    INT_SAMPLER_2D                            = 36298_u32
    INT_SAMPLER_3D                            = 36299_u32
    INT_SAMPLER_CUBE                          = 36300_u32
    INT_SAMPLER_2D_RECT                       = 36301_u32
    INT_SAMPLER_1D_ARRAY                      = 36302_u32
    INT_SAMPLER_2D_ARRAY                      = 36303_u32
    INT_SAMPLER_BUFFER                        = 36304_u32
    UNSIGNED_INT_SAMPLER_1D                   = 36305_u32
    UNSIGNED_INT_SAMPLER_2D                   = 36306_u32
    UNSIGNED_INT_SAMPLER_3D                   = 36307_u32
    UNSIGNED_INT_SAMPLER_CUBE                 = 36308_u32
    UNSIGNED_INT_SAMPLER_2D_RECT              = 36309_u32
    UNSIGNED_INT_SAMPLER_1D_ARRAY             = 36310_u32
    UNSIGNED_INT_SAMPLER_2D_ARRAY             = 36311_u32
    UNSIGNED_INT_SAMPLER_BUFFER               = 36312_u32
    DOUBLE_MAT2                               = 36678_u32
    DOUBLE_MAT3                               = 36679_u32
    DOUBLE_MAT4                               = 36680_u32
    DOUBLE_MAT2x3                             = 36681_u32
    DOUBLE_MAT2x4                             = 36682_u32
    DOUBLE_MAT3x2                             = 36683_u32
    DOUBLE_MAT3x4                             = 36684_u32
    DOUBLE_MAT4x2                             = 36685_u32
    DOUBLE_MAT4x3                             = 36686_u32
    INT64_VEC2_ARB                            = 36841_u32
    INT64_VEC3_ARB                            = 36842_u32
    INT64_VEC4_ARB                            = 36843_u32
    UNSIGNED_INT64_VEC2_ARB                   = 36853_u32
    UNSIGNED_INT64_VEC3_ARB                   = 36854_u32
    UNSIGNED_INT64_VEC4_ARB                   = 36855_u32
    DOUBLE_VEC2                               = 36860_u32
    DOUBLE_VEC3                               = 36861_u32
    DOUBLE_VEC4                               = 36862_u32
    SAMPLER_CUBE_MAP_ARRAY                    = 36876_u32
    SAMPLER_CUBE_MAP_ARRAY_SHADOW             = 36877_u32
    INT_SAMPLER_CUBE_MAP_ARRAY                = 36878_u32
    UNSIGNED_INT_SAMPLER_CUBE_MAP_ARRAY       = 36879_u32
    IMAGE_1D                                  = 36940_u32
    IMAGE_2D                                  = 36941_u32
    IMAGE_3D                                  = 36942_u32
    IMAGE_2D_RECT                             = 36943_u32
    IMAGE_CUBE                                = 36944_u32
    IMAGE_BUFFER                              = 36945_u32
    IMAGE_1D_ARRAY                            = 36946_u32
    IMAGE_2D_ARRAY                            = 36947_u32
    IMAGE_CUBE_MAP_ARRAY                      = 36948_u32
    IMAGE_2D_MULTISAMPLE                      = 36949_u32
    IMAGE_2D_MULTISAMPLE_ARRAY                = 36950_u32
    INT_IMAGE_1D                              = 36951_u32
    INT_IMAGE_2D                              = 36952_u32
    INT_IMAGE_3D                              = 36953_u32
    INT_IMAGE_2D_RECT                         = 36954_u32
    INT_IMAGE_CUBE                            = 36955_u32
    INT_IMAGE_BUFFER                          = 36956_u32
    INT_IMAGE_1D_ARRAY                        = 36957_u32
    INT_IMAGE_2D_ARRAY                        = 36958_u32
    INT_IMAGE_CUBE_MAP_ARRAY                  = 36959_u32
    INT_IMAGE_2D_MULTISAMPLE                  = 36960_u32
    INT_IMAGE_2D_MULTISAMPLE_ARRAY            = 36961_u32
    UNSIGNED_INT_IMAGE_1D                     = 36962_u32
    UNSIGNED_INT_IMAGE_2D                     = 36963_u32
    UNSIGNED_INT_IMAGE_3D                     = 36964_u32
    UNSIGNED_INT_IMAGE_2D_RECT                = 36965_u32
    UNSIGNED_INT_IMAGE_CUBE                   = 36966_u32
    UNSIGNED_INT_IMAGE_BUFFER                 = 36967_u32
    UNSIGNED_INT_IMAGE_1D_ARRAY               = 36968_u32
    UNSIGNED_INT_IMAGE_2D_ARRAY               = 36969_u32
    UNSIGNED_INT_IMAGE_CUBE_MAP_ARRAY         = 36970_u32
    UNSIGNED_INT_IMAGE_2D_MULTISAMPLE         = 36971_u32
    UNSIGNED_INT_IMAGE_2D_MULTISAMPLE_ARRAY   = 36972_u32
    SAMPLER_2D_MULTISAMPLE                    = 37128_u32
    INT_SAMPLER_2D_MULTISAMPLE                = 37129_u32
    UNSIGNED_INT_SAMPLER_2D_MULTISAMPLE       = 37130_u32
    SAMPLER_2D_MULTISAMPLE_ARRAY              = 37131_u32
    INT_SAMPLER_2D_MULTISAMPLE_ARRAY          = 37132_u32
    UNSIGNED_INT_SAMPLER_2D_MULTISAMPLE_ARRAY = 37133_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum UniformType : UInt32
    INT                                       =  5124_u32
    UNSIGNED_INT                              =  5125_u32
    FLOAT                                     =  5126_u32
    DOUBLE                                    =  5130_u32
    FLOAT_VEC2                                = 35664_u32
    FLOAT_VEC3                                = 35665_u32
    FLOAT_VEC4                                = 35666_u32
    INT_VEC2                                  = 35667_u32
    INT_VEC3                                  = 35668_u32
    INT_VEC4                                  = 35669_u32
    BOOL                                      = 35670_u32
    BOOL_VEC2                                 = 35671_u32
    BOOL_VEC3                                 = 35672_u32
    BOOL_VEC4                                 = 35673_u32
    FLOAT_MAT2                                = 35674_u32
    FLOAT_MAT3                                = 35675_u32
    FLOAT_MAT4                                = 35676_u32
    SAMPLER_1D                                = 35677_u32
    SAMPLER_2D                                = 35678_u32
    SAMPLER_3D                                = 35679_u32
    SAMPLER_CUBE                              = 35680_u32
    SAMPLER_1D_SHADOW                         = 35681_u32
    SAMPLER_2D_SHADOW                         = 35682_u32
    SAMPLER_2D_RECT                           = 35683_u32
    SAMPLER_2D_RECT_SHADOW                    = 35684_u32
    FLOAT_MAT2x3                              = 35685_u32
    FLOAT_MAT2x4                              = 35686_u32
    FLOAT_MAT3x2                              = 35687_u32
    FLOAT_MAT3x4                              = 35688_u32
    FLOAT_MAT4x2                              = 35689_u32
    FLOAT_MAT4x3                              = 35690_u32
    SAMPLER_1D_ARRAY                          = 36288_u32
    SAMPLER_2D_ARRAY                          = 36289_u32
    SAMPLER_BUFFER                            = 36290_u32
    SAMPLER_1D_ARRAY_SHADOW                   = 36291_u32
    SAMPLER_2D_ARRAY_SHADOW                   = 36292_u32
    SAMPLER_CUBE_SHADOW                       = 36293_u32
    UNSIGNED_INT_VEC2                         = 36294_u32
    UNSIGNED_INT_VEC3                         = 36295_u32
    UNSIGNED_INT_VEC4                         = 36296_u32
    INT_SAMPLER_1D                            = 36297_u32
    INT_SAMPLER_2D                            = 36298_u32
    INT_SAMPLER_3D                            = 36299_u32
    INT_SAMPLER_CUBE                          = 36300_u32
    INT_SAMPLER_2D_RECT                       = 36301_u32
    INT_SAMPLER_1D_ARRAY                      = 36302_u32
    INT_SAMPLER_2D_ARRAY                      = 36303_u32
    INT_SAMPLER_BUFFER                        = 36304_u32
    UNSIGNED_INT_SAMPLER_1D                   = 36305_u32
    UNSIGNED_INT_SAMPLER_2D                   = 36306_u32
    UNSIGNED_INT_SAMPLER_3D                   = 36307_u32
    UNSIGNED_INT_SAMPLER_CUBE                 = 36308_u32
    UNSIGNED_INT_SAMPLER_2D_RECT              = 36309_u32
    UNSIGNED_INT_SAMPLER_1D_ARRAY             = 36310_u32
    UNSIGNED_INT_SAMPLER_2D_ARRAY             = 36311_u32
    UNSIGNED_INT_SAMPLER_BUFFER               = 36312_u32
    DOUBLE_MAT2                               = 36678_u32
    DOUBLE_MAT3                               = 36679_u32
    DOUBLE_MAT4                               = 36680_u32
    DOUBLE_MAT2x3                             = 36681_u32
    DOUBLE_MAT2x4                             = 36682_u32
    DOUBLE_MAT3x2                             = 36683_u32
    DOUBLE_MAT3x4                             = 36684_u32
    DOUBLE_MAT4x2                             = 36685_u32
    DOUBLE_MAT4x3                             = 36686_u32
    DOUBLE_VEC2                               = 36860_u32
    DOUBLE_VEC3                               = 36861_u32
    DOUBLE_VEC4                               = 36862_u32
    SAMPLER_CUBE_MAP_ARRAY                    = 36876_u32
    SAMPLER_CUBE_MAP_ARRAY_SHADOW             = 36877_u32
    INT_SAMPLER_CUBE_MAP_ARRAY                = 36878_u32
    UNSIGNED_INT_SAMPLER_CUBE_MAP_ARRAY       = 36879_u32
    SAMPLER_2D_MULTISAMPLE                    = 37128_u32
    INT_SAMPLER_2D_MULTISAMPLE                = 37129_u32
    UNSIGNED_INT_SAMPLER_2D_MULTISAMPLE       = 37130_u32
    SAMPLER_2D_MULTISAMPLE_ARRAY              = 37131_u32
    INT_SAMPLER_2D_MULTISAMPLE_ARRAY          = 37132_u32
    UNSIGNED_INT_SAMPLER_2D_MULTISAMPLE_ARRAY = 37133_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MapTypeNV : UInt32
    FLOAT  = 5126_u32
    DOUBLE = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexWeightPointerTypeEXT : UInt32
    FLOAT = 5126_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FogCoordinatePointerType : UInt32
    FLOAT  = 5126_u32
    DOUBLE = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FogPointerTypeEXT : UInt32
    FLOAT  = 5126_u32
    DOUBLE = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FogPointerTypeIBM : UInt32
    FLOAT  = 5126_u32
    DOUBLE = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexAttribLType : UInt32
    DOUBLE = 5130_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum LogicOp : UInt32
    CLEAR         = 5376_u32
    AND           = 5377_u32
    AND_REVERSE   = 5378_u32
    COPY          = 5379_u32
    AND_INVERTED  = 5380_u32
    NOOP          = 5381_u32
    XOR           = 5382_u32
    OR            = 5383_u32
    NOR           = 5384_u32
    EQUIV         = 5385_u32
    INVERT        = 5386_u32
    OR_REVERSE    = 5387_u32
    COPY_INVERTED = 5388_u32
    OR_INVERTED   = 5389_u32
    NAND          = 5390_u32
    SET           = 5391_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathFillMode : UInt32
    INVERT            =  5386_u32
    PATH_FILL_MODE_NV = 36992_u32
    COUNT_UP_NV       = 37000_u32
    COUNT_DOWN_NV     = 37001_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MatrixMode : UInt32
    MODELVIEW      = 5888_u32
    MODELVIEW0_EXT = 5888_u32
    PROJECTION     = 5889_u32
    TEXTURE        = 5890_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ObjectIdentifier : UInt32
    TEXTURE            =  5890_u32
    VERTEX_ARRAY       = 32884_u32
    BUFFER             = 33504_u32
    SHADER             = 33505_u32
    PROGRAM            = 33506_u32
    QUERY              = 33507_u32
    PROGRAM_PIPELINE   = 33508_u32
    SAMPLER            = 33510_u32
    FRAMEBUFFER        = 36160_u32
    RENDERBUFFER       = 36161_u32
    TRANSFORM_FEEDBACK = 36386_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum Buffer : UInt32
    COLOR   = 6144_u32
    DEPTH   = 6145_u32
    STENCIL = 6146_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelCopyType : UInt32
    COLOR       = 6144_u32
    COLOR_EXT   = 6144_u32
    DEPTH       = 6145_u32
    DEPTH_EXT   = 6145_u32
    STENCIL     = 6146_u32
    STENCIL_EXT = 6146_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum InvalidateFramebufferAttachment : UInt32
    COLOR                    =  6144_u32
    DEPTH                    =  6145_u32
    STENCIL                  =  6146_u32
    DEPTH_STENCIL_ATTACHMENT = 33306_u32
    COLOR_ATTACHMENT0        = 36064_u32
    COLOR_ATTACHMENT0_EXT    = 36064_u32
    COLOR_ATTACHMENT0_NV     = 36064_u32
    COLOR_ATTACHMENT0_OES    = 36064_u32
    COLOR_ATTACHMENT1        = 36065_u32
    COLOR_ATTACHMENT1_EXT    = 36065_u32
    COLOR_ATTACHMENT1_NV     = 36065_u32
    COLOR_ATTACHMENT2        = 36066_u32
    COLOR_ATTACHMENT2_EXT    = 36066_u32
    COLOR_ATTACHMENT2_NV     = 36066_u32
    COLOR_ATTACHMENT3        = 36067_u32
    COLOR_ATTACHMENT3_EXT    = 36067_u32
    COLOR_ATTACHMENT3_NV     = 36067_u32
    COLOR_ATTACHMENT4        = 36068_u32
    COLOR_ATTACHMENT4_EXT    = 36068_u32
    COLOR_ATTACHMENT4_NV     = 36068_u32
    COLOR_ATTACHMENT5        = 36069_u32
    COLOR_ATTACHMENT5_EXT    = 36069_u32
    COLOR_ATTACHMENT5_NV     = 36069_u32
    COLOR_ATTACHMENT6        = 36070_u32
    COLOR_ATTACHMENT6_EXT    = 36070_u32
    COLOR_ATTACHMENT6_NV     = 36070_u32
    COLOR_ATTACHMENT7        = 36071_u32
    COLOR_ATTACHMENT7_EXT    = 36071_u32
    COLOR_ATTACHMENT7_NV     = 36071_u32
    COLOR_ATTACHMENT8        = 36072_u32
    COLOR_ATTACHMENT8_EXT    = 36072_u32
    COLOR_ATTACHMENT8_NV     = 36072_u32
    COLOR_ATTACHMENT9        = 36073_u32
    COLOR_ATTACHMENT9_EXT    = 36073_u32
    COLOR_ATTACHMENT9_NV     = 36073_u32
    COLOR_ATTACHMENT10       = 36074_u32
    COLOR_ATTACHMENT10_EXT   = 36074_u32
    COLOR_ATTACHMENT10_NV    = 36074_u32
    COLOR_ATTACHMENT11       = 36075_u32
    COLOR_ATTACHMENT11_EXT   = 36075_u32
    COLOR_ATTACHMENT11_NV    = 36075_u32
    COLOR_ATTACHMENT12       = 36076_u32
    COLOR_ATTACHMENT12_EXT   = 36076_u32
    COLOR_ATTACHMENT12_NV    = 36076_u32
    COLOR_ATTACHMENT13       = 36077_u32
    COLOR_ATTACHMENT13_EXT   = 36077_u32
    COLOR_ATTACHMENT13_NV    = 36077_u32
    COLOR_ATTACHMENT14       = 36078_u32
    COLOR_ATTACHMENT14_EXT   = 36078_u32
    COLOR_ATTACHMENT14_NV    = 36078_u32
    COLOR_ATTACHMENT15       = 36079_u32
    COLOR_ATTACHMENT15_EXT   = 36079_u32
    COLOR_ATTACHMENT15_NV    = 36079_u32
    COLOR_ATTACHMENT16       = 36080_u32
    COLOR_ATTACHMENT17       = 36081_u32
    COLOR_ATTACHMENT18       = 36082_u32
    COLOR_ATTACHMENT19       = 36083_u32
    COLOR_ATTACHMENT20       = 36084_u32
    COLOR_ATTACHMENT21       = 36085_u32
    COLOR_ATTACHMENT22       = 36086_u32
    COLOR_ATTACHMENT23       = 36087_u32
    COLOR_ATTACHMENT24       = 36088_u32
    COLOR_ATTACHMENT25       = 36089_u32
    COLOR_ATTACHMENT26       = 36090_u32
    COLOR_ATTACHMENT27       = 36091_u32
    COLOR_ATTACHMENT28       = 36092_u32
    COLOR_ATTACHMENT29       = 36093_u32
    COLOR_ATTACHMENT30       = 36094_u32
    COLOR_ATTACHMENT31       = 36095_u32
    DEPTH_ATTACHMENT         = 36096_u32
    DEPTH_ATTACHMENT_EXT     = 36096_u32
    DEPTH_ATTACHMENT_OES     = 36096_u32
    STENCIL_ATTACHMENT_EXT   = 36128_u32
    STENCIL_ATTACHMENT_OES   = 36128_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum InternalFormat : UInt32
    STENCIL_INDEX                                 =  6401_u32
    STENCIL_INDEX_OES                             =  6401_u32
    DEPTH_COMPONENT                               =  6402_u32
    RED                                           =  6403_u32
    RED_EXT                                       =  6403_u32
    RGB                                           =  6407_u32
    RGBA                                          =  6408_u32
    R3_G3_B2                                      = 10768_u32
    ALPHA4                                        = 32827_u32
    ALPHA4_EXT                                    = 32827_u32
    ALPHA8                                        = 32828_u32
    ALPHA8_EXT                                    = 32828_u32
    ALPHA8_OES                                    = 32828_u32
    ALPHA12                                       = 32829_u32
    ALPHA12_EXT                                   = 32829_u32
    ALPHA16                                       = 32830_u32
    ALPHA16_EXT                                   = 32830_u32
    LUMINANCE4                                    = 32831_u32
    LUMINANCE4_EXT                                = 32831_u32
    LUMINANCE8                                    = 32832_u32
    LUMINANCE8_EXT                                = 32832_u32
    LUMINANCE8_OES                                = 32832_u32
    LUMINANCE12                                   = 32833_u32
    LUMINANCE12_EXT                               = 32833_u32
    LUMINANCE16                                   = 32834_u32
    LUMINANCE16_EXT                               = 32834_u32
    LUMINANCE4_ALPHA4                             = 32835_u32
    LUMINANCE4_ALPHA4_EXT                         = 32835_u32
    LUMINANCE4_ALPHA4_OES                         = 32835_u32
    LUMINANCE6_ALPHA2                             = 32836_u32
    LUMINANCE6_ALPHA2_EXT                         = 32836_u32
    LUMINANCE8_ALPHA8                             = 32837_u32
    LUMINANCE8_ALPHA8_EXT                         = 32837_u32
    LUMINANCE8_ALPHA8_OES                         = 32837_u32
    LUMINANCE12_ALPHA4                            = 32838_u32
    LUMINANCE12_ALPHA4_EXT                        = 32838_u32
    LUMINANCE12_ALPHA12                           = 32839_u32
    LUMINANCE12_ALPHA12_EXT                       = 32839_u32
    LUMINANCE16_ALPHA16                           = 32840_u32
    LUMINANCE16_ALPHA16_EXT                       = 32840_u32
    INTENSITY                                     = 32841_u32
    INTENSITY4                                    = 32842_u32
    INTENSITY4_EXT                                = 32842_u32
    INTENSITY8                                    = 32843_u32
    INTENSITY8_EXT                                = 32843_u32
    INTENSITY12                                   = 32844_u32
    INTENSITY12_EXT                               = 32844_u32
    INTENSITY16                                   = 32845_u32
    INTENSITY16_EXT                               = 32845_u32
    RGB2_EXT                                      = 32846_u32
    RGB4                                          = 32847_u32
    RGB4_EXT                                      = 32847_u32
    RGB5                                          = 32848_u32
    RGB5_EXT                                      = 32848_u32
    RGB8                                          = 32849_u32
    RGB8_EXT                                      = 32849_u32
    RGB8_OES                                      = 32849_u32
    RGB10                                         = 32850_u32
    RGB10_EXT                                     = 32850_u32
    RGB12                                         = 32851_u32
    RGB12_EXT                                     = 32851_u32
    RGB16                                         = 32852_u32
    RGB16_EXT                                     = 32852_u32
    RGBA2                                         = 32853_u32
    RGBA2_EXT                                     = 32853_u32
    RGBA4                                         = 32854_u32
    RGBA4_EXT                                     = 32854_u32
    RGBA4_OES                                     = 32854_u32
    RGB5_A1                                       = 32855_u32
    RGB5_A1_EXT                                   = 32855_u32
    RGB5_A1_OES                                   = 32855_u32
    RGBA8                                         = 32856_u32
    RGBA8_EXT                                     = 32856_u32
    RGBA8_OES                                     = 32856_u32
    RGB10_A2                                      = 32857_u32
    RGB10_A2_EXT                                  = 32857_u32
    RGBA12                                        = 32858_u32
    RGBA12_EXT                                    = 32858_u32
    RGBA16                                        = 32859_u32
    RGBA16_EXT                                    = 32859_u32
    DUAL_ALPHA4_SGIS                              = 33040_u32
    DUAL_ALPHA8_SGIS                              = 33041_u32
    DUAL_ALPHA12_SGIS                             = 33042_u32
    DUAL_ALPHA16_SGIS                             = 33043_u32
    DUAL_LUMINANCE4_SGIS                          = 33044_u32
    DUAL_LUMINANCE8_SGIS                          = 33045_u32
    DUAL_LUMINANCE12_SGIS                         = 33046_u32
    DUAL_LUMINANCE16_SGIS                         = 33047_u32
    DUAL_INTENSITY4_SGIS                          = 33048_u32
    DUAL_INTENSITY8_SGIS                          = 33049_u32
    DUAL_INTENSITY12_SGIS                         = 33050_u32
    DUAL_INTENSITY16_SGIS                         = 33051_u32
    DUAL_LUMINANCE_ALPHA4_SGIS                    = 33052_u32
    DUAL_LUMINANCE_ALPHA8_SGIS                    = 33053_u32
    QUAD_ALPHA4_SGIS                              = 33054_u32
    QUAD_ALPHA8_SGIS                              = 33055_u32
    QUAD_LUMINANCE4_SGIS                          = 33056_u32
    QUAD_LUMINANCE8_SGIS                          = 33057_u32
    QUAD_INTENSITY4_SGIS                          = 33058_u32
    QUAD_INTENSITY8_SGIS                          = 33059_u32
    DEPTH_COMPONENT16                             = 33189_u32
    DEPTH_COMPONENT16_ARB                         = 33189_u32
    DEPTH_COMPONENT16_OES                         = 33189_u32
    DEPTH_COMPONENT16_SGIX                        = 33189_u32
    DEPTH_COMPONENT24                             = 33190_u32
    DEPTH_COMPONENT24_ARB                         = 33190_u32
    DEPTH_COMPONENT24_OES                         = 33190_u32
    DEPTH_COMPONENT24_SGIX                        = 33190_u32
    DEPTH_COMPONENT32                             = 33191_u32
    DEPTH_COMPONENT32_ARB                         = 33191_u32
    DEPTH_COMPONENT32_OES                         = 33191_u32
    DEPTH_COMPONENT32_SGIX                        = 33191_u32
    COMPRESSED_RED                                = 33317_u32
    COMPRESSED_RG                                 = 33318_u32
    RG                                            = 33319_u32
    R8                                            = 33321_u32
    R8_EXT                                        = 33321_u32
    R16                                           = 33322_u32
    R16_EXT                                       = 33322_u32
    RG8                                           = 33323_u32
    RG8_EXT                                       = 33323_u32
    RG16                                          = 33324_u32
    RG16_EXT                                      = 33324_u32
    R16F                                          = 33325_u32
    R16F_EXT                                      = 33325_u32
    R32F                                          = 33326_u32
    R32F_EXT                                      = 33326_u32
    RG16F                                         = 33327_u32
    RG16F_EXT                                     = 33327_u32
    RG32F                                         = 33328_u32
    RG32F_EXT                                     = 33328_u32
    R8I                                           = 33329_u32
    R8UI                                          = 33330_u32
    R16I                                          = 33331_u32
    R16UI                                         = 33332_u32
    R32I                                          = 33333_u32
    R32UI                                         = 33334_u32
    RG8I                                          = 33335_u32
    RG8UI                                         = 33336_u32
    RG16I                                         = 33337_u32
    RG16UI                                        = 33338_u32
    RG32I                                         = 33339_u32
    RG32UI                                        = 33340_u32
    COMPRESSED_RGB_S3TC_DXT1_EXT                  = 33776_u32
    COMPRESSED_RGBA_S3TC_DXT1_EXT                 = 33777_u32
    COMPRESSED_RGBA_S3TC_DXT3_ANGLE               = 33778_u32
    COMPRESSED_RGBA_S3TC_DXT3_EXT                 = 33778_u32
    COMPRESSED_RGBA_S3TC_DXT5_ANGLE               = 33779_u32
    COMPRESSED_RGBA_S3TC_DXT5_EXT                 = 33779_u32
    COMPRESSED_RGB                                = 34029_u32
    COMPRESSED_RGBA                               = 34030_u32
    DEPTH_STENCIL                                 = 34041_u32
    DEPTH_STENCIL_EXT                             = 34041_u32
    DEPTH_STENCIL_NV                              = 34041_u32
    DEPTH_STENCIL_OES                             = 34041_u32
    COMPRESSED_RGB_FXT1_3DFX                      = 34480_u32
    COMPRESSED_RGBA_FXT1_3DFX                     = 34481_u32
    DEPTH_STENCIL_MESA                            = 34640_u32
    ATC_RGBA_INTERPOLATED_ALPHA_AMD               = 34798_u32
    TYPE_3DC_X_AMD                                = 34809_u32
    TYPE_3DC_XY_AMD                               = 34810_u32
    RGBA32F                                       = 34836_u32
    RGBA32F_ARB                                   = 34836_u32
    RGBA32F_EXT                                   = 34836_u32
    RGB32F                                        = 34837_u32
    RGB32F_ARB                                    = 34837_u32
    RGB32F_EXT                                    = 34837_u32
    RGBA16F                                       = 34842_u32
    RGBA16F_ARB                                   = 34842_u32
    RGBA16F_EXT                                   = 34842_u32
    RGB16F                                        = 34843_u32
    RGB16F_ARB                                    = 34843_u32
    RGB16F_EXT                                    = 34843_u32
    ETC1_SRGB8_NV                                 = 35054_u32
    DEPTH24_STENCIL8                              = 35056_u32
    DEPTH24_STENCIL8_EXT                          = 35056_u32
    DEPTH24_STENCIL8_OES                          = 35056_u32
    COMPRESSED_SRGB_PVRTC_2BPPV1_EXT              = 35412_u32
    COMPRESSED_SRGB_PVRTC_4BPPV1_EXT              = 35413_u32
    COMPRESSED_SRGB_ALPHA_PVRTC_2BPPV1_EXT        = 35414_u32
    COMPRESSED_SRGB_ALPHA_PVRTC_4BPPV1_EXT        = 35415_u32
    COMPRESSED_RGB_PVRTC_4BPPV1_IMG               = 35840_u32
    COMPRESSED_RGB_PVRTC_2BPPV1_IMG               = 35841_u32
    COMPRESSED_RGBA_PVRTC_4BPPV1_IMG              = 35842_u32
    COMPRESSED_RGBA_PVRTC_2BPPV1_IMG              = 35843_u32
    R11F_G11F_B10F                                = 35898_u32
    R11F_G11F_B10F_APPLE                          = 35898_u32
    R11F_G11F_B10F_EXT                            = 35898_u32
    RGB9_E5                                       = 35901_u32
    RGB9_E5_APPLE                                 = 35901_u32
    RGB9_E5_EXT                                   = 35901_u32
    SRGB                                          = 35904_u32
    SRGB_EXT                                      = 35904_u32
    SRGB8                                         = 35905_u32
    SRGB8_EXT                                     = 35905_u32
    SRGB8_NV                                      = 35905_u32
    SRGB_ALPHA                                    = 35906_u32
    SRGB_ALPHA_EXT                                = 35906_u32
    SRGB8_ALPHA8                                  = 35907_u32
    SRGB8_ALPHA8_EXT                              = 35907_u32
    COMPRESSED_SRGB                               = 35912_u32
    COMPRESSED_SRGB_ALPHA                         = 35913_u32
    COMPRESSED_SRGB_S3TC_DXT1_EXT                 = 35916_u32
    COMPRESSED_SRGB_S3TC_DXT1_NV                  = 35916_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT1_EXT           = 35917_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT1_NV            = 35917_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT3_EXT           = 35918_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT3_NV            = 35918_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT5_EXT           = 35919_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT5_NV            = 35919_u32
    COMPRESSED_LUMINANCE_LATC1_EXT                = 35952_u32
    COMPRESSED_SIGNED_LUMINANCE_LATC1_EXT         = 35953_u32
    COMPRESSED_LUMINANCE_ALPHA_LATC2_EXT          = 35954_u32
    COMPRESSED_SIGNED_LUMINANCE_ALPHA_LATC2_EXT   = 35955_u32
    ATC_RGB_AMD                                   = 35986_u32
    ATC_RGBA_EXPLICIT_ALPHA_AMD                   = 35987_u32
    DEPTH_COMPONENT32F                            = 36012_u32
    DEPTH32F_STENCIL8                             = 36013_u32
    STENCIL_INDEX1                                = 36166_u32
    STENCIL_INDEX1_EXT                            = 36166_u32
    STENCIL_INDEX1_OES                            = 36166_u32
    STENCIL_INDEX4                                = 36167_u32
    STENCIL_INDEX4_EXT                            = 36167_u32
    STENCIL_INDEX4_OES                            = 36167_u32
    STENCIL_INDEX8                                = 36168_u32
    STENCIL_INDEX8_EXT                            = 36168_u32
    STENCIL_INDEX8_OES                            = 36168_u32
    STENCIL_INDEX16                               = 36169_u32
    STENCIL_INDEX16_EXT                           = 36169_u32
    RGB565_OES                                    = 36194_u32
    RGB565                                        = 36194_u32
    ETC1_RGB8_OES                                 = 36196_u32
    RGBA32UI                                      = 36208_u32
    RGBA32UI_EXT                                  = 36208_u32
    RGB32UI                                       = 36209_u32
    RGB32UI_EXT                                   = 36209_u32
    ALPHA32UI_EXT                                 = 36210_u32
    INTENSITY32UI_EXT                             = 36211_u32
    LUMINANCE32UI_EXT                             = 36212_u32
    LUMINANCE_ALPHA32UI_EXT                       = 36213_u32
    RGBA16UI                                      = 36214_u32
    RGBA16UI_EXT                                  = 36214_u32
    RGB16UI                                       = 36215_u32
    RGB16UI_EXT                                   = 36215_u32
    ALPHA16UI_EXT                                 = 36216_u32
    INTENSITY16UI_EXT                             = 36217_u32
    LUMINANCE16UI_EXT                             = 36218_u32
    LUMINANCE_ALPHA16UI_EXT                       = 36219_u32
    RGBA8UI                                       = 36220_u32
    RGBA8UI_EXT                                   = 36220_u32
    RGB8UI                                        = 36221_u32
    RGB8UI_EXT                                    = 36221_u32
    ALPHA8UI_EXT                                  = 36222_u32
    INTENSITY8UI_EXT                              = 36223_u32
    LUMINANCE8UI_EXT                              = 36224_u32
    LUMINANCE_ALPHA8UI_EXT                        = 36225_u32
    RGBA32I                                       = 36226_u32
    RGBA32I_EXT                                   = 36226_u32
    RGB32I                                        = 36227_u32
    RGB32I_EXT                                    = 36227_u32
    ALPHA32I_EXT                                  = 36228_u32
    INTENSITY32I_EXT                              = 36229_u32
    LUMINANCE32I_EXT                              = 36230_u32
    LUMINANCE_ALPHA32I_EXT                        = 36231_u32
    RGBA16I                                       = 36232_u32
    RGBA16I_EXT                                   = 36232_u32
    RGB16I                                        = 36233_u32
    RGB16I_EXT                                    = 36233_u32
    ALPHA16I_EXT                                  = 36234_u32
    INTENSITY16I_EXT                              = 36235_u32
    LUMINANCE16I_EXT                              = 36236_u32
    LUMINANCE_ALPHA16I_EXT                        = 36237_u32
    RGBA8I                                        = 36238_u32
    RGBA8I_EXT                                    = 36238_u32
    RGB8I                                         = 36239_u32
    RGB8I_EXT                                     = 36239_u32
    ALPHA8I_EXT                                   = 36240_u32
    INTENSITY8I_EXT                               = 36241_u32
    LUMINANCE8I_EXT                               = 36242_u32
    LUMINANCE_ALPHA8I_EXT                         = 36243_u32
    DEPTH_COMPONENT32F_NV                         = 36267_u32
    DEPTH32F_STENCIL8_NV                          = 36268_u32
    COMPRESSED_RED_RGTC1                          = 36283_u32
    COMPRESSED_RED_RGTC1_EXT                      = 36283_u32
    COMPRESSED_SIGNED_RED_RGTC1                   = 36284_u32
    COMPRESSED_SIGNED_RED_RGTC1_EXT               = 36284_u32
    COMPRESSED_RED_GREEN_RGTC2_EXT                = 36285_u32
    COMPRESSED_RG_RGTC2                           = 36285_u32
    COMPRESSED_SIGNED_RED_GREEN_RGTC2_EXT         = 36286_u32
    COMPRESSED_SIGNED_RG_RGTC2                    = 36286_u32
    COMPRESSED_RGBA_BPTC_UNORM                    = 36492_u32
    COMPRESSED_RGBA_BPTC_UNORM_ARB                = 36492_u32
    COMPRESSED_RGBA_BPTC_UNORM_EXT                = 36492_u32
    COMPRESSED_SRGB_ALPHA_BPTC_UNORM              = 36493_u32
    COMPRESSED_SRGB_ALPHA_BPTC_UNORM_ARB          = 36493_u32
    COMPRESSED_SRGB_ALPHA_BPTC_UNORM_EXT          = 36493_u32
    COMPRESSED_RGB_BPTC_SIGNED_FLOAT              = 36494_u32
    COMPRESSED_RGB_BPTC_SIGNED_FLOAT_ARB          = 36494_u32
    COMPRESSED_RGB_BPTC_SIGNED_FLOAT_EXT          = 36494_u32
    COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT            = 36495_u32
    COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_ARB        = 36495_u32
    COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_EXT        = 36495_u32
    R8_SNORM                                      = 36756_u32
    RG8_SNORM                                     = 36757_u32
    RGB8_SNORM                                    = 36758_u32
    RGBA8_SNORM                                   = 36759_u32
    R16_SNORM                                     = 36760_u32
    R16_SNORM_EXT                                 = 36760_u32
    RG16_SNORM                                    = 36761_u32
    RG16_SNORM_EXT                                = 36761_u32
    RGB16_SNORM                                   = 36762_u32
    RGB16_SNORM_EXT                               = 36762_u32
    RGBA16_SNORM                                  = 36763_u32
    RGBA16_SNORM_EXT                              = 36763_u32
    SR8_EXT                                       = 36797_u32
    SRG8_EXT                                      = 36798_u32
    RGB10_A2UI                                    = 36975_u32
    COMPRESSED_RGBA_PVRTC_2BPPV2_IMG              = 37175_u32
    COMPRESSED_RGBA_PVRTC_4BPPV2_IMG              = 37176_u32
    COMPRESSED_R11_EAC                            = 37488_u32
    COMPRESSED_R11_EAC_OES                        = 37488_u32
    COMPRESSED_SIGNED_R11_EAC                     = 37489_u32
    COMPRESSED_SIGNED_R11_EAC_OES                 = 37489_u32
    COMPRESSED_RG11_EAC                           = 37490_u32
    COMPRESSED_RG11_EAC_OES                       = 37490_u32
    COMPRESSED_SIGNED_RG11_EAC                    = 37491_u32
    COMPRESSED_SIGNED_RG11_EAC_OES                = 37491_u32
    COMPRESSED_RGB8_ETC2                          = 37492_u32
    COMPRESSED_RGB8_ETC2_OES                      = 37492_u32
    COMPRESSED_SRGB8_ETC2                         = 37493_u32
    COMPRESSED_SRGB8_ETC2_OES                     = 37493_u32
    COMPRESSED_RGB8_PUNCHTHROUGH_ALPHA1_ETC2      = 37494_u32
    COMPRESSED_RGB8_PUNCHTHROUGH_ALPHA1_ETC2_OES  = 37494_u32
    COMPRESSED_SRGB8_PUNCHTHROUGH_ALPHA1_ETC2     = 37495_u32
    COMPRESSED_SRGB8_PUNCHTHROUGH_ALPHA1_ETC2_OES = 37495_u32
    COMPRESSED_RGBA8_ETC2_EAC                     = 37496_u32
    COMPRESSED_RGBA8_ETC2_EAC_OES                 = 37496_u32
    COMPRESSED_SRGB8_ALPHA8_ETC2_EAC              = 37497_u32
    COMPRESSED_SRGB8_ALPHA8_ETC2_EAC_OES          = 37497_u32
    COMPRESSED_RGBA_ASTC_4x4                      = 37808_u32
    COMPRESSED_RGBA_ASTC_4x4_KHR                  = 37808_u32
    COMPRESSED_RGBA_ASTC_5x4                      = 37809_u32
    COMPRESSED_RGBA_ASTC_5x4_KHR                  = 37809_u32
    COMPRESSED_RGBA_ASTC_5x5                      = 37810_u32
    COMPRESSED_RGBA_ASTC_5x5_KHR                  = 37810_u32
    COMPRESSED_RGBA_ASTC_6x5                      = 37811_u32
    COMPRESSED_RGBA_ASTC_6x5_KHR                  = 37811_u32
    COMPRESSED_RGBA_ASTC_6x6                      = 37812_u32
    COMPRESSED_RGBA_ASTC_6x6_KHR                  = 37812_u32
    COMPRESSED_RGBA_ASTC_8x5                      = 37813_u32
    COMPRESSED_RGBA_ASTC_8x5_KHR                  = 37813_u32
    COMPRESSED_RGBA_ASTC_8x6                      = 37814_u32
    COMPRESSED_RGBA_ASTC_8x6_KHR                  = 37814_u32
    COMPRESSED_RGBA_ASTC_8x8                      = 37815_u32
    COMPRESSED_RGBA_ASTC_8x8_KHR                  = 37815_u32
    COMPRESSED_RGBA_ASTC_10x5                     = 37816_u32
    COMPRESSED_RGBA_ASTC_10x5_KHR                 = 37816_u32
    COMPRESSED_RGBA_ASTC_10x6                     = 37817_u32
    COMPRESSED_RGBA_ASTC_10x6_KHR                 = 37817_u32
    COMPRESSED_RGBA_ASTC_10x8                     = 37818_u32
    COMPRESSED_RGBA_ASTC_10x8_KHR                 = 37818_u32
    COMPRESSED_RGBA_ASTC_10x10                    = 37819_u32
    COMPRESSED_RGBA_ASTC_10x10_KHR                = 37819_u32
    COMPRESSED_RGBA_ASTC_12x10                    = 37820_u32
    COMPRESSED_RGBA_ASTC_12x10_KHR                = 37820_u32
    COMPRESSED_RGBA_ASTC_12x12                    = 37821_u32
    COMPRESSED_RGBA_ASTC_12x12_KHR                = 37821_u32
    COMPRESSED_RGBA_ASTC_3x3x3_OES                = 37824_u32
    COMPRESSED_RGBA_ASTC_4x3x3_OES                = 37825_u32
    COMPRESSED_RGBA_ASTC_4x4x3_OES                = 37826_u32
    COMPRESSED_RGBA_ASTC_4x4x4_OES                = 37827_u32
    COMPRESSED_RGBA_ASTC_5x4x4_OES                = 37828_u32
    COMPRESSED_RGBA_ASTC_5x5x4_OES                = 37829_u32
    COMPRESSED_RGBA_ASTC_5x5x5_OES                = 37830_u32
    COMPRESSED_RGBA_ASTC_6x5x5_OES                = 37831_u32
    COMPRESSED_RGBA_ASTC_6x6x5_OES                = 37832_u32
    COMPRESSED_RGBA_ASTC_6x6x6_OES                = 37833_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_4x4              = 37840_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_4x4_KHR          = 37840_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x4              = 37841_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x4_KHR          = 37841_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x5              = 37842_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x5_KHR          = 37842_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x5              = 37843_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x5_KHR          = 37843_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x6              = 37844_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x6_KHR          = 37844_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x5              = 37845_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x5_KHR          = 37845_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x6              = 37846_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x6_KHR          = 37846_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x8              = 37847_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x8_KHR          = 37847_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x5             = 37848_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x5_KHR         = 37848_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x6             = 37849_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x6_KHR         = 37849_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x8             = 37850_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x8_KHR         = 37850_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x10            = 37851_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x10_KHR        = 37851_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_12x10            = 37852_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_12x10_KHR        = 37852_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_12x12            = 37853_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_12x12_KHR        = 37853_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_3x3x3_OES        = 37856_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_4x3x3_OES        = 37857_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_4x4x3_OES        = 37858_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_4x4x4_OES        = 37859_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x4x4_OES        = 37860_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x5x4_OES        = 37861_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x5x5_OES        = 37862_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x5x5_OES        = 37863_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x6x5_OES        = 37864_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x6x6_OES        = 37865_u32
    COMPRESSED_SRGB_ALPHA_PVRTC_2BPPV2_IMG        = 37872_u32
    COMPRESSED_SRGB_ALPHA_PVRTC_4BPPV2_IMG        = 37873_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum DepthStencilTextureMode : UInt32
    STENCIL_INDEX   = 6401_u32
    DEPTH_COMPONENT = 6402_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CombinerComponentUsageNV : UInt32
    BLUE  = 6405_u32
    ALPHA = 6406_u32
    RGB   = 6407_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CombinerPortionNV : UInt32
    ALPHA = 6406_u32
    RGB   = 6407_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PolygonMode : UInt32
    POINT = 6912_u32
    LINE  = 6913_u32
    FILL  = 6914_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MeshMode1 : UInt32
    POINT = 6912_u32
    LINE  = 6913_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MeshMode2 : UInt32
    POINT = 6912_u32
    LINE  = 6913_u32
    FILL  = 6914_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum EvalMapsModeNV : UInt32
    FILL_NV = 6914_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum RenderingMode : UInt32
    RENDER   = 7168_u32
    FEEDBACK = 7169_u32
    SELECT   = 7170_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ShadingModel : UInt32
    FLAT   = 7424_u32
    SMOOTH = 7425_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum StringName : UInt32
    VENDOR                   =  7936_u32
    RENDERER                 =  7937_u32
    VERSION                  =  7938_u32
    EXTENSIONS               =  7939_u32
    SHADING_LANGUAGE_VERSION = 35724_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureCoordName : UInt32
    S                   =  8192_u32
    T                   =  8193_u32
    R                   =  8194_u32
    Q                   =  8195_u32
    TEXTURE_GEN_STR_OES = 36192_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureEnvTarget : UInt32
    TEXTURE_ENV            =  8960_u32
    TEXTURE_FILTER_CONTROL = 34048_u32
    POINT_SPRITE           = 34913_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureGenMode : UInt32
    EYE_LINEAR                    =  9216_u32
    OBJECT_LINEAR                 =  9217_u32
    SPHERE_MAP                    =  9218_u32
    EYE_DISTANCE_TO_POINT_SGIS    = 33264_u32
    OBJECT_DISTANCE_TO_POINT_SGIS = 33265_u32
    EYE_DISTANCE_TO_LINE_SGIS     = 33266_u32
    OBJECT_DISTANCE_TO_LINE_SGIS  = 33267_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureGenParameter : UInt32
    TEXTURE_GEN_MODE     =  9472_u32
    TEXTURE_GEN_MODE_OES =  9472_u32
    OBJECT_PLANE         =  9473_u32
    EYE_PLANE            =  9474_u32
    EYE_POINT_SGIS       = 33268_u32
    OBJECT_POINT_SGIS    = 33269_u32
    EYE_LINE_SGIS        = 33270_u32
    OBJECT_LINE_SGIS     = 33271_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BlitFramebufferFilter : UInt32
    NEAREST = 9728_u32
    LINEAR  = 9729_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureMagFilter : UInt32
    NEAREST                      =  9728_u32
    LINEAR                       =  9729_u32
    LINEAR_DETAIL_SGIS           = 32919_u32
    LINEAR_DETAIL_ALPHA_SGIS     = 32920_u32
    LINEAR_DETAIL_COLOR_SGIS     = 32921_u32
    LINEAR_SHARPEN_SGIS          = 32941_u32
    LINEAR_SHARPEN_ALPHA_SGIS    = 32942_u32
    LINEAR_SHARPEN_COLOR_SGIS    = 32943_u32
    FILTER4_SGIS                 = 33094_u32
    PIXEL_TEX_GEN_Q_CEILING_SGIX = 33156_u32
    PIXEL_TEX_GEN_Q_ROUND_SGIX   = 33157_u32
    PIXEL_TEX_GEN_Q_FLOOR_SGIX   = 33158_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureMinFilter : UInt32
    NEAREST                      =  9728_u32
    LINEAR                       =  9729_u32
    NEAREST_MIPMAP_NEAREST       =  9984_u32
    LINEAR_MIPMAP_NEAREST        =  9985_u32
    NEAREST_MIPMAP_LINEAR        =  9986_u32
    LINEAR_MIPMAP_LINEAR         =  9987_u32
    FILTER4_SGIS                 = 33094_u32
    LINEAR_CLIPMAP_LINEAR_SGIX   = 33136_u32
    PIXEL_TEX_GEN_Q_CEILING_SGIX = 33156_u32
    PIXEL_TEX_GEN_Q_ROUND_SGIX   = 33157_u32
    PIXEL_TEX_GEN_Q_FLOOR_SGIX   = 33158_u32
    NEAREST_CLIPMAP_NEAREST_SGIX = 33869_u32
    NEAREST_CLIPMAP_LINEAR_SGIX  = 33870_u32
    LINEAR_CLIPMAP_NEAREST_SGIX  = 33871_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SamplerParameterI : UInt32
    TEXTURE_MAG_FILTER                   = 10240_u32
    TEXTURE_MIN_FILTER                   = 10241_u32
    TEXTURE_WRAP_S                       = 10242_u32
    TEXTURE_WRAP_T                       = 10243_u32
    TEXTURE_WRAP_R                       = 32882_u32
    TEXTURE_COMPARE_MODE                 = 34892_u32
    TEXTURE_COMPARE_FUNC                 = 34893_u32
    TEXTURE_UNNORMALIZED_COORDINATES_ARM = 36714_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureWrapMode : UInt32
    CLAMP                      = 10496_u32
    REPEAT                     = 10497_u32
    CLAMP_TO_BORDER            = 33069_u32
    CLAMP_TO_BORDER_ARB        = 33069_u32
    CLAMP_TO_BORDER_EXT        = 33069_u32
    CLAMP_TO_BORDER_NV         = 33069_u32
    CLAMP_TO_BORDER_SGIS       = 33069_u32
    CLAMP_TO_BORDER_OES        = 33069_u32
    CLAMP_TO_EDGE              = 33071_u32
    CLAMP_TO_EDGE_SGIS         = 33071_u32
    MIRRORED_REPEAT            = 33648_u32
    MIRRORED_REPEAT_ARB        = 33648_u32
    MIRRORED_REPEAT_IBM        = 33648_u32
    MIRRORED_REPEAT_OES        = 33648_u32
    MIRROR_CLAMP_ATI           = 34626_u32
    MIRROR_CLAMP_EXT           = 34626_u32
    MIRROR_CLAMP_TO_EDGE       = 34627_u32
    MIRROR_CLAMP_TO_EDGE_ATI   = 34627_u32
    MIRROR_CLAMP_TO_EDGE_EXT   = 34627_u32
    MIRROR_CLAMP_TO_BORDER_EXT = 35090_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SizedInternalFormat : UInt32
    R3_G3_B2                                      = 10768_u32
    ALPHA4                                        = 32827_u32
    ALPHA4_EXT                                    = 32827_u32
    ALPHA8                                        = 32828_u32
    ALPHA8_EXT                                    = 32828_u32
    ALPHA8_OES                                    = 32828_u32
    ALPHA12                                       = 32829_u32
    ALPHA12_EXT                                   = 32829_u32
    ALPHA16                                       = 32830_u32
    ALPHA16_EXT                                   = 32830_u32
    LUMINANCE4                                    = 32831_u32
    LUMINANCE4_EXT                                = 32831_u32
    LUMINANCE8                                    = 32832_u32
    LUMINANCE8_EXT                                = 32832_u32
    LUMINANCE8_OES                                = 32832_u32
    LUMINANCE12                                   = 32833_u32
    LUMINANCE12_EXT                               = 32833_u32
    LUMINANCE16                                   = 32834_u32
    LUMINANCE16_EXT                               = 32834_u32
    LUMINANCE4_ALPHA4                             = 32835_u32
    LUMINANCE4_ALPHA4_EXT                         = 32835_u32
    LUMINANCE4_ALPHA4_OES                         = 32835_u32
    LUMINANCE6_ALPHA2                             = 32836_u32
    LUMINANCE6_ALPHA2_EXT                         = 32836_u32
    LUMINANCE8_ALPHA8                             = 32837_u32
    LUMINANCE8_ALPHA8_EXT                         = 32837_u32
    LUMINANCE8_ALPHA8_OES                         = 32837_u32
    LUMINANCE12_ALPHA4                            = 32838_u32
    LUMINANCE12_ALPHA4_EXT                        = 32838_u32
    LUMINANCE12_ALPHA12                           = 32839_u32
    LUMINANCE12_ALPHA12_EXT                       = 32839_u32
    LUMINANCE16_ALPHA16                           = 32840_u32
    LUMINANCE16_ALPHA16_EXT                       = 32840_u32
    INTENSITY4                                    = 32842_u32
    INTENSITY4_EXT                                = 32842_u32
    INTENSITY8                                    = 32843_u32
    INTENSITY8_EXT                                = 32843_u32
    INTENSITY12                                   = 32844_u32
    INTENSITY12_EXT                               = 32844_u32
    INTENSITY16                                   = 32845_u32
    INTENSITY16_EXT                               = 32845_u32
    RGB2_EXT                                      = 32846_u32
    RGB4                                          = 32847_u32
    RGB4_EXT                                      = 32847_u32
    RGB5                                          = 32848_u32
    RGB5_EXT                                      = 32848_u32
    RGB8                                          = 32849_u32
    RGB8_EXT                                      = 32849_u32
    RGB8_OES                                      = 32849_u32
    RGB10                                         = 32850_u32
    RGB10_EXT                                     = 32850_u32
    RGB12                                         = 32851_u32
    RGB12_EXT                                     = 32851_u32
    RGB16                                         = 32852_u32
    RGB16_EXT                                     = 32852_u32
    RGBA2                                         = 32853_u32
    RGBA2_EXT                                     = 32853_u32
    RGBA4                                         = 32854_u32
    RGBA4_EXT                                     = 32854_u32
    RGBA4_OES                                     = 32854_u32
    RGB5_A1                                       = 32855_u32
    RGB5_A1_EXT                                   = 32855_u32
    RGB5_A1_OES                                   = 32855_u32
    RGBA8                                         = 32856_u32
    RGBA8_EXT                                     = 32856_u32
    RGBA8_OES                                     = 32856_u32
    RGB10_A2                                      = 32857_u32
    RGB10_A2_EXT                                  = 32857_u32
    RGBA12                                        = 32858_u32
    RGBA12_EXT                                    = 32858_u32
    RGBA16                                        = 32859_u32
    RGBA16_EXT                                    = 32859_u32
    DEPTH_COMPONENT16                             = 33189_u32
    DEPTH_COMPONENT16_ARB                         = 33189_u32
    DEPTH_COMPONENT16_OES                         = 33189_u32
    DEPTH_COMPONENT16_SGIX                        = 33189_u32
    DEPTH_COMPONENT24                             = 33190_u32
    DEPTH_COMPONENT24_ARB                         = 33190_u32
    DEPTH_COMPONENT24_OES                         = 33190_u32
    DEPTH_COMPONENT24_SGIX                        = 33190_u32
    DEPTH_COMPONENT32                             = 33191_u32
    DEPTH_COMPONENT32_ARB                         = 33191_u32
    DEPTH_COMPONENT32_OES                         = 33191_u32
    DEPTH_COMPONENT32_SGIX                        = 33191_u32
    R8                                            = 33321_u32
    R8_EXT                                        = 33321_u32
    R16                                           = 33322_u32
    R16_EXT                                       = 33322_u32
    RG8                                           = 33323_u32
    RG8_EXT                                       = 33323_u32
    RG16                                          = 33324_u32
    RG16_EXT                                      = 33324_u32
    R16F                                          = 33325_u32
    R16F_EXT                                      = 33325_u32
    R32F                                          = 33326_u32
    R32F_EXT                                      = 33326_u32
    RG16F                                         = 33327_u32
    RG16F_EXT                                     = 33327_u32
    RG32F                                         = 33328_u32
    RG32F_EXT                                     = 33328_u32
    R8I                                           = 33329_u32
    R8UI                                          = 33330_u32
    R16I                                          = 33331_u32
    R16UI                                         = 33332_u32
    R32I                                          = 33333_u32
    R32UI                                         = 33334_u32
    RG8I                                          = 33335_u32
    RG8UI                                         = 33336_u32
    RG16I                                         = 33337_u32
    RG16UI                                        = 33338_u32
    RG32I                                         = 33339_u32
    RG32UI                                        = 33340_u32
    COMPRESSED_RGB_S3TC_DXT1_EXT                  = 33776_u32
    COMPRESSED_RGBA_S3TC_DXT1_EXT                 = 33777_u32
    COMPRESSED_RGBA_S3TC_DXT3_ANGLE               = 33778_u32
    COMPRESSED_RGBA_S3TC_DXT3_EXT                 = 33778_u32
    COMPRESSED_RGBA_S3TC_DXT5_ANGLE               = 33779_u32
    COMPRESSED_RGBA_S3TC_DXT5_EXT                 = 33779_u32
    COMPRESSED_RGB_FXT1_3DFX                      = 34480_u32
    COMPRESSED_RGBA_FXT1_3DFX                     = 34481_u32
    ATC_RGBA_INTERPOLATED_ALPHA_AMD               = 34798_u32
    TYPE_3DC_X_AMD                                = 34809_u32
    TYPE_3DC_XY_AMD                               = 34810_u32
    RGBA32F                                       = 34836_u32
    RGBA32F_ARB                                   = 34836_u32
    RGBA32F_EXT                                   = 34836_u32
    RGB32F                                        = 34837_u32
    RGB32F_ARB                                    = 34837_u32
    RGB32F_EXT                                    = 34837_u32
    RGBA16F                                       = 34842_u32
    RGBA16F_ARB                                   = 34842_u32
    RGBA16F_EXT                                   = 34842_u32
    RGB16F                                        = 34843_u32
    RGB16F_ARB                                    = 34843_u32
    RGB16F_EXT                                    = 34843_u32
    ETC1_SRGB8_NV                                 = 35054_u32
    DEPTH24_STENCIL8                              = 35056_u32
    DEPTH24_STENCIL8_EXT                          = 35056_u32
    DEPTH24_STENCIL8_OES                          = 35056_u32
    COMPRESSED_SRGB_PVRTC_2BPPV1_EXT              = 35412_u32
    COMPRESSED_SRGB_PVRTC_4BPPV1_EXT              = 35413_u32
    COMPRESSED_SRGB_ALPHA_PVRTC_2BPPV1_EXT        = 35414_u32
    COMPRESSED_SRGB_ALPHA_PVRTC_4BPPV1_EXT        = 35415_u32
    COMPRESSED_RGB_PVRTC_4BPPV1_IMG               = 35840_u32
    COMPRESSED_RGB_PVRTC_2BPPV1_IMG               = 35841_u32
    COMPRESSED_RGBA_PVRTC_4BPPV1_IMG              = 35842_u32
    COMPRESSED_RGBA_PVRTC_2BPPV1_IMG              = 35843_u32
    R11F_G11F_B10F                                = 35898_u32
    R11F_G11F_B10F_APPLE                          = 35898_u32
    R11F_G11F_B10F_EXT                            = 35898_u32
    RGB9_E5                                       = 35901_u32
    RGB9_E5_APPLE                                 = 35901_u32
    RGB9_E5_EXT                                   = 35901_u32
    SRGB8                                         = 35905_u32
    SRGB8_EXT                                     = 35905_u32
    SRGB8_NV                                      = 35905_u32
    SRGB8_ALPHA8                                  = 35907_u32
    SRGB8_ALPHA8_EXT                              = 35907_u32
    COMPRESSED_SRGB_S3TC_DXT1_EXT                 = 35916_u32
    COMPRESSED_SRGB_S3TC_DXT1_NV                  = 35916_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT1_EXT           = 35917_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT1_NV            = 35917_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT3_EXT           = 35918_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT3_NV            = 35918_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT5_EXT           = 35919_u32
    COMPRESSED_SRGB_ALPHA_S3TC_DXT5_NV            = 35919_u32
    COMPRESSED_LUMINANCE_LATC1_EXT                = 35952_u32
    COMPRESSED_SIGNED_LUMINANCE_LATC1_EXT         = 35953_u32
    COMPRESSED_LUMINANCE_ALPHA_LATC2_EXT          = 35954_u32
    COMPRESSED_SIGNED_LUMINANCE_ALPHA_LATC2_EXT   = 35955_u32
    ATC_RGB_AMD                                   = 35986_u32
    ATC_RGBA_EXPLICIT_ALPHA_AMD                   = 35987_u32
    DEPTH_COMPONENT32F                            = 36012_u32
    DEPTH32F_STENCIL8                             = 36013_u32
    STENCIL_INDEX1                                = 36166_u32
    STENCIL_INDEX1_EXT                            = 36166_u32
    STENCIL_INDEX1_OES                            = 36166_u32
    STENCIL_INDEX4                                = 36167_u32
    STENCIL_INDEX4_EXT                            = 36167_u32
    STENCIL_INDEX4_OES                            = 36167_u32
    STENCIL_INDEX8                                = 36168_u32
    STENCIL_INDEX8_EXT                            = 36168_u32
    STENCIL_INDEX8_OES                            = 36168_u32
    STENCIL_INDEX16                               = 36169_u32
    STENCIL_INDEX16_EXT                           = 36169_u32
    RGB565_OES                                    = 36194_u32
    RGB565                                        = 36194_u32
    ETC1_RGB8_OES                                 = 36196_u32
    RGBA32UI                                      = 36208_u32
    RGBA32UI_EXT                                  = 36208_u32
    RGB32UI                                       = 36209_u32
    RGB32UI_EXT                                   = 36209_u32
    ALPHA32UI_EXT                                 = 36210_u32
    INTENSITY32UI_EXT                             = 36211_u32
    LUMINANCE32UI_EXT                             = 36212_u32
    LUMINANCE_ALPHA32UI_EXT                       = 36213_u32
    RGBA16UI                                      = 36214_u32
    RGBA16UI_EXT                                  = 36214_u32
    RGB16UI                                       = 36215_u32
    RGB16UI_EXT                                   = 36215_u32
    ALPHA16UI_EXT                                 = 36216_u32
    INTENSITY16UI_EXT                             = 36217_u32
    LUMINANCE16UI_EXT                             = 36218_u32
    LUMINANCE_ALPHA16UI_EXT                       = 36219_u32
    RGBA8UI                                       = 36220_u32
    RGBA8UI_EXT                                   = 36220_u32
    RGB8UI                                        = 36221_u32
    RGB8UI_EXT                                    = 36221_u32
    ALPHA8UI_EXT                                  = 36222_u32
    INTENSITY8UI_EXT                              = 36223_u32
    LUMINANCE8UI_EXT                              = 36224_u32
    LUMINANCE_ALPHA8UI_EXT                        = 36225_u32
    RGBA32I                                       = 36226_u32
    RGBA32I_EXT                                   = 36226_u32
    RGB32I                                        = 36227_u32
    RGB32I_EXT                                    = 36227_u32
    ALPHA32I_EXT                                  = 36228_u32
    INTENSITY32I_EXT                              = 36229_u32
    LUMINANCE32I_EXT                              = 36230_u32
    LUMINANCE_ALPHA32I_EXT                        = 36231_u32
    RGBA16I                                       = 36232_u32
    RGBA16I_EXT                                   = 36232_u32
    RGB16I                                        = 36233_u32
    RGB16I_EXT                                    = 36233_u32
    ALPHA16I_EXT                                  = 36234_u32
    INTENSITY16I_EXT                              = 36235_u32
    LUMINANCE16I_EXT                              = 36236_u32
    LUMINANCE_ALPHA16I_EXT                        = 36237_u32
    RGBA8I                                        = 36238_u32
    RGBA8I_EXT                                    = 36238_u32
    RGB8I                                         = 36239_u32
    RGB8I_EXT                                     = 36239_u32
    ALPHA8I_EXT                                   = 36240_u32
    INTENSITY8I_EXT                               = 36241_u32
    LUMINANCE8I_EXT                               = 36242_u32
    LUMINANCE_ALPHA8I_EXT                         = 36243_u32
    DEPTH_COMPONENT32F_NV                         = 36267_u32
    DEPTH32F_STENCIL8_NV                          = 36268_u32
    COMPRESSED_RED_RGTC1                          = 36283_u32
    COMPRESSED_RED_RGTC1_EXT                      = 36283_u32
    COMPRESSED_SIGNED_RED_RGTC1                   = 36284_u32
    COMPRESSED_SIGNED_RED_RGTC1_EXT               = 36284_u32
    COMPRESSED_RED_GREEN_RGTC2_EXT                = 36285_u32
    COMPRESSED_RG_RGTC2                           = 36285_u32
    COMPRESSED_SIGNED_RED_GREEN_RGTC2_EXT         = 36286_u32
    COMPRESSED_SIGNED_RG_RGTC2                    = 36286_u32
    COMPRESSED_RGBA_BPTC_UNORM                    = 36492_u32
    COMPRESSED_RGBA_BPTC_UNORM_ARB                = 36492_u32
    COMPRESSED_RGBA_BPTC_UNORM_EXT                = 36492_u32
    COMPRESSED_SRGB_ALPHA_BPTC_UNORM              = 36493_u32
    COMPRESSED_SRGB_ALPHA_BPTC_UNORM_ARB          = 36493_u32
    COMPRESSED_SRGB_ALPHA_BPTC_UNORM_EXT          = 36493_u32
    COMPRESSED_RGB_BPTC_SIGNED_FLOAT              = 36494_u32
    COMPRESSED_RGB_BPTC_SIGNED_FLOAT_ARB          = 36494_u32
    COMPRESSED_RGB_BPTC_SIGNED_FLOAT_EXT          = 36494_u32
    COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT            = 36495_u32
    COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_ARB        = 36495_u32
    COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_EXT        = 36495_u32
    R8_SNORM                                      = 36756_u32
    RG8_SNORM                                     = 36757_u32
    RGB8_SNORM                                    = 36758_u32
    RGBA8_SNORM                                   = 36759_u32
    R16_SNORM                                     = 36760_u32
    R16_SNORM_EXT                                 = 36760_u32
    RG16_SNORM                                    = 36761_u32
    RG16_SNORM_EXT                                = 36761_u32
    RGB16_SNORM                                   = 36762_u32
    RGB16_SNORM_EXT                               = 36762_u32
    RGBA16_SNORM                                  = 36763_u32
    RGBA16_SNORM_EXT                              = 36763_u32
    RGB10_A2UI                                    = 36975_u32
    COMPRESSED_RGBA_PVRTC_2BPPV2_IMG              = 37175_u32
    COMPRESSED_RGBA_PVRTC_4BPPV2_IMG              = 37176_u32
    COMPRESSED_R11_EAC                            = 37488_u32
    COMPRESSED_R11_EAC_OES                        = 37488_u32
    COMPRESSED_SIGNED_R11_EAC                     = 37489_u32
    COMPRESSED_SIGNED_R11_EAC_OES                 = 37489_u32
    COMPRESSED_RG11_EAC                           = 37490_u32
    COMPRESSED_RG11_EAC_OES                       = 37490_u32
    COMPRESSED_SIGNED_RG11_EAC                    = 37491_u32
    COMPRESSED_SIGNED_RG11_EAC_OES                = 37491_u32
    COMPRESSED_RGB8_ETC2                          = 37492_u32
    COMPRESSED_RGB8_ETC2_OES                      = 37492_u32
    COMPRESSED_SRGB8_ETC2                         = 37493_u32
    COMPRESSED_SRGB8_ETC2_OES                     = 37493_u32
    COMPRESSED_RGB8_PUNCHTHROUGH_ALPHA1_ETC2      = 37494_u32
    COMPRESSED_RGB8_PUNCHTHROUGH_ALPHA1_ETC2_OES  = 37494_u32
    COMPRESSED_SRGB8_PUNCHTHROUGH_ALPHA1_ETC2     = 37495_u32
    COMPRESSED_SRGB8_PUNCHTHROUGH_ALPHA1_ETC2_OES = 37495_u32
    COMPRESSED_RGBA8_ETC2_EAC                     = 37496_u32
    COMPRESSED_RGBA8_ETC2_EAC_OES                 = 37496_u32
    COMPRESSED_SRGB8_ALPHA8_ETC2_EAC              = 37497_u32
    COMPRESSED_SRGB8_ALPHA8_ETC2_EAC_OES          = 37497_u32
    COMPRESSED_RGBA_ASTC_4x4                      = 37808_u32
    COMPRESSED_RGBA_ASTC_4x4_KHR                  = 37808_u32
    COMPRESSED_RGBA_ASTC_5x4                      = 37809_u32
    COMPRESSED_RGBA_ASTC_5x4_KHR                  = 37809_u32
    COMPRESSED_RGBA_ASTC_5x5                      = 37810_u32
    COMPRESSED_RGBA_ASTC_5x5_KHR                  = 37810_u32
    COMPRESSED_RGBA_ASTC_6x5                      = 37811_u32
    COMPRESSED_RGBA_ASTC_6x5_KHR                  = 37811_u32
    COMPRESSED_RGBA_ASTC_6x6                      = 37812_u32
    COMPRESSED_RGBA_ASTC_6x6_KHR                  = 37812_u32
    COMPRESSED_RGBA_ASTC_8x5                      = 37813_u32
    COMPRESSED_RGBA_ASTC_8x5_KHR                  = 37813_u32
    COMPRESSED_RGBA_ASTC_8x6                      = 37814_u32
    COMPRESSED_RGBA_ASTC_8x6_KHR                  = 37814_u32
    COMPRESSED_RGBA_ASTC_8x8                      = 37815_u32
    COMPRESSED_RGBA_ASTC_8x8_KHR                  = 37815_u32
    COMPRESSED_RGBA_ASTC_10x5                     = 37816_u32
    COMPRESSED_RGBA_ASTC_10x5_KHR                 = 37816_u32
    COMPRESSED_RGBA_ASTC_10x6                     = 37817_u32
    COMPRESSED_RGBA_ASTC_10x6_KHR                 = 37817_u32
    COMPRESSED_RGBA_ASTC_10x8                     = 37818_u32
    COMPRESSED_RGBA_ASTC_10x8_KHR                 = 37818_u32
    COMPRESSED_RGBA_ASTC_10x10                    = 37819_u32
    COMPRESSED_RGBA_ASTC_10x10_KHR                = 37819_u32
    COMPRESSED_RGBA_ASTC_12x10                    = 37820_u32
    COMPRESSED_RGBA_ASTC_12x10_KHR                = 37820_u32
    COMPRESSED_RGBA_ASTC_12x12                    = 37821_u32
    COMPRESSED_RGBA_ASTC_12x12_KHR                = 37821_u32
    COMPRESSED_RGBA_ASTC_3x3x3_OES                = 37824_u32
    COMPRESSED_RGBA_ASTC_4x3x3_OES                = 37825_u32
    COMPRESSED_RGBA_ASTC_4x4x3_OES                = 37826_u32
    COMPRESSED_RGBA_ASTC_4x4x4_OES                = 37827_u32
    COMPRESSED_RGBA_ASTC_5x4x4_OES                = 37828_u32
    COMPRESSED_RGBA_ASTC_5x5x4_OES                = 37829_u32
    COMPRESSED_RGBA_ASTC_5x5x5_OES                = 37830_u32
    COMPRESSED_RGBA_ASTC_6x5x5_OES                = 37831_u32
    COMPRESSED_RGBA_ASTC_6x6x5_OES                = 37832_u32
    COMPRESSED_RGBA_ASTC_6x6x6_OES                = 37833_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_4x4              = 37840_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_4x4_KHR          = 37840_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x4              = 37841_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x4_KHR          = 37841_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x5              = 37842_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x5_KHR          = 37842_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x5              = 37843_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x5_KHR          = 37843_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x6              = 37844_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x6_KHR          = 37844_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x5              = 37845_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x5_KHR          = 37845_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x6              = 37846_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x6_KHR          = 37846_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x8              = 37847_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_8x8_KHR          = 37847_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x5             = 37848_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x5_KHR         = 37848_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x6             = 37849_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x6_KHR         = 37849_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x8             = 37850_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x8_KHR         = 37850_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x10            = 37851_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_10x10_KHR        = 37851_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_12x10            = 37852_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_12x10_KHR        = 37852_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_12x12            = 37853_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_12x12_KHR        = 37853_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_3x3x3_OES        = 37856_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_4x3x3_OES        = 37857_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_4x4x3_OES        = 37858_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_4x4x4_OES        = 37859_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x4x4_OES        = 37860_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x5x4_OES        = 37861_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_5x5x5_OES        = 37862_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x5x5_OES        = 37863_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x6x5_OES        = 37864_u32
    COMPRESSED_SRGB8_ALPHA8_ASTC_6x6x6_OES        = 37865_u32
    COMPRESSED_SRGB_ALPHA_PVRTC_2BPPV2_IMG        = 37872_u32
    COMPRESSED_SRGB_ALPHA_PVRTC_4BPPV2_IMG        = 37873_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum InterleavedArrayFormat : UInt32
    V2F             = 10784_u32
    V3F             = 10785_u32
    C4UB_V2F        = 10786_u32
    C4UB_V3F        = 10787_u32
    C3F_V3F         = 10788_u32
    N3F_V3F         = 10789_u32
    C4F_N3F_V3F     = 10790_u32
    T2F_V3F         = 10791_u32
    T4F_V4F         = 10792_u32
    T2F_C4UB_V3F    = 10793_u32
    T2F_C3F_V3F     = 10794_u32
    T2F_N3F_V3F     = 10795_u32
    T2F_C4F_N3F_V3F = 10796_u32
    T4F_C4F_N3F_V4F = 10797_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ClipPlaneName : UInt32
    CLIP_PLANE0    = 12288_u32
    CLIP_DISTANCE0 = 12288_u32
    CLIP_PLANE1    = 12289_u32
    CLIP_DISTANCE1 = 12289_u32
    CLIP_PLANE2    = 12290_u32
    CLIP_DISTANCE2 = 12290_u32
    CLIP_PLANE3    = 12291_u32
    CLIP_DISTANCE3 = 12291_u32
    CLIP_PLANE4    = 12292_u32
    CLIP_DISTANCE4 = 12292_u32
    CLIP_PLANE5    = 12293_u32
    CLIP_DISTANCE5 = 12293_u32
    CLIP_DISTANCE6 = 12294_u32
    CLIP_DISTANCE7 = 12295_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum LightName : UInt32
    LIGHT0               = 16384_u32
    LIGHT1               = 16385_u32
    LIGHT2               = 16386_u32
    LIGHT3               = 16387_u32
    LIGHT4               = 16388_u32
    LIGHT5               = 16389_u32
    LIGHT6               = 16390_u32
    LIGHT7               = 16391_u32
    FRAGMENT_LIGHT0_SGIX = 33804_u32
    FRAGMENT_LIGHT1_SGIX = 33805_u32
    FRAGMENT_LIGHT2_SGIX = 33806_u32
    FRAGMENT_LIGHT3_SGIX = 33807_u32
    FRAGMENT_LIGHT4_SGIX = 33808_u32
    FRAGMENT_LIGHT5_SGIX = 33809_u32
    FRAGMENT_LIGHT6_SGIX = 33810_u32
    FRAGMENT_LIGHT7_SGIX = 33811_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BlendEquationModeEXT : UInt32
    FUNC_ADD                  = 32774_u32
    FUNC_ADD_EXT              = 32774_u32
    MIN                       = 32775_u32
    MIN_EXT                   = 32775_u32
    MAX                       = 32776_u32
    MAX_EXT                   = 32776_u32
    FUNC_SUBTRACT             = 32778_u32
    FUNC_SUBTRACT_EXT         = 32778_u32
    FUNC_REVERSE_SUBTRACT     = 32779_u32
    FUNC_REVERSE_SUBTRACT_EXT = 32779_u32
    ALPHA_MIN_SGIX            = 33568_u32
    ALPHA_MAX_SGIX            = 33569_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ConvolutionTarget : UInt32
    CONVOLUTION_1D = 32784_u32
    CONVOLUTION_2D = 32785_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ConvolutionTargetEXT : UInt32
    CONVOLUTION_1D     = 32784_u32
    CONVOLUTION_1D_EXT = 32784_u32
    CONVOLUTION_2D     = 32785_u32
    CONVOLUTION_2D_EXT = 32785_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SeparableTarget : UInt32
    SEPARABLE_2D = 32786_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SeparableTargetEXT : UInt32
    SEPARABLE_2D     = 32786_u32
    SEPARABLE_2D_EXT = 32786_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ConvolutionParameter : UInt32
    CONVOLUTION_BORDER_MODE      = 32787_u32
    CONVOLUTION_BORDER_MODE_EXT  = 32787_u32
    CONVOLUTION_FILTER_SCALE     = 32788_u32
    CONVOLUTION_FILTER_SCALE_EXT = 32788_u32
    CONVOLUTION_FILTER_BIAS      = 32789_u32
    CONVOLUTION_FILTER_BIAS_EXT  = 32789_u32
    CONVOLUTION_FORMAT           = 32791_u32
    CONVOLUTION_FORMAT_EXT       = 32791_u32
    CONVOLUTION_WIDTH            = 32792_u32
    CONVOLUTION_WIDTH_EXT        = 32792_u32
    CONVOLUTION_HEIGHT           = 32793_u32
    CONVOLUTION_HEIGHT_EXT       = 32793_u32
    MAX_CONVOLUTION_WIDTH        = 32794_u32
    MAX_CONVOLUTION_WIDTH_EXT    = 32794_u32
    MAX_CONVOLUTION_HEIGHT       = 32795_u32
    MAX_CONVOLUTION_HEIGHT_EXT   = 32795_u32
    CONVOLUTION_BORDER_COLOR     = 33108_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ConvolutionBorderModeEXT : UInt32
    REDUCE     = 32790_u32
    REDUCE_EXT = 32790_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum HistogramTarget : UInt32
    HISTOGRAM       = 32804_u32
    PROXY_HISTOGRAM = 32805_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum HistogramTargetEXT : UInt32
    HISTOGRAM           = 32804_u32
    HISTOGRAM_EXT       = 32804_u32
    PROXY_HISTOGRAM     = 32805_u32
    PROXY_HISTOGRAM_EXT = 32805_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GetHistogramParameterPNameEXT : UInt32
    HISTOGRAM_WIDTH              = 32806_u32
    HISTOGRAM_WIDTH_EXT          = 32806_u32
    HISTOGRAM_FORMAT             = 32807_u32
    HISTOGRAM_FORMAT_EXT         = 32807_u32
    HISTOGRAM_RED_SIZE           = 32808_u32
    HISTOGRAM_RED_SIZE_EXT       = 32808_u32
    HISTOGRAM_GREEN_SIZE         = 32809_u32
    HISTOGRAM_GREEN_SIZE_EXT     = 32809_u32
    HISTOGRAM_BLUE_SIZE          = 32810_u32
    HISTOGRAM_BLUE_SIZE_EXT      = 32810_u32
    HISTOGRAM_ALPHA_SIZE         = 32811_u32
    HISTOGRAM_ALPHA_SIZE_EXT     = 32811_u32
    HISTOGRAM_LUMINANCE_SIZE     = 32812_u32
    HISTOGRAM_LUMINANCE_SIZE_EXT = 32812_u32
    HISTOGRAM_SINK               = 32813_u32
    HISTOGRAM_SINK_EXT           = 32813_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MinmaxTarget : UInt32
    MINMAX = 32814_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MinmaxTargetEXT : UInt32
    MINMAX     = 32814_u32
    MINMAX_EXT = 32814_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GetMinmaxParameterPNameEXT : UInt32
    MINMAX_FORMAT     = 32815_u32
    MINMAX_FORMAT_EXT = 32815_u32
    MINMAX_SINK       = 32816_u32
    MINMAX_SINK_EXT   = 32816_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SamplePatternSGIS : UInt32
    TYPE_1PASS_EXT    = 32929_u32
    TYPE_1PASS_SGIS   = 32929_u32
    TYPE_2PASS_0_EXT  = 32930_u32
    TYPE_2PASS_0_SGIS = 32930_u32
    TYPE_2PASS_1_EXT  = 32931_u32
    TYPE_2PASS_1_SGIS = 32931_u32
    TYPE_4PASS_0_EXT  = 32932_u32
    TYPE_4PASS_0_SGIS = 32932_u32
    TYPE_4PASS_1_EXT  = 32933_u32
    TYPE_4PASS_1_SGIS = 32933_u32
    TYPE_4PASS_2_EXT  = 32934_u32
    TYPE_4PASS_2_SGIS = 32934_u32
    TYPE_4PASS_3_EXT  = 32935_u32
    TYPE_4PASS_3_SGIS = 32935_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SamplePatternEXT : UInt32
    TYPE_1PASS_EXT   = 32929_u32
    TYPE_2PASS_0_EXT = 32930_u32
    TYPE_2PASS_1_EXT = 32931_u32
    TYPE_4PASS_0_EXT = 32932_u32
    TYPE_4PASS_1_EXT = 32933_u32
    TYPE_4PASS_2_EXT = 32934_u32
    TYPE_4PASS_3_EXT = 32935_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum InternalFormatPName : UInt32
    SAMPLES                                 = 32937_u32
    GENERATE_MIPMAP                         = 33169_u32
    INTERNALFORMAT_SUPPORTED                = 33391_u32
    INTERNALFORMAT_PREFERRED                = 33392_u32
    INTERNALFORMAT_RED_SIZE                 = 33393_u32
    INTERNALFORMAT_GREEN_SIZE               = 33394_u32
    INTERNALFORMAT_BLUE_SIZE                = 33395_u32
    INTERNALFORMAT_ALPHA_SIZE               = 33396_u32
    INTERNALFORMAT_DEPTH_SIZE               = 33397_u32
    INTERNALFORMAT_STENCIL_SIZE             = 33398_u32
    INTERNALFORMAT_SHARED_SIZE              = 33399_u32
    INTERNALFORMAT_RED_TYPE                 = 33400_u32
    INTERNALFORMAT_GREEN_TYPE               = 33401_u32
    INTERNALFORMAT_BLUE_TYPE                = 33402_u32
    INTERNALFORMAT_ALPHA_TYPE               = 33403_u32
    INTERNALFORMAT_DEPTH_TYPE               = 33404_u32
    INTERNALFORMAT_STENCIL_TYPE             = 33405_u32
    MAX_WIDTH                               = 33406_u32
    MAX_HEIGHT                              = 33407_u32
    MAX_DEPTH                               = 33408_u32
    MAX_LAYERS                              = 33409_u32
    COLOR_COMPONENTS                        = 33411_u32
    COLOR_RENDERABLE                        = 33414_u32
    DEPTH_RENDERABLE                        = 33415_u32
    STENCIL_RENDERABLE                      = 33416_u32
    FRAMEBUFFER_RENDERABLE                  = 33417_u32
    FRAMEBUFFER_RENDERABLE_LAYERED          = 33418_u32
    FRAMEBUFFER_BLEND                       = 33419_u32
    READ_PIXELS                             = 33420_u32
    READ_PIXELS_FORMAT                      = 33421_u32
    READ_PIXELS_TYPE                        = 33422_u32
    TEXTURE_IMAGE_FORMAT                    = 33423_u32
    TEXTURE_IMAGE_TYPE                      = 33424_u32
    GET_TEXTURE_IMAGE_FORMAT                = 33425_u32
    GET_TEXTURE_IMAGE_TYPE                  = 33426_u32
    MIPMAP                                  = 33427_u32
    AUTO_GENERATE_MIPMAP                    = 33429_u32
    COLOR_ENCODING                          = 33430_u32
    SRGB_READ                               = 33431_u32
    SRGB_WRITE                              = 33432_u32
    FILTER                                  = 33434_u32
    VERTEX_TEXTURE                          = 33435_u32
    TESS_CONTROL_TEXTURE                    = 33436_u32
    TESS_EVALUATION_TEXTURE                 = 33437_u32
    GEOMETRY_TEXTURE                        = 33438_u32
    FRAGMENT_TEXTURE                        = 33439_u32
    COMPUTE_TEXTURE                         = 33440_u32
    TEXTURE_SHADOW                          = 33441_u32
    TEXTURE_GATHER                          = 33442_u32
    TEXTURE_GATHER_SHADOW                   = 33443_u32
    SHADER_IMAGE_LOAD                       = 33444_u32
    SHADER_IMAGE_STORE                      = 33445_u32
    SHADER_IMAGE_ATOMIC                     = 33446_u32
    IMAGE_TEXEL_SIZE                        = 33447_u32
    IMAGE_COMPATIBILITY_CLASS               = 33448_u32
    IMAGE_PIXEL_FORMAT                      = 33449_u32
    IMAGE_PIXEL_TYPE                        = 33450_u32
    SIMULTANEOUS_TEXTURE_AND_DEPTH_TEST     = 33452_u32
    SIMULTANEOUS_TEXTURE_AND_STENCIL_TEST   = 33453_u32
    SIMULTANEOUS_TEXTURE_AND_DEPTH_WRITE    = 33454_u32
    SIMULTANEOUS_TEXTURE_AND_STENCIL_WRITE  = 33455_u32
    TEXTURE_COMPRESSED_BLOCK_WIDTH          = 33457_u32
    TEXTURE_COMPRESSED_BLOCK_HEIGHT         = 33458_u32
    TEXTURE_COMPRESSED_BLOCK_SIZE           = 33459_u32
    CLEAR_BUFFER                            = 33460_u32
    TEXTURE_VIEW                            = 33461_u32
    VIEW_COMPATIBILITY_CLASS                = 33462_u32
    TEXTURE_COMPRESSED                      = 34465_u32
    NUM_SURFACE_COMPRESSION_FIXED_RATES_EXT = 36718_u32
    IMAGE_FORMAT_COMPATIBILITY_TYPE         = 37063_u32
    CLEAR_TEXTURE                           = 37733_u32
    NUM_SAMPLE_COUNTS                       = 37760_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ColorTableTargetSGI : UInt32
    TEXTURE_COLOR_TABLE_SGI                 = 32956_u32
    PROXY_TEXTURE_COLOR_TABLE_SGI           = 32957_u32
    COLOR_TABLE                             = 32976_u32
    COLOR_TABLE_SGI                         = 32976_u32
    POST_CONVOLUTION_COLOR_TABLE            = 32977_u32
    POST_CONVOLUTION_COLOR_TABLE_SGI        = 32977_u32
    POST_COLOR_MATRIX_COLOR_TABLE           = 32978_u32
    POST_COLOR_MATRIX_COLOR_TABLE_SGI       = 32978_u32
    PROXY_COLOR_TABLE                       = 32979_u32
    PROXY_COLOR_TABLE_SGI                   = 32979_u32
    PROXY_POST_CONVOLUTION_COLOR_TABLE      = 32980_u32
    PROXY_POST_CONVOLUTION_COLOR_TABLE_SGI  = 32980_u32
    PROXY_POST_COLOR_MATRIX_COLOR_TABLE     = 32981_u32
    PROXY_POST_COLOR_MATRIX_COLOR_TABLE_SGI = 32981_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ColorTableTarget : UInt32
    COLOR_TABLE                         = 32976_u32
    POST_CONVOLUTION_COLOR_TABLE        = 32977_u32
    POST_COLOR_MATRIX_COLOR_TABLE       = 32978_u32
    PROXY_COLOR_TABLE                   = 32979_u32
    PROXY_POST_CONVOLUTION_COLOR_TABLE  = 32980_u32
    PROXY_POST_COLOR_MATRIX_COLOR_TABLE = 32981_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ColorTableParameterPName : UInt32
    COLOR_TABLE_SCALE              = 32982_u32
    COLOR_TABLE_SCALE_SGI          = 32982_u32
    COLOR_TABLE_BIAS               = 32983_u32
    COLOR_TABLE_BIAS_SGI           = 32983_u32
    COLOR_TABLE_FORMAT             = 32984_u32
    COLOR_TABLE_FORMAT_SGI         = 32984_u32
    COLOR_TABLE_WIDTH              = 32985_u32
    COLOR_TABLE_WIDTH_SGI          = 32985_u32
    COLOR_TABLE_RED_SIZE           = 32986_u32
    COLOR_TABLE_RED_SIZE_SGI       = 32986_u32
    COLOR_TABLE_GREEN_SIZE         = 32987_u32
    COLOR_TABLE_GREEN_SIZE_SGI     = 32987_u32
    COLOR_TABLE_BLUE_SIZE          = 32988_u32
    COLOR_TABLE_BLUE_SIZE_SGI      = 32988_u32
    COLOR_TABLE_ALPHA_SIZE         = 32989_u32
    COLOR_TABLE_ALPHA_SIZE_SGI     = 32989_u32
    COLOR_TABLE_LUMINANCE_SIZE     = 32990_u32
    COLOR_TABLE_LUMINANCE_SIZE_SGI = 32990_u32
    COLOR_TABLE_INTENSITY_SIZE     = 32991_u32
    COLOR_TABLE_INTENSITY_SIZE_SGI = 32991_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BufferTargetARB : UInt32
    PARAMETER_BUFFER          = 33006_u32
    ARRAY_BUFFER              = 34962_u32
    ELEMENT_ARRAY_BUFFER      = 34963_u32
    PIXEL_PACK_BUFFER         = 35051_u32
    PIXEL_UNPACK_BUFFER       = 35052_u32
    UNIFORM_BUFFER            = 35345_u32
    TEXTURE_BUFFER            = 35882_u32
    TRANSFORM_FEEDBACK_BUFFER = 35982_u32
    COPY_READ_BUFFER          = 36662_u32
    COPY_WRITE_BUFFER         = 36663_u32
    DRAW_INDIRECT_BUFFER      = 36671_u32
    SHADER_STORAGE_BUFFER     = 37074_u32
    DISPATCH_INDIRECT_BUFFER  = 37102_u32
    QUERY_BUFFER              = 37266_u32
    ATOMIC_COUNTER_BUFFER     = 37568_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PointParameterNameARB : UInt32
    POINT_SIZE_MIN                 = 33062_u32
    POINT_SIZE_MIN_ARB             = 33062_u32
    POINT_SIZE_MIN_EXT             = 33062_u32
    POINT_SIZE_MIN_SGIS            = 33062_u32
    POINT_SIZE_MAX                 = 33063_u32
    POINT_SIZE_MAX_ARB             = 33063_u32
    POINT_SIZE_MAX_EXT             = 33063_u32
    POINT_SIZE_MAX_SGIS            = 33063_u32
    POINT_FADE_THRESHOLD_SIZE      = 33064_u32
    POINT_FADE_THRESHOLD_SIZE_ARB  = 33064_u32
    POINT_FADE_THRESHOLD_SIZE_EXT  = 33064_u32
    POINT_FADE_THRESHOLD_SIZE_SGIS = 33064_u32
    DISTANCE_ATTENUATION_EXT       = 33065_u32
    DISTANCE_ATTENUATION_SGIS      = 33065_u32
    POINT_DISTANCE_ATTENUATION     = 33065_u32
    POINT_DISTANCE_ATTENUATION_ARB = 33065_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureFilterSGIS : UInt32
    FILTER4_SGIS = 33094_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SpriteParameterNameSGIX : UInt32
    SPRITE_MODE_SGIX = 33097_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SpriteModeSGIX : UInt32
    SPRITE_AXIAL_SGIX          = 33100_u32
    SPRITE_OBJECT_ALIGNED_SGIX = 33101_u32
    SPRITE_EYE_ALIGNED_SGIX    = 33102_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ImageTransformPNameHP : UInt32
    IMAGE_SCALE_X_HP         = 33109_u32
    IMAGE_SCALE_Y_HP         = 33110_u32
    IMAGE_TRANSLATE_X_HP     = 33111_u32
    IMAGE_TRANSLATE_Y_HP     = 33112_u32
    IMAGE_ROTATE_ANGLE_HP    = 33113_u32
    IMAGE_ROTATE_ORIGIN_X_HP = 33114_u32
    IMAGE_ROTATE_ORIGIN_Y_HP = 33115_u32
    IMAGE_MAG_FILTER_HP      = 33116_u32
    IMAGE_MIN_FILTER_HP      = 33117_u32
    IMAGE_CUBIC_WEIGHT_HP    = 33118_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ImageTransformTargetHP : UInt32
    IMAGE_TRANSFORM_2D_HP = 33121_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ListParameterName : UInt32
    LIST_PRIORITY_SGIX = 33154_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FfdTargetSGIX : UInt32
    GEOMETRY_DEFORMATION_SGIX = 33172_u32
    TEXTURE_DEFORMATION_SGIX  = 33173_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CullParameterEXT : UInt32
    CULL_VERTEX_EYE_POSITION_EXT    = 33195_u32
    CULL_VERTEX_OBJECT_POSITION_EXT = 33196_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum LightModelColorControl : UInt32
    SINGLE_COLOR                = 33273_u32
    SINGLE_COLOR_EXT            = 33273_u32
    SEPARATE_SPECULAR_COLOR     = 33274_u32
    SEPARATE_SPECULAR_COLOR_EXT = 33274_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ProgramTarget : UInt32
    TEXT_FRAGMENT_SHADER_ATI   = 33280_u32
    VERTEX_PROGRAM_ARB         = 34336_u32
    FRAGMENT_PROGRAM_ARB       = 34820_u32
    TESS_CONTROL_PROGRAM_NV    = 35102_u32
    TESS_EVALUATION_PROGRAM_NV = 35103_u32
    GEOMETRY_PROGRAM_NV        = 35878_u32
    COMPUTE_PROGRAM_NV         = 37115_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FramebufferAttachmentParameterName : UInt32
    FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING              = 33296_u32
    FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING_EXT          = 33296_u32
    FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE              = 33297_u32
    FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE_EXT          = 33297_u32
    FRAMEBUFFER_ATTACHMENT_RED_SIZE                    = 33298_u32
    FRAMEBUFFER_ATTACHMENT_GREEN_SIZE                  = 33299_u32
    FRAMEBUFFER_ATTACHMENT_BLUE_SIZE                   = 33300_u32
    FRAMEBUFFER_ATTACHMENT_ALPHA_SIZE                  = 33301_u32
    FRAMEBUFFER_ATTACHMENT_DEPTH_SIZE                  = 33302_u32
    FRAMEBUFFER_ATTACHMENT_STENCIL_SIZE                = 33303_u32
    FRAMEBUFFER_ATTACHMENT_OBJECT_TYPE                 = 36048_u32
    FRAMEBUFFER_ATTACHMENT_OBJECT_TYPE_EXT             = 36048_u32
    FRAMEBUFFER_ATTACHMENT_OBJECT_TYPE_OES             = 36048_u32
    FRAMEBUFFER_ATTACHMENT_OBJECT_NAME                 = 36049_u32
    FRAMEBUFFER_ATTACHMENT_OBJECT_NAME_EXT             = 36049_u32
    FRAMEBUFFER_ATTACHMENT_OBJECT_NAME_OES             = 36049_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_LEVEL               = 36050_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_LEVEL_EXT           = 36050_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_LEVEL_OES           = 36050_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_CUBE_MAP_FACE       = 36051_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_CUBE_MAP_FACE_EXT   = 36051_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_CUBE_MAP_FACE_OES   = 36051_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_3D_ZOFFSET_EXT      = 36052_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_3D_ZOFFSET_OES      = 36052_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_LAYER               = 36052_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_LAYER_EXT           = 36052_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_SAMPLES_EXT         = 36204_u32
    FRAMEBUFFER_ATTACHMENT_LAYERED                     = 36263_u32
    FRAMEBUFFER_ATTACHMENT_LAYERED_ARB                 = 36263_u32
    FRAMEBUFFER_ATTACHMENT_LAYERED_EXT                 = 36263_u32
    FRAMEBUFFER_ATTACHMENT_LAYERED_OES                 = 36263_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_SCALE_IMG           = 37183_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_NUM_VIEWS_OVR       = 38448_u32
    FRAMEBUFFER_ATTACHMENT_TEXTURE_BASE_VIEW_INDEX_OVR = 38450_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FramebufferStatus : UInt32
    FRAMEBUFFER_UNDEFINED                     = 33305_u32
    FRAMEBUFFER_COMPLETE                      = 36053_u32
    FRAMEBUFFER_INCOMPLETE_ATTACHMENT         = 36054_u32
    FRAMEBUFFER_INCOMPLETE_MISSING_ATTACHMENT = 36055_u32
    FRAMEBUFFER_INCOMPLETE_DRAW_BUFFER        = 36059_u32
    FRAMEBUFFER_INCOMPLETE_READ_BUFFER        = 36060_u32
    FRAMEBUFFER_UNSUPPORTED                   = 36061_u32
    FRAMEBUFFER_INCOMPLETE_MULTISAMPLE        = 36182_u32
    FRAMEBUFFER_INCOMPLETE_LAYER_TARGETS      = 36264_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FramebufferAttachment : UInt32
    DEPTH_STENCIL_ATTACHMENT    = 33306_u32
    COLOR_ATTACHMENT0           = 36064_u32
    COLOR_ATTACHMENT1           = 36065_u32
    COLOR_ATTACHMENT2           = 36066_u32
    COLOR_ATTACHMENT3           = 36067_u32
    COLOR_ATTACHMENT4           = 36068_u32
    COLOR_ATTACHMENT5           = 36069_u32
    COLOR_ATTACHMENT6           = 36070_u32
    COLOR_ATTACHMENT7           = 36071_u32
    COLOR_ATTACHMENT8           = 36072_u32
    COLOR_ATTACHMENT9           = 36073_u32
    COLOR_ATTACHMENT10          = 36074_u32
    COLOR_ATTACHMENT11          = 36075_u32
    COLOR_ATTACHMENT12          = 36076_u32
    COLOR_ATTACHMENT13          = 36077_u32
    COLOR_ATTACHMENT14          = 36078_u32
    COLOR_ATTACHMENT15          = 36079_u32
    COLOR_ATTACHMENT16          = 36080_u32
    COLOR_ATTACHMENT17          = 36081_u32
    COLOR_ATTACHMENT18          = 36082_u32
    COLOR_ATTACHMENT19          = 36083_u32
    COLOR_ATTACHMENT20          = 36084_u32
    COLOR_ATTACHMENT21          = 36085_u32
    COLOR_ATTACHMENT22          = 36086_u32
    COLOR_ATTACHMENT23          = 36087_u32
    COLOR_ATTACHMENT24          = 36088_u32
    COLOR_ATTACHMENT25          = 36089_u32
    COLOR_ATTACHMENT26          = 36090_u32
    COLOR_ATTACHMENT27          = 36091_u32
    COLOR_ATTACHMENT28          = 36092_u32
    COLOR_ATTACHMENT29          = 36093_u32
    COLOR_ATTACHMENT30          = 36094_u32
    COLOR_ATTACHMENT31          = 36095_u32
    DEPTH_ATTACHMENT            = 36096_u32
    STENCIL_ATTACHMENT          = 36128_u32
    SHADING_RATE_ATTACHMENT_EXT = 38609_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BufferPNameARB : UInt32
    BUFFER_IMMUTABLE_STORAGE        = 33311_u32
    BUFFER_STORAGE_FLAGS            = 33312_u32
    BUFFER_SIZE                     = 34660_u32
    BUFFER_SIZE_ARB                 = 34660_u32
    BUFFER_USAGE                    = 34661_u32
    BUFFER_USAGE_ARB                = 34661_u32
    BUFFER_ACCESS                   = 35003_u32
    BUFFER_ACCESS_ARB               = 35003_u32
    BUFFER_MAPPED                   = 35004_u32
    BUFFER_MAPPED_ARB               = 35004_u32
    BUFFER_ACCESS_FLAGS             = 37151_u32
    BUFFER_MAP_LENGTH               = 37152_u32
    BUFFER_MAP_OFFSET               = 37153_u32
    BUFFER_CLIENT_POINTER_SIZE_MESA = 38800_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ProgramParameterPName : UInt32
    PROGRAM_BINARY_RETRIEVABLE_HINT = 33367_u32
    PROGRAM_SEPARABLE               = 33368_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PipelineParameterName : UInt32
    ACTIVE_PROGRAM         = 33369_u32
    FRAGMENT_SHADER        = 35632_u32
    VERTEX_SHADER          = 35633_u32
    INFO_LOG_LENGTH        = 35716_u32
    GEOMETRY_SHADER        = 36313_u32
    TESS_EVALUATION_SHADER = 36487_u32
    TESS_CONTROL_SHADER    = 36488_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ProgramPropertyARB : UInt32
    COMPUTE_WORK_GROUP_SIZE               = 33383_u32
    PROGRAM_BINARY_LENGTH                 = 34625_u32
    GEOMETRY_VERTICES_OUT                 = 35094_u32
    GEOMETRY_INPUT_TYPE                   = 35095_u32
    GEOMETRY_OUTPUT_TYPE                  = 35096_u32
    ACTIVE_UNIFORM_BLOCK_MAX_NAME_LENGTH  = 35381_u32
    ACTIVE_UNIFORM_BLOCKS                 = 35382_u32
    DELETE_STATUS                         = 35712_u32
    LINK_STATUS                           = 35714_u32
    VALIDATE_STATUS                       = 35715_u32
    INFO_LOG_LENGTH                       = 35716_u32
    ATTACHED_SHADERS                      = 35717_u32
    ACTIVE_UNIFORMS                       = 35718_u32
    ACTIVE_UNIFORM_MAX_LENGTH             = 35719_u32
    ACTIVE_ATTRIBUTES                     = 35721_u32
    ACTIVE_ATTRIBUTE_MAX_LENGTH           = 35722_u32
    TRANSFORM_FEEDBACK_VARYING_MAX_LENGTH = 35958_u32
    TRANSFORM_FEEDBACK_BUFFER_MODE        = 35967_u32
    TRANSFORM_FEEDBACK_VARYINGS           = 35971_u32
    ACTIVE_ATOMIC_COUNTER_BUFFERS         = 37593_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexAttribPropertyARB : UInt32
    VERTEX_ATTRIB_BINDING              = 33492_u32
    VERTEX_ATTRIB_RELATIVE_OFFSET      = 33493_u32
    VERTEX_ATTRIB_ARRAY_ENABLED        = 34338_u32
    VERTEX_ATTRIB_ARRAY_SIZE           = 34339_u32
    VERTEX_ATTRIB_ARRAY_STRIDE         = 34340_u32
    VERTEX_ATTRIB_ARRAY_TYPE           = 34341_u32
    CURRENT_VERTEX_ATTRIB              = 34342_u32
    VERTEX_ATTRIB_ARRAY_LONG           = 34638_u32
    VERTEX_ATTRIB_ARRAY_NORMALIZED     = 34922_u32
    VERTEX_ATTRIB_ARRAY_BUFFER_BINDING = 34975_u32
    VERTEX_ATTRIB_ARRAY_INTEGER        = 35069_u32
    VERTEX_ATTRIB_ARRAY_INTEGER_EXT    = 35069_u32
    VERTEX_ATTRIB_ARRAY_DIVISOR        = 35070_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexArrayPName : UInt32
    VERTEX_ATTRIB_RELATIVE_OFFSET  = 33493_u32
    VERTEX_ATTRIB_ARRAY_ENABLED    = 34338_u32
    VERTEX_ATTRIB_ARRAY_SIZE       = 34339_u32
    VERTEX_ATTRIB_ARRAY_STRIDE     = 34340_u32
    VERTEX_ATTRIB_ARRAY_TYPE       = 34341_u32
    VERTEX_ATTRIB_ARRAY_LONG       = 34638_u32
    VERTEX_ATTRIB_ARRAY_NORMALIZED = 34922_u32
    VERTEX_ATTRIB_ARRAY_INTEGER    = 35069_u32
    VERTEX_ATTRIB_ARRAY_DIVISOR    = 35070_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum QueryObjectParameterName : UInt32
    QUERY_TARGET           = 33514_u32
    QUERY_RESULT           = 34918_u32
    QUERY_RESULT_AVAILABLE = 34919_u32
    QUERY_RESULT_NO_WAIT   = 37268_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum QueryTarget : UInt32
    TRANSFORM_FEEDBACK_OVERFLOW           = 33516_u32
    VERTICES_SUBMITTED                    = 33518_u32
    PRIMITIVES_SUBMITTED                  = 33519_u32
    VERTEX_SHADER_INVOCATIONS             = 33520_u32
    TIME_ELAPSED                          = 35007_u32
    SAMPLES_PASSED                        = 35092_u32
    ANY_SAMPLES_PASSED                    = 35887_u32
    PRIMITIVES_GENERATED                  = 35975_u32
    TRANSFORM_FEEDBACK_PRIMITIVES_WRITTEN = 35976_u32
    ANY_SAMPLES_PASSED_CONSERVATIVE       = 36202_u32
    TASK_SHADER_INVOCATIONS_EXT           = 38739_u32
    MESH_SHADER_INVOCATIONS_EXT           = 38740_u32
    MESH_PRIMITIVES_GENERATED_EXT         = 38741_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelTransformTargetEXT : UInt32
    PIXEL_TRANSFORM_2D_EXT = 33584_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelTransformPNameEXT : UInt32
    PIXEL_MAG_FILTER_EXT   = 33585_u32
    PIXEL_MIN_FILTER_EXT   = 33586_u32
    PIXEL_CUBIC_WEIGHT_EXT = 33587_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum LightTextureModeEXT : UInt32
    FRAGMENT_MATERIAL_EXT = 33609_u32
    FRAGMENT_NORMAL_EXT   = 33610_u32
    FRAGMENT_COLOR_EXT    = 33612_u32
    FRAGMENT_DEPTH        = 33874_u32
    FRAGMENT_DEPTH_EXT    = 33874_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum LightTexturePNameEXT : UInt32
    ATTENUATION_EXT        = 33613_u32
    SHADOW_ATTENUATION_EXT = 33614_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelTexGenParameterNameSGIS : UInt32
    PIXEL_FRAGMENT_RGB_SOURCE_SGIS   = 33620_u32
    PIXEL_FRAGMENT_ALPHA_SOURCE_SGIS = 33621_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PerfQueryDataFlags : UInt32
    PERFQUERY_DONOT_FLUSH_INTEL = 33785_u32
    PERFQUERY_FLUSH_INTEL       = 33786_u32
    PERFQUERY_WAIT_INTEL        = 33787_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum LightEnvParameterSGIX : UInt32
    LIGHT_ENV_MODE_SGIX = 33799_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentLightModelParameterSGIX : UInt32
    FRAGMENT_LIGHT_MODEL_LOCAL_VIEWER_SGIX         = 33800_u32
    FRAGMENT_LIGHT_MODEL_TWO_SIDE_SGIX             = 33801_u32
    FRAGMENT_LIGHT_MODEL_AMBIENT_SGIX              = 33802_u32
    FRAGMENT_LIGHT_MODEL_NORMAL_INTERPOLATION_SGIX = 33803_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentLightNameSGIX : UInt32
    FRAGMENT_LIGHT0_SGIX = 33804_u32
    FRAGMENT_LIGHT1_SGIX = 33805_u32
    FRAGMENT_LIGHT2_SGIX = 33806_u32
    FRAGMENT_LIGHT3_SGIX = 33807_u32
    FRAGMENT_LIGHT4_SGIX = 33808_u32
    FRAGMENT_LIGHT5_SGIX = 33809_u32
    FRAGMENT_LIGHT6_SGIX = 33810_u32
    FRAGMENT_LIGHT7_SGIX = 33811_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelStoreResampleMode : UInt32
    RESAMPLE_DECIMATE_SGIX  = 33840_u32
    RESAMPLE_REPLICATE_SGIX = 33843_u32
    RESAMPLE_ZERO_FILL_SGIX = 33844_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FogCoordSrc : UInt32
    FOG_COORDINATE     = 33873_u32
    FOG_COORDINATE_EXT = 33873_u32
    FOG_COORD          = 33873_u32
    FRAGMENT_DEPTH     = 33874_u32
    FRAGMENT_DEPTH_EXT = 33874_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureUnit : UInt32
    TEXTURE0  = 33984_u32
    TEXTURE1  = 33985_u32
    TEXTURE2  = 33986_u32
    TEXTURE3  = 33987_u32
    TEXTURE4  = 33988_u32
    TEXTURE5  = 33989_u32
    TEXTURE6  = 33990_u32
    TEXTURE7  = 33991_u32
    TEXTURE8  = 33992_u32
    TEXTURE9  = 33993_u32
    TEXTURE10 = 33994_u32
    TEXTURE11 = 33995_u32
    TEXTURE12 = 33996_u32
    TEXTURE13 = 33997_u32
    TEXTURE14 = 33998_u32
    TEXTURE15 = 33999_u32
    TEXTURE16 = 34000_u32
    TEXTURE17 = 34001_u32
    TEXTURE18 = 34002_u32
    TEXTURE19 = 34003_u32
    TEXTURE20 = 34004_u32
    TEXTURE21 = 34005_u32
    TEXTURE22 = 34006_u32
    TEXTURE23 = 34007_u32
    TEXTURE24 = 34008_u32
    TEXTURE25 = 34009_u32
    TEXTURE26 = 34010_u32
    TEXTURE27 = 34011_u32
    TEXTURE28 = 34012_u32
    TEXTURE29 = 34013_u32
    TEXTURE30 = 34014_u32
    TEXTURE31 = 34015_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentShaderTextureSourceATI : UInt32
    TEXTURE0   = 33984_u32
    TEXTURE1   = 33985_u32
    TEXTURE2   = 33986_u32
    TEXTURE3   = 33987_u32
    TEXTURE4   = 33988_u32
    TEXTURE5   = 33989_u32
    TEXTURE6   = 33990_u32
    TEXTURE7   = 33991_u32
    TEXTURE8   = 33992_u32
    TEXTURE9   = 33993_u32
    TEXTURE10  = 33994_u32
    TEXTURE11  = 33995_u32
    TEXTURE12  = 33996_u32
    TEXTURE13  = 33997_u32
    TEXTURE14  = 33998_u32
    TEXTURE15  = 33999_u32
    TEXTURE16  = 34000_u32
    TEXTURE17  = 34001_u32
    TEXTURE18  = 34002_u32
    TEXTURE19  = 34003_u32
    TEXTURE20  = 34004_u32
    TEXTURE21  = 34005_u32
    TEXTURE22  = 34006_u32
    TEXTURE23  = 34007_u32
    TEXTURE24  = 34008_u32
    TEXTURE25  = 34009_u32
    TEXTURE26  = 34010_u32
    TEXTURE27  = 34011_u32
    TEXTURE28  = 34012_u32
    TEXTURE29  = 34013_u32
    TEXTURE30  = 34014_u32
    TEXTURE31  = 34015_u32
    REG_0_ATI  = 35105_u32
    REG_1_ATI  = 35106_u32
    REG_2_ATI  = 35107_u32
    REG_3_ATI  = 35108_u32
    REG_4_ATI  = 35109_u32
    REG_5_ATI  = 35110_u32
    REG_6_ATI  = 35111_u32
    REG_7_ATI  = 35112_u32
    REG_8_ATI  = 35113_u32
    REG_9_ATI  = 35114_u32
    REG_10_ATI = 35115_u32
    REG_11_ATI = 35116_u32
    REG_12_ATI = 35117_u32
    REG_13_ATI = 35118_u32
    REG_14_ATI = 35119_u32
    REG_15_ATI = 35120_u32
    REG_16_ATI = 35121_u32
    REG_17_ATI = 35122_u32
    REG_18_ATI = 35123_u32
    REG_19_ATI = 35124_u32
    REG_20_ATI = 35125_u32
    REG_21_ATI = 35126_u32
    REG_22_ATI = 35127_u32
    REG_23_ATI = 35128_u32
    REG_24_ATI = 35129_u32
    REG_25_ATI = 35130_u32
    REG_26_ATI = 35131_u32
    REG_27_ATI = 35132_u32
    REG_28_ATI = 35133_u32
    REG_29_ATI = 35134_u32
    REG_30_ATI = 35135_u32
    REG_31_ATI = 35136_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CombinerRegisterNV : UInt32
    TEXTURE0_ARB       = 33984_u32
    TEXTURE1_ARB       = 33985_u32
    PRIMARY_COLOR_NV   = 34092_u32
    SECONDARY_COLOR_NV = 34093_u32
    SPARE0_NV          = 34094_u32
    SPARE1_NV          = 34095_u32
    DISCARD_NV         = 34096_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum UniformBlockPName : UInt32
    UNIFORM_BLOCK_REFERENCED_BY_TESS_CONTROL_SHADER    = 34032_u32
    UNIFORM_BLOCK_REFERENCED_BY_TESS_EVALUATION_SHADER = 34033_u32
    UNIFORM_BLOCK_BINDING                              = 35391_u32
    UNIFORM_BLOCK_DATA_SIZE                            = 35392_u32
    UNIFORM_BLOCK_NAME_LENGTH                          = 35393_u32
    UNIFORM_BLOCK_ACTIVE_UNIFORMS                      = 35394_u32
    UNIFORM_BLOCK_ACTIVE_UNIFORM_INDICES               = 35395_u32
    UNIFORM_BLOCK_REFERENCED_BY_VERTEX_SHADER          = 35396_u32
    UNIFORM_BLOCK_REFERENCED_BY_GEOMETRY_SHADER        = 35397_u32
    UNIFORM_BLOCK_REFERENCED_BY_FRAGMENT_SHADER        = 35398_u32
    UNIFORM_BLOCK_REFERENCED_BY_COMPUTE_SHADER         = 37100_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FenceConditionNV : UInt32
    ALL_COMPLETED_NV = 34034_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FenceParameterNameNV : UInt32
    FENCE_STATUS_NV    = 34035_u32
    FENCE_CONDITION_NV = 34036_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CombinerVariableNV : UInt32
    VARIABLE_A_NV = 34083_u32
    VARIABLE_B_NV = 34084_u32
    VARIABLE_C_NV = 34085_u32
    VARIABLE_D_NV = 34086_u32
    VARIABLE_E_NV = 34087_u32
    VARIABLE_F_NV = 34088_u32
    VARIABLE_G_NV = 34089_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathColor : UInt32
    PRIMARY_COLOR_NV   = 34092_u32
    SECONDARY_COLOR_NV = 34093_u32
    PRIMARY_COLOR      = 34167_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CombinerMappingNV : UInt32
    UNSIGNED_IDENTITY_NV = 34102_u32
    UNSIGNED_INVERT_NV   = 34103_u32
    EXPAND_NORMAL_NV     = 34104_u32
    EXPAND_NEGATE_NV     = 34105_u32
    HALF_BIAS_NORMAL_NV  = 34106_u32
    HALF_BIAS_NEGATE_NV  = 34107_u32
    SIGNED_IDENTITY_NV   = 34108_u32
    SIGNED_NEGATE_NV     = 34109_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CombinerParameterNV : UInt32
    COMBINER_INPUT_NV           = 34114_u32
    COMBINER_MAPPING_NV         = 34115_u32
    COMBINER_COMPONENT_USAGE_NV = 34116_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CombinerStageNV : UInt32
    COMBINER0_NV = 34128_u32
    COMBINER1_NV = 34129_u32
    COMBINER2_NV = 34130_u32
    COMBINER3_NV = 34131_u32
    COMBINER4_NV = 34132_u32
    COMBINER5_NV = 34133_u32
    COMBINER6_NV = 34134_u32
    COMBINER7_NV = 34135_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelStoreSubsampleRate : UInt32
    PIXEL_SUBSAMPLE_4444_SGIX = 34210_u32
    PIXEL_SUBSAMPLE_2424_SGIX = 34211_u32
    PIXEL_SUBSAMPLE_4242_SGIX = 34212_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureNormalModeEXT : UInt32
    PERTURB_EXT = 34222_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexArrayPNameAPPLE : UInt32
    STORAGE_CLIENT_APPLE = 34228_u32
    STORAGE_CACHED_APPLE = 34238_u32
    STORAGE_SHARED_APPLE = 34239_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexAttribEnum : UInt32
    VERTEX_ATTRIB_ARRAY_ENABLED        = 34338_u32
    VERTEX_ATTRIB_ARRAY_SIZE           = 34339_u32
    VERTEX_ATTRIB_ARRAY_STRIDE         = 34340_u32
    VERTEX_ATTRIB_ARRAY_TYPE           = 34341_u32
    CURRENT_VERTEX_ATTRIB              = 34342_u32
    VERTEX_ATTRIB_ARRAY_NORMALIZED     = 34922_u32
    VERTEX_ATTRIB_ARRAY_BUFFER_BINDING = 34975_u32
    VERTEX_ATTRIB_ARRAY_INTEGER        = 35069_u32
    VERTEX_ATTRIB_ARRAY_DIVISOR        = 35070_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ProgramStringProperty : UInt32
    PROGRAM_STRING_ARB = 34344_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexAttribEnumNV : UInt32
    PROGRAM_PARAMETER_NV = 34372_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexAttribPointerPropertyARB : UInt32
    VERTEX_ATTRIB_ARRAY_POINTER     = 34373_u32
    VERTEX_ATTRIB_ARRAY_POINTER_ARB = 34373_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum EvalTargetNV : UInt32
    EVAL_2D_NV            = 34496_u32
    EVAL_TRIANGULAR_2D_NV = 34497_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MapParameterNV : UInt32
    MAP_TESSELLATION_NV = 34498_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MapAttribParameterNV : UInt32
    MAP_ATTRIB_U_ORDER_NV = 34499_u32
    MAP_ATTRIB_V_ORDER_NV = 34500_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ArrayObjectUsageATI : UInt32
    STATIC_ATI  = 34656_u32
    DYNAMIC_ATI = 34657_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PreserveModeATI : UInt32
    PRESERVE_ATI = 34658_u32
    DISCARD_ATI  = 34659_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ArrayObjectPNameATI : UInt32
    OBJECT_BUFFER_SIZE_ATI  = 34660_u32
    OBJECT_BUFFER_USAGE_ATI = 34661_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexStreamATI : UInt32
    VERTEX_STREAM0_ATI = 34668_u32
    VERTEX_STREAM1_ATI = 34669_u32
    VERTEX_STREAM2_ATI = 34670_u32
    VERTEX_STREAM3_ATI = 34671_u32
    VERTEX_STREAM4_ATI = 34672_u32
    VERTEX_STREAM5_ATI = 34673_u32
    VERTEX_STREAM6_ATI = 34674_u32
    VERTEX_STREAM7_ATI = 34675_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GetTexBumpParameterATI : UInt32
    BUMP_ROT_MATRIX_ATI      = 34677_u32
    BUMP_ROT_MATRIX_SIZE_ATI = 34678_u32
    BUMP_NUM_TEX_UNITS_ATI   = 34679_u32
    BUMP_TEX_UNITS_ATI       = 34680_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TexBumpParameterATI : UInt32
    BUMP_ROT_MATRIX_ATI = 34677_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexShaderOpEXT : UInt32
    OP_INDEX_EXT           = 34690_u32
    OP_NEGATE_EXT          = 34691_u32
    OP_DOT3_EXT            = 34692_u32
    OP_DOT4_EXT            = 34693_u32
    OP_MUL_EXT             = 34694_u32
    OP_ADD_EXT             = 34695_u32
    OP_MADD_EXT            = 34696_u32
    OP_FRAC_EXT            = 34697_u32
    OP_MAX_EXT             = 34698_u32
    OP_MIN_EXT             = 34699_u32
    OP_SET_GE_EXT          = 34700_u32
    OP_SET_LT_EXT          = 34701_u32
    OP_CLAMP_EXT           = 34702_u32
    OP_FLOOR_EXT           = 34703_u32
    OP_ROUND_EXT           = 34704_u32
    OP_EXP_BASE_2_EXT      = 34705_u32
    OP_LOG_BASE_2_EXT      = 34706_u32
    OP_POWER_EXT           = 34707_u32
    OP_RECIP_EXT           = 34708_u32
    OP_RECIP_SQRT_EXT      = 34709_u32
    OP_SUB_EXT             = 34710_u32
    OP_CROSS_PRODUCT_EXT   = 34711_u32
    OP_MULTIPLY_MATRIX_EXT = 34712_u32
    OP_MOV_EXT             = 34713_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum DataTypeEXT : UInt32
    SCALAR_EXT = 34750_u32
    VECTOR_EXT = 34751_u32
    MATRIX_EXT = 34752_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexShaderStorageTypeEXT : UInt32
    VARIANT_EXT        = 34753_u32
    INVARIANT_EXT      = 34754_u32
    LOCAL_CONSTANT_EXT = 34755_u32
    LOCAL_EXT          = 34756_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexShaderCoordOutEXT : UInt32
    X_EXT            = 34773_u32
    Y_EXT            = 34774_u32
    Z_EXT            = 34775_u32
    W_EXT            = 34776_u32
    NEGATIVE_X_EXT   = 34777_u32
    NEGATIVE_Y_EXT   = 34778_u32
    NEGATIVE_Z_EXT   = 34779_u32
    NEGATIVE_W_EXT   = 34780_u32
    ZERO_EXT         = 34781_u32
    ONE_EXT          = 34782_u32
    NEGATIVE_ONE_EXT = 34783_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ParameterRangeEXT : UInt32
    NORMALIZED_RANGE_EXT = 34784_u32
    FULL_RANGE_EXT       = 34785_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexShaderParameterEXT : UInt32
    CURRENT_VERTEX_EXT = 34786_u32
    MVP_MATRIX_EXT     = 34787_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GetVariantValueEXT : UInt32
    VARIANT_VALUE_EXT        = 34788_u32
    VARIANT_DATATYPE_EXT     = 34789_u32
    VARIANT_ARRAY_STRIDE_EXT = 34790_u32
    VARIANT_ARRAY_TYPE_EXT   = 34791_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VariantCapEXT : UInt32
    VARIANT_ARRAY_EXT = 34792_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PNTrianglesPNameATI : UInt32
    PN_TRIANGLES_POINT_MODE_ATI        = 34802_u32
    PN_TRIANGLES_NORMAL_MODE_ATI       = 34803_u32
    PN_TRIANGLES_TESSELATION_LEVEL_ATI = 34804_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum QueryParameterName : UInt32
    QUERY_COUNTER_BITS = 34916_u32
    CURRENT_QUERY      = 34917_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum OcclusionQueryParameterNameNV : UInt32
    PIXEL_COUNT_NV           = 34918_u32
    PIXEL_COUNT_AVAILABLE_NV = 34919_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ProgramFormat : UInt32
    PROGRAM_FORMAT_ASCII_ARB = 34933_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PixelDataRangeTargetNV : UInt32
    WRITE_PIXEL_DATA_RANGE_NV = 34936_u32
    READ_PIXEL_DATA_RANGE_NV  = 34937_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CopyBufferSubDataTarget : UInt32
    ARRAY_BUFFER              = 34962_u32
    ELEMENT_ARRAY_BUFFER      = 34963_u32
    PIXEL_PACK_BUFFER         = 35051_u32
    PIXEL_UNPACK_BUFFER       = 35052_u32
    UNIFORM_BUFFER            = 35345_u32
    TEXTURE_BUFFER            = 35882_u32
    TRANSFORM_FEEDBACK_BUFFER = 35982_u32
    COPY_READ_BUFFER          = 36662_u32
    COPY_WRITE_BUFFER         = 36663_u32
    DRAW_INDIRECT_BUFFER      = 36671_u32
    SHADER_STORAGE_BUFFER     = 37074_u32
    DISPATCH_INDIRECT_BUFFER  = 37102_u32
    QUERY_BUFFER              = 37266_u32
    ATOMIC_COUNTER_BUFFER     = 37568_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BufferStorageTarget : UInt32
    ARRAY_BUFFER              = 34962_u32
    ELEMENT_ARRAY_BUFFER      = 34963_u32
    PIXEL_PACK_BUFFER         = 35051_u32
    PIXEL_UNPACK_BUFFER       = 35052_u32
    UNIFORM_BUFFER            = 35345_u32
    TEXTURE_BUFFER            = 35882_u32
    TRANSFORM_FEEDBACK_BUFFER = 35982_u32
    COPY_READ_BUFFER          = 36662_u32
    COPY_WRITE_BUFFER         = 36663_u32
    DRAW_INDIRECT_BUFFER      = 36671_u32
    SHADER_STORAGE_BUFFER     = 37074_u32
    DISPATCH_INDIRECT_BUFFER  = 37102_u32
    QUERY_BUFFER              = 37266_u32
    ATOMIC_COUNTER_BUFFER     = 37568_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BufferAccessARB : UInt32
    READ_ONLY  = 35000_u32
    WRITE_ONLY = 35001_u32
    READ_WRITE = 35002_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BufferPointerNameARB : UInt32
    BUFFER_MAP_POINTER     = 35005_u32
    BUFFER_MAP_POINTER_ARB = 35005_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BufferUsageARB : UInt32
    STREAM_DRAW                      = 35040_u32
    STREAM_READ                      = 35041_u32
    STREAM_COPY                      = 35042_u32
    STATIC_DRAW                      = 35044_u32
    STATIC_READ                      = 35045_u32
    STATIC_COPY                      = 35046_u32
    DYNAMIC_DRAW                     = 35048_u32
    DYNAMIC_READ                     = 35049_u32
    DYNAMIC_COPY                     = 35050_u32
    CLIENT_POINTER_STREAM_DRAW_MESA  = 38801_u32
    CLIENT_POINTER_STREAM_READ_MESA  = 38802_u32
    CLIENT_POINTER_STREAM_COPY_MESA  = 38803_u32
    CLIENT_POINTER_STATIC_DRAW_MESA  = 38804_u32
    CLIENT_POINTER_STATIC_READ_MESA  = 38805_u32
    CLIENT_POINTER_STATIC_COPY_MESA  = 38806_u32
    CLIENT_POINTER_DYNAMIC_DRAW_MESA = 38807_u32
    CLIENT_POINTER_DYNAMIC_READ_MESA = 38808_u32
    CLIENT_POINTER_DYNAMIC_COPY_MESA = 38809_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ClampColorTargetARB : UInt32
    CLAMP_VERTEX_COLOR_ARB   = 35098_u32
    CLAMP_FRAGMENT_COLOR_ARB = 35099_u32
    CLAMP_READ_COLOR         = 35100_u32
    CLAMP_READ_COLOR_ARB     = 35100_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentShaderRegATI : UInt32
    REG_0_ATI  = 35105_u32
    REG_1_ATI  = 35106_u32
    REG_2_ATI  = 35107_u32
    REG_3_ATI  = 35108_u32
    REG_4_ATI  = 35109_u32
    REG_5_ATI  = 35110_u32
    REG_6_ATI  = 35111_u32
    REG_7_ATI  = 35112_u32
    REG_8_ATI  = 35113_u32
    REG_9_ATI  = 35114_u32
    REG_10_ATI = 35115_u32
    REG_11_ATI = 35116_u32
    REG_12_ATI = 35117_u32
    REG_13_ATI = 35118_u32
    REG_14_ATI = 35119_u32
    REG_15_ATI = 35120_u32
    REG_16_ATI = 35121_u32
    REG_17_ATI = 35122_u32
    REG_18_ATI = 35123_u32
    REG_19_ATI = 35124_u32
    REG_20_ATI = 35125_u32
    REG_21_ATI = 35126_u32
    REG_22_ATI = 35127_u32
    REG_23_ATI = 35128_u32
    REG_24_ATI = 35129_u32
    REG_25_ATI = 35130_u32
    REG_26_ATI = 35131_u32
    REG_27_ATI = 35132_u32
    REG_28_ATI = 35133_u32
    REG_29_ATI = 35134_u32
    REG_30_ATI = 35135_u32
    REG_31_ATI = 35136_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentShaderConATI : UInt32
    CON_0_ATI  = 35137_u32
    CON_1_ATI  = 35138_u32
    CON_2_ATI  = 35139_u32
    CON_3_ATI  = 35140_u32
    CON_4_ATI  = 35141_u32
    CON_5_ATI  = 35142_u32
    CON_6_ATI  = 35143_u32
    CON_7_ATI  = 35144_u32
    CON_8_ATI  = 35145_u32
    CON_9_ATI  = 35146_u32
    CON_10_ATI = 35147_u32
    CON_11_ATI = 35148_u32
    CON_12_ATI = 35149_u32
    CON_13_ATI = 35150_u32
    CON_14_ATI = 35151_u32
    CON_15_ATI = 35152_u32
    CON_16_ATI = 35153_u32
    CON_17_ATI = 35154_u32
    CON_18_ATI = 35155_u32
    CON_19_ATI = 35156_u32
    CON_20_ATI = 35157_u32
    CON_21_ATI = 35158_u32
    CON_22_ATI = 35159_u32
    CON_23_ATI = 35160_u32
    CON_24_ATI = 35161_u32
    CON_25_ATI = 35162_u32
    CON_26_ATI = 35163_u32
    CON_27_ATI = 35164_u32
    CON_28_ATI = 35165_u32
    CON_29_ATI = 35166_u32
    CON_30_ATI = 35167_u32
    CON_31_ATI = 35168_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentOp1ATI : UInt32
    MOV_ATI = 35169_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentOp2ATI : UInt32
    ADD_ATI  = 35171_u32
    MUL_ATI  = 35172_u32
    SUB_ATI  = 35173_u32
    DOT3_ATI = 35174_u32
    DOT4_ATI = 35175_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FragmentOp3ATI : UInt32
    MAD_ATI      = 35176_u32
    LERP_ATI     = 35177_u32
    CND_ATI      = 35178_u32
    CND0_ATI     = 35179_u32
    DOT2_ADD_ATI = 35180_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SwizzleOpATI : UInt32
    SWIZZLE_STR_ATI    = 35190_u32
    SWIZZLE_STQ_ATI    = 35191_u32
    SWIZZLE_STR_DR_ATI = 35192_u32
    SWIZZLE_STQ_DQ_ATI = 35193_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ObjectTypeAPPLE : UInt32
    DRAW_PIXELS_APPLE = 35338_u32
    FENCE_APPLE       = 35339_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum UniformPName : UInt32
    UNIFORM_TYPE                        = 35383_u32
    UNIFORM_SIZE                        = 35384_u32
    UNIFORM_NAME_LENGTH                 = 35385_u32
    UNIFORM_BLOCK_INDEX                 = 35386_u32
    UNIFORM_OFFSET                      = 35387_u32
    UNIFORM_ARRAY_STRIDE                = 35388_u32
    UNIFORM_MATRIX_STRIDE               = 35389_u32
    UNIFORM_IS_ROW_MAJOR                = 35390_u32
    UNIFORM_ATOMIC_COUNTER_BUFFER_INDEX = 37594_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SubroutineParameterName : UInt32
    UNIFORM_SIZE               = 35384_u32
    UNIFORM_NAME_LENGTH        = 35385_u32
    NUM_COMPATIBLE_SUBROUTINES = 36426_u32
    COMPATIBLE_SUBROUTINES     = 36427_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ShaderType : UInt32
    FRAGMENT_SHADER        = 35632_u32
    FRAGMENT_SHADER_ARB    = 35632_u32
    VERTEX_SHADER          = 35633_u32
    VERTEX_SHADER_ARB      = 35633_u32
    GEOMETRY_SHADER        = 36313_u32
    TESS_EVALUATION_SHADER = 36487_u32
    TESS_CONTROL_SHADER    = 36488_u32
    COMPUTE_SHADER         = 37305_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ContainerType : UInt32
    PROGRAM_OBJECT_ARB = 35648_u32
    PROGRAM_OBJECT_EXT = 35648_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ShaderParameterName : UInt32
    SHADER_TYPE          = 35663_u32
    DELETE_STATUS        = 35712_u32
    COMPILE_STATUS       = 35713_u32
    INFO_LOG_LENGTH      = 35716_u32
    SHADER_SOURCE_LENGTH = 35720_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ShaderBinaryFormat : UInt32
    SGX_BINARY_IMG              = 35850_u32
    MALI_SHADER_BINARY_ARM      = 36704_u32
    SHADER_BINARY_VIV           = 36804_u32
    SHADER_BINARY_DMP           = 37456_u32
    GCCSO_SHADER_BINARY_FJ      = 37472_u32
    SHADER_BINARY_FORMAT_SPIR_V = 38225_u32
    SHADER_BINARY_HUAWEI        = 38768_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TransformFeedbackPName : UInt32
    TRANSFORM_FEEDBACK_BUFFER_START   = 35972_u32
    TRANSFORM_FEEDBACK_BUFFER_SIZE    = 35973_u32
    TRANSFORM_FEEDBACK_BUFFER_BINDING = 35983_u32
    TRANSFORM_FEEDBACK_PAUSED         = 36387_u32
    TRANSFORM_FEEDBACK_ACTIVE         = 36388_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TransformFeedbackBufferMode : UInt32
    INTERLEAVED_ATTRIBS = 35980_u32
    SEPARATE_ATTRIBS    = 35981_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ProgramInterface : UInt32
    TRANSFORM_FEEDBACK_BUFFER          = 35982_u32
    UNIFORM                            = 37601_u32
    UNIFORM_BLOCK                      = 37602_u32
    PROGRAM_INPUT                      = 37603_u32
    PROGRAM_OUTPUT                     = 37604_u32
    BUFFER_VARIABLE                    = 37605_u32
    SHADER_STORAGE_BLOCK               = 37606_u32
    VERTEX_SUBROUTINE                  = 37608_u32
    TESS_CONTROL_SUBROUTINE            = 37609_u32
    TESS_EVALUATION_SUBROUTINE         = 37610_u32
    GEOMETRY_SUBROUTINE                = 37611_u32
    FRAGMENT_SUBROUTINE                = 37612_u32
    COMPUTE_SUBROUTINE                 = 37613_u32
    VERTEX_SUBROUTINE_UNIFORM          = 37614_u32
    TESS_CONTROL_SUBROUTINE_UNIFORM    = 37615_u32
    TESS_EVALUATION_SUBROUTINE_UNIFORM = 37616_u32
    GEOMETRY_SUBROUTINE_UNIFORM        = 37617_u32
    FRAGMENT_SUBROUTINE_UNIFORM        = 37618_u32
    COMPUTE_SUBROUTINE_UNIFORM         = 37619_u32
    TRANSFORM_FEEDBACK_VARYING         = 37620_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ClipControlOrigin : UInt32
    LOWER_LEFT = 36001_u32
    UPPER_LEFT = 36002_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FramebufferTarget : UInt32
    READ_FRAMEBUFFER = 36008_u32
    DRAW_FRAMEBUFFER = 36009_u32
    FRAMEBUFFER      = 36160_u32
    FRAMEBUFFER_OES  = 36160_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum RenderbufferParameterName : UInt32
    RENDERBUFFER_COVERAGE_SAMPLES_NV = 36011_u32
    RENDERBUFFER_SAMPLES             = 36011_u32
    RENDERBUFFER_SAMPLES_ANGLE       = 36011_u32
    RENDERBUFFER_SAMPLES_APPLE       = 36011_u32
    RENDERBUFFER_SAMPLES_EXT         = 36011_u32
    RENDERBUFFER_SAMPLES_NV          = 36011_u32
    RENDERBUFFER_WIDTH               = 36162_u32
    RENDERBUFFER_WIDTH_EXT           = 36162_u32
    RENDERBUFFER_WIDTH_OES           = 36162_u32
    RENDERBUFFER_HEIGHT              = 36163_u32
    RENDERBUFFER_HEIGHT_EXT          = 36163_u32
    RENDERBUFFER_HEIGHT_OES          = 36163_u32
    RENDERBUFFER_INTERNAL_FORMAT     = 36164_u32
    RENDERBUFFER_INTERNAL_FORMAT_EXT = 36164_u32
    RENDERBUFFER_INTERNAL_FORMAT_OES = 36164_u32
    RENDERBUFFER_RED_SIZE            = 36176_u32
    RENDERBUFFER_RED_SIZE_EXT        = 36176_u32
    RENDERBUFFER_RED_SIZE_OES        = 36176_u32
    RENDERBUFFER_GREEN_SIZE          = 36177_u32
    RENDERBUFFER_GREEN_SIZE_EXT      = 36177_u32
    RENDERBUFFER_GREEN_SIZE_OES      = 36177_u32
    RENDERBUFFER_BLUE_SIZE           = 36178_u32
    RENDERBUFFER_BLUE_SIZE_EXT       = 36178_u32
    RENDERBUFFER_BLUE_SIZE_OES       = 36178_u32
    RENDERBUFFER_ALPHA_SIZE          = 36179_u32
    RENDERBUFFER_ALPHA_SIZE_EXT      = 36179_u32
    RENDERBUFFER_ALPHA_SIZE_OES      = 36179_u32
    RENDERBUFFER_DEPTH_SIZE          = 36180_u32
    RENDERBUFFER_DEPTH_SIZE_EXT      = 36180_u32
    RENDERBUFFER_DEPTH_SIZE_OES      = 36180_u32
    RENDERBUFFER_STENCIL_SIZE        = 36181_u32
    RENDERBUFFER_STENCIL_SIZE_EXT    = 36181_u32
    RENDERBUFFER_STENCIL_SIZE_OES    = 36181_u32
    RENDERBUFFER_COLOR_SAMPLES_NV    = 36368_u32
    RENDERBUFFER_SAMPLES_IMG         = 37171_u32
    RENDERBUFFER_STORAGE_SAMPLES_AMD = 37298_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum RenderbufferTarget : UInt32
    RENDERBUFFER     = 36161_u32
    RENDERBUFFER_OES = 36161_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ProgramStagePName : UInt32
    ACTIVE_SUBROUTINES                   = 36325_u32
    ACTIVE_SUBROUTINE_UNIFORMS           = 36326_u32
    ACTIVE_SUBROUTINE_UNIFORM_LOCATIONS  = 36423_u32
    ACTIVE_SUBROUTINE_MAX_LENGTH         = 36424_u32
    ACTIVE_SUBROUTINE_UNIFORM_MAX_LENGTH = 36425_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PrecisionType : UInt32
    LOW_FLOAT    = 36336_u32
    MEDIUM_FLOAT = 36337_u32
    HIGH_FLOAT   = 36338_u32
    LOW_INT      = 36339_u32
    MEDIUM_INT   = 36340_u32
    HIGH_INT     = 36341_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ConditionalRenderMode : UInt32
    QUERY_WAIT                       = 36371_u32
    QUERY_NO_WAIT                    = 36372_u32
    QUERY_BY_REGION_WAIT             = 36373_u32
    QUERY_BY_REGION_NO_WAIT          = 36374_u32
    QUERY_WAIT_INVERTED              = 36375_u32
    QUERY_NO_WAIT_INVERTED           = 36376_u32
    QUERY_BY_REGION_WAIT_INVERTED    = 36377_u32
    QUERY_BY_REGION_NO_WAIT_INVERTED = 36378_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BindTransformFeedbackTarget : UInt32
    TRANSFORM_FEEDBACK = 36386_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum QueryCounterTarget : UInt32
    TIMESTAMP     = 36392_u32
    TIMESTAMP_EXT = 36392_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ProgramResourceProperty : UInt32
    NUM_COMPATIBLE_SUBROUTINES           = 36426_u32
    COMPATIBLE_SUBROUTINES               = 36427_u32
    UNIFORM                              = 37601_u32
    IS_PER_PATCH                         = 37607_u32
    NAME_LENGTH                          = 37625_u32
    TYPE                                 = 37626_u32
    ARRAY_SIZE                           = 37627_u32
    OFFSET                               = 37628_u32
    BLOCK_INDEX                          = 37629_u32
    ARRAY_STRIDE                         = 37630_u32
    MATRIX_STRIDE                        = 37631_u32
    IS_ROW_MAJOR                         = 37632_u32
    ATOMIC_COUNTER_BUFFER_INDEX          = 37633_u32
    BUFFER_BINDING                       = 37634_u32
    BUFFER_DATA_SIZE                     = 37635_u32
    NUM_ACTIVE_VARIABLES                 = 37636_u32
    ACTIVE_VARIABLES                     = 37637_u32
    REFERENCED_BY_VERTEX_SHADER          = 37638_u32
    REFERENCED_BY_TESS_CONTROL_SHADER    = 37639_u32
    REFERENCED_BY_TESS_EVALUATION_SHADER = 37640_u32
    REFERENCED_BY_GEOMETRY_SHADER        = 37641_u32
    REFERENCED_BY_FRAGMENT_SHADER        = 37642_u32
    REFERENCED_BY_COMPUTE_SHADER         = 37643_u32
    TOP_LEVEL_ARRAY_SIZE                 = 37644_u32
    TOP_LEVEL_ARRAY_STRIDE               = 37645_u32
    LOCATION                             = 37646_u32
    LOCATION_INDEX                       = 37647_u32
    LOCATION_COMPONENT                   = 37706_u32
    TRANSFORM_FEEDBACK_BUFFER_INDEX      = 37707_u32
    TRANSFORM_FEEDBACK_BUFFER_STRIDE     = 37708_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VertexProvokingMode : UInt32
    FIRST_VERTEX_CONVENTION = 36429_u32
    LAST_VERTEX_CONVENTION  = 36430_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum GetMultisamplePNameNV : UInt32
    SAMPLE_POSITION                  = 36432_u32
    SAMPLE_LOCATION_ARB              = 36432_u32
    PROGRAMMABLE_SAMPLE_LOCATION_ARB = 37697_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PatchParameterName : UInt32
    PATCH_VERTICES            = 36466_u32
    PATCH_DEFAULT_INNER_LEVEL = 36467_u32
    PATCH_DEFAULT_OUTER_LEVEL = 36468_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathStringFormat : UInt32
    PATH_FORMAT_SVG_NV = 36976_u32
    PATH_FORMAT_PS_NV  = 36977_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathFontTarget : UInt32
    STANDARD_FONT_NAME_NV = 36978_u32
    SYSTEM_FONT_NAME_NV   = 36979_u32
    FILE_NAME_NV          = 36980_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathParameter : UInt32
    PATH_STROKE_WIDTH_NV        = 36981_u32
    PATH_END_CAPS_NV            = 36982_u32
    PATH_INITIAL_END_CAP_NV     = 36983_u32
    PATH_TERMINAL_END_CAP_NV    = 36984_u32
    PATH_JOIN_STYLE_NV          = 36985_u32
    PATH_MITER_LIMIT_NV         = 36986_u32
    PATH_DASH_CAPS_NV           = 36987_u32
    PATH_INITIAL_DASH_CAP_NV    = 36988_u32
    PATH_TERMINAL_DASH_CAP_NV   = 36989_u32
    PATH_DASH_OFFSET_NV         = 36990_u32
    PATH_CLIENT_LENGTH_NV       = 36991_u32
    PATH_FILL_MODE_NV           = 36992_u32
    PATH_FILL_MASK_NV           = 36993_u32
    PATH_FILL_COVER_MODE_NV     = 36994_u32
    PATH_STROKE_COVER_MODE_NV   = 36995_u32
    PATH_STROKE_MASK_NV         = 36996_u32
    PATH_OBJECT_BOUNDING_BOX_NV = 37002_u32
    PATH_COMMAND_COUNT_NV       = 37021_u32
    PATH_COORD_COUNT_NV         = 37022_u32
    PATH_DASH_ARRAY_COUNT_NV    = 37023_u32
    PATH_COMPUTED_LENGTH_NV     = 37024_u32
    PATH_FILL_BOUNDING_BOX_NV   = 37025_u32
    PATH_STROKE_BOUNDING_BOX_NV = 37026_u32
    PATH_DASH_OFFSET_RESET_NV   = 37044_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathCoverMode : UInt32
    PATH_FILL_COVER_MODE_NV = 36994_u32
    CONVEX_HULL_NV          = 37003_u32
    BOUNDING_BOX_NV         = 37005_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum InstancedPathCoverMode : UInt32
    PATH_FILL_COVER_MODE_NV           = 36994_u32
    CONVEX_HULL_NV                    = 37003_u32
    BOUNDING_BOX_NV                   = 37005_u32
    BOUNDING_BOX_OF_BOUNDING_BOXES_NV = 37020_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathElementType : UInt32
    UTF8_NV  = 37018_u32
    UTF16_NV = 37019_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathHandleMissingGlyphs : UInt32
    SKIP_MISSING_GLYPH_NV = 37033_u32
    USE_MISSING_GLYPH_NV  = 37034_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PathListMode : UInt32
    ACCUM_ADJACENT_PAIRS_NV = 37037_u32
    ADJACENT_PAIRS_NV       = 37038_u32
    FIRST_TO_REST_NV        = 37039_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum AtomicCounterBufferPName : UInt32
    ATOMIC_COUNTER_BUFFER_REFERENCED_BY_COMPUTE_SHADER         = 37101_u32
    ATOMIC_COUNTER_BUFFER_BINDING                              = 37569_u32
    ATOMIC_COUNTER_BUFFER_DATA_SIZE                            = 37572_u32
    ATOMIC_COUNTER_BUFFER_ACTIVE_ATOMIC_COUNTERS               = 37573_u32
    ATOMIC_COUNTER_BUFFER_ACTIVE_ATOMIC_COUNTER_INDICES        = 37574_u32
    ATOMIC_COUNTER_BUFFER_REFERENCED_BY_VERTEX_SHADER          = 37575_u32
    ATOMIC_COUNTER_BUFFER_REFERENCED_BY_TESS_CONTROL_SHADER    = 37576_u32
    ATOMIC_COUNTER_BUFFER_REFERENCED_BY_TESS_EVALUATION_SHADER = 37577_u32
    ATOMIC_COUNTER_BUFFER_REFERENCED_BY_GEOMETRY_SHADER        = 37578_u32
    ATOMIC_COUNTER_BUFFER_REFERENCED_BY_FRAGMENT_SHADER        = 37579_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SyncParameterName : UInt32
    OBJECT_TYPE    = 37138_u32
    SYNC_CONDITION = 37139_u32
    SYNC_STATUS    = 37140_u32
    SYNC_FLAGS     = 37141_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SyncCondition : UInt32
    SYNC_GPU_COMMANDS_COMPLETE = 37143_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SyncStatus : UInt32
    ALREADY_SIGNALED    = 37146_u32
    TIMEOUT_EXPIRED     = 37147_u32
    CONDITION_SATISFIED = 37148_u32
    WAIT_FAILED         = 37149_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ProgramInterfacePName : UInt32
    ACTIVE_RESOURCES               = 37621_u32
    MAX_NAME_LENGTH                = 37622_u32
    MAX_NUM_ACTIVE_VARIABLES       = 37623_u32
    MAX_NUM_COMPATIBLE_SUBROUTINES = 37624_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FramebufferParameterName : UInt32
    FRAMEBUFFER_DEFAULT_WIDTH                  = 37648_u32
    FRAMEBUFFER_DEFAULT_HEIGHT                 = 37649_u32
    FRAMEBUFFER_DEFAULT_LAYERS                 = 37650_u32
    FRAMEBUFFER_DEFAULT_SAMPLES                = 37651_u32
    FRAMEBUFFER_DEFAULT_FIXED_SAMPLE_LOCATIONS = 37652_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ClipControlDepth : UInt32
    NEGATIVE_ONE_TO_ONE = 37726_u32
    ZERO_TO_ONE         = 37727_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureLayout : UInt32
    LAYOUT_DEPTH_READ_ONLY_STENCIL_ATTACHMENT_EXT = 38192_u32
    LAYOUT_DEPTH_ATTACHMENT_STENCIL_READ_ONLY_EXT = 38193_u32
    LAYOUT_GENERAL_EXT                            = 38285_u32
    LAYOUT_COLOR_ATTACHMENT_EXT                   = 38286_u32
    LAYOUT_DEPTH_STENCIL_ATTACHMENT_EXT           = 38287_u32
    LAYOUT_DEPTH_STENCIL_READ_ONLY_EXT            = 38288_u32
    LAYOUT_SHADER_READ_ONLY_EXT                   = 38289_u32
    LAYOUT_TRANSFER_SRC_EXT                       = 38290_u32
    LAYOUT_TRANSFER_DST_EXT                       = 38291_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MemoryObjectParameterName : UInt32
    DEDICATED_MEMORY_OBJECT_EXT = 38273_u32
    PROTECTED_MEMORY_OBJECT_EXT = 38299_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ExternalHandleType : UInt32
    HANDLE_TYPE_OPAQUE_FD_EXT        = 38278_u32
    HANDLE_TYPE_OPAQUE_WIN32_EXT     = 38279_u32
    HANDLE_TYPE_OPAQUE_WIN32_KMT_EXT = 38280_u32
    HANDLE_TYPE_D3D12_TILEPOOL_EXT   = 38281_u32
    HANDLE_TYPE_D3D12_RESOURCE_EXT   = 38282_u32
    HANDLE_TYPE_D3D11_IMAGE_EXT      = 38283_u32
    HANDLE_TYPE_D3D11_IMAGE_KMT_EXT  = 38284_u32
    HANDLE_TYPE_D3D12_FENCE_EXT      = 38292_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SemaphoreParameterName : UInt32
    D3D12_FENCE_VALUE_EXT       = 38293_u32
    TIMELINE_SEMAPHORE_VALUE_NV = 38293_u32
    SEMAPHORE_TYPE_NV           = 38323_u32
    SEMAPHORE_TYPE_BINARY_NV    = 38324_u32
    SEMAPHORE_TYPE_TIMELINE_NV  = 38325_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ShadingRateQCOM : UInt32
    SHADING_RATE_1X1_PIXELS_QCOM = 38566_u32
    SHADING_RATE_1X2_PIXELS_QCOM = 38567_u32
    SHADING_RATE_2X1_PIXELS_QCOM = 38568_u32
    SHADING_RATE_2X2_PIXELS_QCOM = 38569_u32
    SHADING_RATE_1X4_PIXELS_QCOM = 38570_u32
    SHADING_RATE_4X1_PIXELS_QCOM = 38571_u32
    SHADING_RATE_4X2_PIXELS_QCOM = 38572_u32
    SHADING_RATE_2X4_PIXELS_QCOM = 38573_u32
    SHADING_RATE_4X4_PIXELS_QCOM = 38574_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ShadingRate : UInt32
    SHADING_RATE_1X1_PIXELS_EXT = 38566_u32
    SHADING_RATE_1X2_PIXELS_EXT = 38567_u32
    SHADING_RATE_2X1_PIXELS_EXT = 38568_u32
    SHADING_RATE_2X2_PIXELS_EXT = 38569_u32
    SHADING_RATE_1X4_PIXELS_EXT = 38570_u32
    SHADING_RATE_4X1_PIXELS_EXT = 38571_u32
    SHADING_RATE_4X2_PIXELS_EXT = 38572_u32
    SHADING_RATE_2X4_PIXELS_EXT = 38573_u32
    SHADING_RATE_4X4_PIXELS_EXT = 38574_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TexStorageAttribs : UInt32
    SURFACE_COMPRESSION_EXT                    = 38592_u32
    SURFACE_COMPRESSION_FIXED_RATE_NONE_EXT    = 38593_u32
    SURFACE_COMPRESSION_FIXED_RATE_DEFAULT_EXT = 38594_u32
    SURFACE_COMPRESSION_FIXED_RATE_1BPC_EXT    = 38596_u32
    SURFACE_COMPRESSION_FIXED_RATE_2BPC_EXT    = 38597_u32
    SURFACE_COMPRESSION_FIXED_RATE_3BPC_EXT    = 38598_u32
    SURFACE_COMPRESSION_FIXED_RATE_4BPC_EXT    = 38599_u32
    SURFACE_COMPRESSION_FIXED_RATE_5BPC_EXT    = 38600_u32
    SURFACE_COMPRESSION_FIXED_RATE_6BPC_EXT    = 38601_u32
    SURFACE_COMPRESSION_FIXED_RATE_7BPC_EXT    = 38602_u32
    SURFACE_COMPRESSION_FIXED_RATE_8BPC_EXT    = 38603_u32
    SURFACE_COMPRESSION_FIXED_RATE_9BPC_EXT    = 38604_u32
    SURFACE_COMPRESSION_FIXED_RATE_10BPC_EXT   = 38605_u32
    SURFACE_COMPRESSION_FIXED_RATE_11BPC_EXT   = 38606_u32
    SURFACE_COMPRESSION_FIXED_RATE_12BPC_EXT   = 38607_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ShadingRateCombinerOp : UInt32
    FRAGMENT_SHADING_RATE_COMBINER_OP_KEEP_EXT    = 38610_u32
    FRAGMENT_SHADING_RATE_COMBINER_OP_REPLACE_EXT = 38611_u32
    FRAGMENT_SHADING_RATE_COMBINER_OP_MIN_EXT     = 38612_u32
    FRAGMENT_SHADING_RATE_COMBINER_OP_MAX_EXT     = 38613_u32
    FRAGMENT_SHADING_RATE_COMBINER_OP_MUL_EXT     = 38614_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum HintTargetPGI : UInt32
    VERTEX_DATA_HINT_PGI       = 107050_u32
    VERTEX_CONSISTENT_HINT_PGI = 107051_u32
    MATERIAL_SIDE_HINT_PGI     = 107052_u32
    MAX_VERTEX_HINT_PGI        = 107053_u32

    def |(other : self) : self
      self.class.new(value | other.value)
    end

    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
end
