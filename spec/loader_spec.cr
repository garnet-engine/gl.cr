require "./spec_helper"

# Fake entry points for a resolver that needs no GPU or native context.
module FakeGL
  class_property generated = 0_u32
  class_property calls = 0

  def self.gen_vertex_arrays : Void*
    ->(count : Int32, ids : Pointer(UInt32)) {
      FakeGL.calls += 1
      count.times { |index| ids[index] = FakeGL.generated + index.to_u32 + 1 }
      nil
    }.pointer
  end

  def self.string_i : Void*
    ->(_name : UInt32, index : UInt32) { "fake extension #{index}".to_unsafe }.pointer
  end
end

describe GL::Loader do
  after_each { GL.load }

  it "resolves names through the installed proc-address function" do
    requested = [] of String
    GL.load do |name|
      requested << name
      name == "glGenVertexArrays" ? FakeGL.gen_vertex_arrays : Pointer(Void).null
    end

    GL.proc_address("glGenVertexArrays").should eq(FakeGL.gen_vertex_arrays)
    GL.proc_address("glMissingCommand").null?.should be_true
    requested.should eq(["glGenVertexArrays", "glMissingCommand"])
  end

  it "caches slot entries until the next load" do
    lookups = 0
    GL.load do |name|
      lookups += 1
      name == "glGenVertexArrays" ? FakeGL.gen_vertex_arrays : Pointer(Void).null
    end

    3.times { GL::Loader.entry(200, "glGenVertexArrays").should eq(FakeGL.gen_vertex_arrays) }
    lookups.should eq(1)

    GL.load { |_name| FakeGL.string_i }
    GL::Loader.entry(200, "glGetStringi").should eq(FakeGL.string_i)
    GL::Loader.entry(3, "glGetStringi").should eq(FakeGL.string_i)
  end

  it "raises UnsupportedCommand when the resolver has no entry point" do
    GL.load { |_name| Pointer(Void).null }
    GL::Loader.entry?(0, "glGenVertexArrays").null?.should be_true
    expect_raises(GL::UnsupportedCommand, "glGenVertexArrays is unavailable from the GL loader") do
      GL::Loader.entry(0, "glGenVertexArrays")
    end
  end

  it "serves the default GL::Context dispatcher on loader builds" do
    GL.load { |name| name == "glGenVertexArrays" ? FakeGL.gen_vertex_arrays : Pointer(Void).null }
    previous = GL::Context.current
    context = GL::Context.new { |name| GL.proc_address(name) }
    GL::Context.current = context
    begin
      context.address("glGenVertexArrays").should eq(FakeGL.gen_vertex_arrays)
      expect_raises(GL::UnsupportedCommand) { context.address("glGetStringi") }
    ensure
      context.close
      GL::Context.current = previous
    end
  end

  {% if flag?(:win32) || flag?(:gl_loader) %}
    it "dispatches LibGL commands newer than OpenGL 1.1 through the loader" do
      GL.loader?.should be_true
      GL.load do |name|
        case name
        when "glGenVertexArrays" then FakeGL.gen_vertex_arrays
        when "glGetStringi"      then FakeGL.string_i
        else                          Pointer(Void).null
        end
      end

      FakeGL.generated = 40_u32
      ids = StaticArray(UInt32, 3).new(0_u32)
      LibGL.gen_vertex_arrays(3, ids.to_unsafe)
      ids.to_a.should eq([41_u32, 42_u32, 43_u32])
      LibGL.gen_vertex_arrays(1, out single)
      single.should eq(41_u32)
      FakeGL.calls.should eq(2)
      String.new(LibGL.get_string_i(LibGL::EXTENSIONS, 7_u32)).should eq("fake extension 7")
    end
  {% else %}
    it "keeps direct linking outside loader builds" do
      GL.loader?.should be_false
    end
  {% end %}
end
