require "./shader"
module GL
  class ComputeShader < Shader
    @@stage = Shader::Stage::Compute
  end
end