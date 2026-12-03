# Generate GL/GLES bindings and receiver methods from the Khronos XML registry.
require "json"
require "xml"
require "digest/sha256"
require "set"

module GLGenerator
  extend self
  PRIMITIVE = {"void" => "Void", "GLenum" => "UInt32", "GLboolean" => "UInt8", "GLbitfield" => "UInt32", "GLbyte" => "Int8", "GLshort" => "Int16", "GLint" => "Int32", "GLsizei" => "Int32", "GLubyte" => "UInt8", "GLushort" => "UInt16", "GLuint" => "UInt32", "GLfloat" => "Float32", "GLclampf" => "Float32", "GLdouble" => "Float64", "GLclampd" => "Float64", "GLchar" => "UInt8", "GLcharARB" => "UInt8", "GLhalfNV" => "UInt16", "GLfixed" => "Int32", "GLclampx" => "Int32", "GLintptr" => "LibGL::IntPtr", "GLsizeiptr" => "LibGL::IntPtr", "GLintptrARB" => "LibGL::IntPtr", "GLsizeiptrARB" => "LibGL::IntPtr", "GLint64" => "Int64", "GLuint64" => "UInt64", "GLint64EXT" => "Int64", "GLuint64EXT" => "UInt64", "GLsync" => "Pointer(Void)", "GLeglClientBufferEXT" => "Pointer(Void)", "GLeglImageOES" => "Pointer(Void)", "GLvdpauSurfaceNV" => "LibGL::IntPtr", "GLhandleARB" => "LibGL::HandleARB", "struct _cl_context" => "Void", "struct _cl_event" => "Void", "GLDEBUGPROC" => "LibGL::Debugproc", "GLDEBUGPROCARB" => "LibGL::Debugproc", "GLDEBUGPROCKHR" => "LibGL::Debugproc", "GLDEBUGPROCAMD" => "LibGL::DebugprocAMD", "GLVULKANPROCNV" => "LibGL::VulkanProcNV"}

  def snake(value : String) : String
    value.gsub(/(.)([A-Z][a-z]+)/, "\\1_\\2").gsub(/([a-z0-9])([A-Z])/, "\\1_\\2").downcase
  end

  def safe(value : String) : String
    %w(in out type end begin class module alias select pointerof).includes?(value) ? value + "_" : value
  end

  def child_text(node : XML::Node, name : String) : String
    node.xpath_string("string(#{name})")
  end

  def typ(node : XML::Node) : String
    text = node.content
    name = child_text(node, "name")
    text = text[0...text.rindex(name).not_nil!].strip.gsub(/\bconst\b/, "").strip
    stars = text.count('*')
    type = PRIMITIVE[text.delete('*').strip]
    stars.times { type = "Pointer(#{type})" }
    type
  end

  DELETIONS = {"Buffer" => "glDeleteBuffers", "Texture" => "glDeleteTextures", "VertexArray" => "glDeleteVertexArrays", "Program" => "glDeleteProgram", "Shader" => "glDeleteShader", "Framebuffer" => "glDeleteFramebuffers", "Renderbuffer" => "glDeleteRenderbuffers", "Sampler" => "glDeleteSamplers", "Query" => "glDeleteQueries", "ProgramPipeline" => "glDeleteProgramPipelines", "TransformFeedback" => "glDeleteTransformFeedbacks", "Sync" => "glDeleteSync", "MemoryObject" => "glDeleteMemoryObjectsEXT", "Semaphore" => "glDeleteSemaphoresEXT"}

  def generate
    base = Path[__DIR__].parent
    registry = base / "tools/registry/gl.xml"
    root = XML.parse(File.read(registry))
    classes = ["buffer", "texture", "shader", "program", "framebuffer", "renderbuffer", "vertex array", "query", "sampler", "transform feedback", "program pipeline", "display list", "sync", "perf query id", "perf query handle"].to_h { |name| {name, name.split.map(&.capitalize).join} }
    overrides = JSON.parse(File.read(base / "tools/receivers.json")).as_h
    extra_types = overrides.values.to_h { |value| {value["type"].as_s, PRIMITIVE[value["native_type"].as_s]} }
    old = %w(Buffer Texture Shader Program VertexArray)
    groups = {"BufferTargetARB" => "Buffer::Target", "TextureTarget" => "Texture::Target", "FramebufferTarget" => "FramebufferTarget", "RenderbufferTarget" => "RenderbufferTarget", "QueryTarget" => "QueryTarget", "TransformFeedbackTarget" => "TransformFeedbackTarget"}
    methods = {} of String => Array(String)
    coverage = [] of Hash(String, String)
    raw = ["# Generated additional native declarations; see tools/registry/gl.xml.", "lib LibGL"]
    existing = Dir.glob((base / "src/lib_gl/**/*.cr").to_s).reject { |p| File.basename(p) == "registry.cr" }.map { |p| File.read(p) }.join("\n")
    native_names = JSON.parse(File.read(base / "tools/native_names.json")).as_h
    raw.concat(["  {% if flag?(:darwin) %}", "    alias HandleARB = Pointer(Void)", "  {% else %}", "    alias HandleARB = UInt32", "  {% end %}", "  alias DebugprocAMD = (UInt32, UInt32, UInt32, Int32, UInt8*, Void* -> Void)", "  alias VulkanProcNV = (-> Void)"])
    known_constants = existing.scan(/^  (\w+) = /m).map { |m| m[1] }.to_set
    enum_groups = {} of String => Hash(String, Int128)
    constants = {} of String => Int128
    root.xpath_nodes("/registry/enums/enum").each do |enum_node|
      value = enum_node["value"].to_i128(prefix: true)
      label = enum_node["name"][3..]
      label = "TYPE_" + label unless label[0].letter?
      constants[label] = value
      (enum_node["group"]? || "").split(',').each do |group|
        next if group.empty?
        (enum_groups[group] ||= {} of String => Int128)[label] = value
      end
    end
    constants.each do |label, value|
      next if known_constants.includes?(label)
      suffix = value < 0 ? "i32" : value > 0xffffffff ? "u64" : "u32"
      raw << "  #{label} = #{value}_#{suffix}"
    end
    enum_lines = ["# Generated native parameter groups. Integer escape values remain accepted.", "module GL::Enums"]
    enum_groups.each do |group, values|
      unsigned = values.values.min >= 0
      bits = values.values.max > 0xffffffff ? 64 : 32
      scalar = "#{unsigned ? "UInt" : "Int"}#{bits}"
      suffix = "#{unsigned ? "u" : "i"}#{bits}"
      enum_lines << "  enum #{group} : #{scalar}"
      values.each { |label, value| enum_lines << "    #{label} = #{value}_#{suffix}" }
      enum_lines.concat(["    def |(other : self) : self", "      self.class.new(value | other.value)", "    end", "    def &(other : self) : self", "      self.class.new(value & other.value)", "    end", "  end"])
    end
    enum_lines << "end"
    File.write(base / "src/gl_enums.cr", enum_lines.join("\n") + "\n")
    # opengl32.lib exports only OpenGL 1.0/1.1; loader builds resolve the rest at run time.
    exported = root.xpath_nodes("/registry/feature[@api='gl'][@name='GL_VERSION_1_0' or @name='GL_VERSION_1_1']/require/command").map(&.["name"]).to_set
    entries = ["# Generated by tools/generate_api.cr from tools/registry/gl.xml. Do not edit.",
               "#",
               "# Loader builds (Windows, or `-Dgl_loader`) define every command newer than",
               "# OpenGL 1.1 here. Each one resolves its entry point through `GL::Loader`",
               "# on first use, so `LibGL` calls keep working without a link-time export."]
    slot = 0
    root.xpath_nodes("/registry/commands/command").each do |command|
      proto = command.xpath_node("proto").not_nil!
      native = child_text(proto, "name")
      method = snake(native[2..])
      params = command.xpath_nodes("param").to_a
      result = typ(proto)
      native_name = native_names[native]?.try(&.as_s) || method
      raw_params = params.map { |p| "#{safe(snake(child_text(p, "name")))} : #{typ(p)}" }
      raw << "  fun #{native_name} = #{native}(#{raw_params.join(", ")}) : #{result}"
      unless exported.includes?(native)
        # Callback parameters cross as plain function pointers.
        callback = ->(type : String) { type.starts_with?("LibGL::Debugproc") || type == "LibGL::VulkanProcNV" }
        entry_params = params.map { |p| {safe(snake(child_text(p, "name"))), typ(p)} }
        entry_types = entry_params.map { |_, type| callback.call(type) ? "Pointer(Void)" : type }
        entry_args = entry_params.map { |name, type| callback.call(type) ? "#{name}.pointer" : name }
        entry_result = callback.call(result) ? "Pointer(Void)" : result
        entry_proc = "Proc(#{(entry_types + [entry_result == "Void" ? "Nil" : entry_result]).join(", ")})"
        entry_call = "#{entry_proc}.new(GL::Loader.command(#{slot}, \"#{native}\"), Pointer(Void).null).call(#{entry_args.join(", ")})"
        entry_call = "#{result}.new(#{entry_call}, Pointer(Void).null)" if entry_result != result
        entries << "fun #{native}(#{entry_params.map { |n, t| "#{n} : #{t}" }.join(", ")})#{result == "Void" ? "" : " : #{result}"}"
        entries << "  #{entry_call}"
        entries << "end"
        slot += 1
      end
      receiver = "Context"
      index : Int32? = nil
      if first = params.first?
        if target = classes[first["class"]? || ""]?
          if ["UInt32", "Pointer(Void)"].includes?(typ(first))
            receiver, index = target, 0
          end
        elsif target = groups[first["group"]? || ""]?
          receiver, index = target, 0 if typ(first) == "UInt32"
        end
      end
      if override = overrides[native]?
        receiver, index = override["type"].as_s, override["parameter"].as_i
      end
      unless receiver == "Context" || groups.values.includes?(receiver)
        stem = snake(receiver)
        method = method.sub(Regex.new("(^|_)(?:named_)?#{stem}(?=_|$)"), "\\1").strip('_').gsub("__", "_")
      end
      args = [] of String
      calls = [] of String
      native_types = [] of String
      params.each_with_index do |param, i|
        type = typ(param)
        native_types << type
        name = safe(snake(child_text(param, "name")))
        if i == index
          calls << (groups.values.includes?(receiver) ? "value" : "to_unsafe")
          next
        end
        param_class = classes[param["class"]? || ""]?
        public_type = param_class && ["UInt32", "Pointer(Void)"].includes?(type) ? "GL::" + param_class : type
        group = (param["group"]? || "").split(',')[0]
        if public_type == type && type == "UInt32" && enum_groups.has_key?(group) && enum_groups[group].values.max <= 0xffffffff
          public_type = "GL::Enums::#{group} | UInt32"
          call = "(#{name}.is_a?(::Enum) ? #{name}.value.to_u32 : #{name})"
        else
          call = public_type != type ? name + ".to_unsafe" : name
        end
        args << "#{name} : #{public_type}"
        calls << call
      end
      return_class = classes[proto["class"]? || ""]? || {"glCreateShaderObjectARB" => "ShaderObjectARB", "glCreateProgramObjectARB" => "ProgramObjectARB"}[native]?
      public_result = return_class || (result == "UInt8" && child_text(proto, "ptype") == "GLboolean" ? "Bool" : result)
      expression = "__gl_entry.call(#{calls.join(", ")})"
      if return_class
        expression = "#{return_class}.wrap(#{expression}, self.context, owned: #{native.starts_with?("glCreate") || native.starts_with?("glFence")})"
      elsif public_result == "Bool"
        expression += " != 0"
      end
      if DELETIONS[receiver]? == native && method == "delete"
        (methods[receiver] ||= [] of String) << "    def delete : Nil\n      super\n    end"
        coverage << {"command" => native, "receiver" => receiver, "method" => method}
        next
      end
      proc_type =
        "Proc(#{(native_types + [result == "Void" ? "Nil" : result]).join(", ")})"
      references = args.select { |arg| arg.includes?(" : GL::") && !arg.includes?("GL::Enums::") }.map { |arg| arg.split(" : ")[0] }
      retention = ""
      if DELETIONS.has_key?(receiver) && (native.includes?("Attach") || native.includes?("VertexArrayVertexBuffer") || native.includes?("VertexArrayElementBuffer") || native.includes?("NamedFramebufferTexture") || native.includes?("NamedFramebufferRenderbuffer") || native.starts_with?("glTextureBuffer"))
        retention = references.map do |arg|
          # Binding points hold one resource each: a rebind replaces it
          # instead of accumulating every resource ever bound.
          if native.includes?("VertexArrayElementBuffer")
            "      retain_slot(GL::Context::ELEMENT_SLOT, #{arg})\n"
          elsif native.includes?("VertexArrayVertexBuffer")
            "      retain_slot(\"vertex_buffer:\#{bindingindex}\", #{arg})\n"
          elsif native.starts_with?("glTextureBuffer")
            "      retain_slot(\"texture_buffer\", #{arg})\n"
          elsif native.includes?("NamedFramebuffer") && args.any?(&.starts_with?("attachment "))
            "      retain_slot(\"attachment:\#{attachment}\", #{arg})\n"
          else
            "      retain(#{arg})\n"
          end
        end.join
      end
      if native == "glBindVertexArray"
        retention += "      context.bind_reference(\"vertex_array\", self)\n      @bound = true\n"
      elsif native == "glUseProgram"
        retention += "      context.bind_reference(\"program\", self)\n"
      elsif native == "glBindTexture"
        retention += "      context.bind_reference(context.texture_binding_key(value), texture)\n"
      elsif native.starts_with?("glBindBuffer") && references.includes?("buffer")
        retention += "      context.bind_reference(\"buffer:\#{value}\", buffer)\n"
        retention += "      context.bound_reference(\"vertex_array\").try(&.retain_slot(GL::Context::ELEMENT_SLOT, buffer)) if value == LibGL::ELEMENT_ARRAY_BUFFER\n"
      elsif native.starts_with?("glBindFramebuffer") && references.includes?("framebuffer")
        retention += "      context.bind_reference(\"framebuffer:\#{value}\", framebuffer)\n"
        retention += "      context.bind_reference(\"framebuffer:\#{LibGL::DRAW_FRAMEBUFFER}\", framebuffer) if value == LibGL::FRAMEBUFFER\n"
      elsif native.starts_with?("glFramebuffer") && (references.includes?("texture") || references.includes?("renderbuffer"))
        references.each do |arg|
          retention += if args.any?(&.starts_with?("attachment "))
                         "      context.bound_reference(\"framebuffer:\#{value == LibGL::FRAMEBUFFER ? LibGL::DRAW_FRAMEBUFFER : value}\").try(&.retain_slot(\"attachment:\#{attachment}\", #{arg}))\n"
                       else
                         "      context.bound_reference(\"framebuffer:\#{value == LibGL::FRAMEBUFFER ? LibGL::DRAW_FRAMEBUFFER : value}\").try(&.retain(#{arg}))\n"
                       end
        end
      end
      definition =
        "    # #{native}\n    def #{method}(#{args.join(", ")}) : #{public_result == "Void" ? "Nil" : public_result}\n      __gl_entry = #{proc_type}.new(self.context.address(\"#{native}\"), Pointer(Void).null)\n#{retention}      #{expression}\n    ensure\n      GL.keep_alive({self#{args.empty? ? "" : ", " + args.map { |arg| arg.split(" : ")[0] }.join(", ")}})\n    end"
      (methods[receiver] ||= [] of String) << definition
      coverage << {"command" => native, "receiver" => receiver, "method" => method}
    end
    raw << "end"
    File.write(base / "src/lib_gl/registry.cr", raw.join("\n") + "\n")
    File.write(base / "src/lib_gl/loader_entries.cr", entries.join("\n") + "\n")
    lines = ["# Generated from the Khronos registry. No context creation or implicit binding.", "module GL"]
    (classes.values + extra_types.keys + groups.values + ["Context"]).uniq.sort.each do |receiver|
      kind = groups.values.includes?(receiver) ? "enum" : receiver == "Shader" ? "abstract class" : "class"
      lines << "  #{kind} #{receiver}#{kind == "enum" ? " : UInt32" : ""}"
      if kind == "enum"
        lines << "    None = 0_u32" unless receiver.includes?("::")
        lines << "    private def context : Context\n      Context.current\n    end"
      elsif receiver != "Context"
        deletion = DELETIONS[receiver]?
        lines << "    include OwnedResource" if deletion
        unless old.includes?(receiver)
          type = extra_types[receiver]? || (receiver == "Sync" ? "Pointer(Void)" : "UInt32")
          setup = deletion ? "\n      @owned = false\n      prepare_deletion(\"#{deletion}\", @id, #{%w(Program Shader Sync).includes?(receiver)})" : ""
          lines << "    getter id : #{type}\n    def initialize(@id)#{setup}\n    end\n    def to_unsafe : #{type}\n      #{deletion ? "ensure_alive!" : ""}\n      id\n    end"
        end
        if deletion && !old.includes?(receiver) && receiver != "Sync"
          create = deletion.sub("glDelete", receiver == "MemoryObject" ? "glCreate" : "glGen")
          lines << "    def initialize(context : Context = Context.current)\n      @native_context = context\n      @id = 0_u32\n      @owned = true\n      entry = Proc(Int32, Pointer(UInt32), Nil).new(context.address(\"#{create}\"), Pointer(Void).null)\n      entry.call(1, pointerof(@id))\n      prepare_deletion(\"#{deletion}\", @id)\n    end"
        end
        unless deletion
          lines << "    property native_context : Context? = nil\n    private def context : Context\n      native_context || Context.current\n    end"
        end
        lines << "    protected def initialize(@id : UInt32)\n      @owned = false\n      prepare_deletion(\"#{deletion}\", @id, true)\n    end" if %w(Program Shader).includes?(receiver)
        target = receiver == "Shader" ? "NativeShader" : "self"
        lines << "    def self.wrap(handle, context : Context = Context.current, *, owned : Bool = false)\n      context.ensure_current!\n      #{target}.new(handle).tap do |object|\n        object.native_context = context\n        #{deletion ? "object.owned = owned" : "raise \"Ownership is unavailable for #{receiver}\" if owned"}\n      end\n    end"
      end
      lines.concat(methods[receiver]? || [] of String) << "  end"
    end
    lines.concat(["  class NativeShader < Shader\n  end", "end"])
    File.write(base / "src/gl_generated.cr", lines.join("\n\n") + "\n")
    File.write(base / "tools/coverage.json", {registry_sha256: Digest::SHA256.hexdigest(File.read(registry)), commands: coverage}.to_pretty_json(indent: "  ") + "\n")
    paths = %w(src/gl_generated.cr src/lib_gl/registry.cr src/lib_gl/loader_entries.cr src/gl_enums.cr).map { |p| (base / p).to_s }
    raise "Crystal formatting failed" unless Process.run("crystal", ["tool", "format"] + paths, output: STDOUT, error: STDERR).success?
    puts "#{coverage.size} commands generated; #{methods.size} receiver types"
  end
end

GLGenerator.generate
