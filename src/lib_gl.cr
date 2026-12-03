require "./lib_gl/types"
require "./lib_gl/constants/**"
require "./lib_gl/registry"
require "./lib_gl/loader"

{% if flag?(:win32) || flag?(:gl_loader) %}
  require "./lib_gl/loader_entries"
{% end %}

{% if flag?(:gles) %}
  @[Link("GLESv2")]
{% elsif flag?(:win32) %}
  @[Link("opengl32")]
{% elsif flag?(:darwin) %}
  @[Link(framework: "OpenGL")]
{% else %}
  @[Link("GL")]
{% end %}
lib LibGL
end
