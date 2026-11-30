require "./lib_gl/types"
require "./lib_gl/constants/**"
require "./lib_gl/registry"

{% if flag?(:gles) %}
  @[Link("GLESv2")]
{% elsif flag?(:darwin) %}
  @[Link(framework: "OpenGL")]
{% else %}
  @[Link("GL")]
{% end %}
lib LibGL
end