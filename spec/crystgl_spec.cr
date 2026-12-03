require "./spec_helper"
require "glfw"

@[NoInline]
def abandon_gl_buffer
  buffer = GL::Buffer.new
  buffer.bind(GL::Buffer::Target::Array)
  buffer.unbind
  buffer.to_unsafe
end

@[NoInline]
def scrub_gl_stack : UInt64
  slots = StaticArray(UInt64, 256).new(0_u64)
  sum = 0_u64
  slots.each_with_index { |value, idx| sum &+= value &+ idx.to_u64 }
  sum
end

@[NoInline]
def owned_gl_vertex_array
  vao = GL::VertexArray.new
  vao.bind
  buffer = GL::Buffer.new
  buffer.bind(GL::Buffer::Target::Array)
  vao.define_attributes { vao.attribute(2, GL::DataType::Float, false) }
  buffer.unbind
  vao.unbind
  {vao, buffer.to_unsafe}
end

@[NoInline]
def owned_gl_framebuffer
  framebuffer = GL::Framebuffer.new
  target = GL::FramebufferTarget.new(LibGL::FRAMEBUFFER)
  target.bind_framebuffer(framebuffer)
  texture = GL::Texture.new
  texture.bind(GL::Texture::Target::Texture2D)
  texture.unbind
  target.framebuffer_texture2_d(LibGL::COLOR_ATTACHMENT0, LibGL::TEXTURE_2D, texture, 0)
  target.unbind
  {framebuffer, texture.to_unsafe}
end

it "uploads caller-selected buffer data and exposes the low-level API" do
  GLFW.run do
    GLFW.window_hint(GLFW::WindowHint::ContextVersionMajor, 3)
    GLFW.window_hint(GLFW::WindowHint::ContextVersionMinor, 3)
    GLFW.window_hint(GLFW::WindowHint::OpenGLProfile, ::GLFW::OpenGLProfile::Core)
    GLFW.window_hint(GLFW::WindowHint::OpenGLForwardCompat, true)
    GLFW.window_hint(GLFW::WindowHint::Visible, false)
    window = GLFW::Window.new(32, 32, "GL API spec")
    window.make_context_current
    GL.load { |name| GLFW.proc_address(name).pointer }
    context = GL::Context.current
    GL::Context.current = context
    disposable = GL::Buffer.new
    disposable.bind(GL::Buffer::Target::Array)
    disposable.unbind
    handle = disposable.to_unsafe
    other_context = GL::Context.new { |_name| Pointer(Void).null }
    GL::Context.current = other_context
    disposable.finalize
    other_context.collect_garbage
    expect_raises(Exception, "GL context must be current") { context.collect_garbage }
    other_context.close
    GL::Context.current = context
    LibGL.is_buffer(handle).should eq(1)
    context.collect_garbage
    LibGL.is_buffer(handle).should eq(0)
    disposable.finalize
    context.collect_garbage
    framebuffer, attached_texture = owned_gl_framebuffer
    10.times { GC.collect }
    context.collect_garbage
    LibGL.is_texture(attached_texture).should eq(1)
    framebuffer.delete
    10.times { GC.collect }
    context.collect_garbage
    LibGL.is_texture(attached_texture).should eq(0)
    vao, bound_buffer = owned_gl_vertex_array

    10.times { GC.collect }
    context.collect_garbage
    LibGL.is_buffer(bound_buffer).should eq(1)
    vao.delete
    10.times { GC.collect }
    context.collect_garbage
    LibGL.is_buffer(bound_buffer).should eq(0)
    abandoned = abandon_gl_buffer
    scrub_gl_stack.should be > 0_u64

    10.times { GC.collect }
    context.collect_garbage
    LibGL.is_buffer(abandoned).should eq(0)
    # Explicit deletion and finalization share one idempotent release path.
    program = GL::Program.new
    program.delete
    program.finalize
    context.collect_garbage
    context.get_error.should eq(LibGL::NO_ERROR)
    buffer = GL::Buffer.new
    begin
      buffer.bind(GL::Buffer::Target::Array) do |_, target|
        values = [1_f32, 7_f32, 9_f32, 3_f32]
        target.buffer_data(values, GL::Buffer::UsageHint::StaticDraw)
        actual = StaticArray(Float32, 4).new(0_f32)
        LibGL.get_buffer_sub_data(LibGL::ARRAY_BUFFER, 0_i64, 16_i64, actual.to_unsafe)
        actual.to_a.should eq(values)
        # Target operations address the currently bound buffer, without DSA.
        target.get_buffer_sub_data(0_i64, 16_i64, actual.to_unsafe.as(Void*))
        actual.to_a.should eq(values)
        GL::Context.current.get_error.should eq(LibGL::NO_ERROR)
      end
    ensure
      buffer.delete
      context.close
    end
  end
end

it "keeps only the currently bound element buffer reachable from a vertex array" do
  GLFW.run do
    GLFW.window_hint(GLFW::WindowHint::ContextVersionMajor, 3)
    GLFW.window_hint(GLFW::WindowHint::ContextVersionMinor, 3)
    GLFW.window_hint(GLFW::WindowHint::OpenGLProfile, ::GLFW::OpenGLProfile::Core)
    GLFW.window_hint(GLFW::WindowHint::OpenGLForwardCompat, true)
    GLFW.window_hint(GLFW::WindowHint::Visible, false)
    window = GLFW::Window.new(32, 32, "GL VAO retention spec")
    window.make_context_current
    GL.load { |name| GLFW.proc_address(name).pointer }
    GL::Context.open do |context|
      vao = GL::VertexArray.new
      vao.bind
      target = GL::Buffer::Target.new(LibGL::ELEMENT_ARRAY_BUFFER)
      # Rebinding a fresh element buffer used to append each one to the VAO's
      # references forever (and made every bind O(n)).
      last = nil
      500.times do
        buffer = GL::Buffer.new
        target.bind_buffer(buffer)
        last = buffer
      end
      vao.retained_count.should eq(1)
      # Deleting the bound element buffer detaches it, as GL does.
      last.not_nil!.delete
      vao.retained_count.should eq(0)
      # Attribute sources are replaced when attributes are redefined.
      source = GL::Buffer.new
      source.bind(GL::Buffer::Target::Array)
      3.times { vao.define_attributes { vao.attribute(2, GL::DataType::Float, false) } }
      vao.retained_count.should eq(1)
      source.unbind
      vao.unbind
      vao.delete
      context.collect_garbage
    end
    window.close
  end
end
