module GL
  # Reports that the current context's resolver did not provide an entry point.
  class UnsupportedCommand < Exception
  end

  # Reports whether `LibGL` commands newer than OpenGL 1.1 dispatch through
  # `GL::Loader` instead of link-time exports.
  #
  # This is true on Windows, where `opengl32.lib` exports only OpenGL 1.1, and
  # in any build compiled with `-Dgl_loader`.
  def self.loader? : Bool
    {% if flag?(:win32) || flag?(:gl_loader) %}
      true
    {% else %}
      false
    {% end %}
  end

  # Installs *resolver* as the process-wide entry-point resolver.
  #
  # Call it with a native context current, before the first GL call, passing
  # the windowing host's lookup, for example
  # `GL.load { |name| GLFW.proc_address(name).pointer }`. The resolver returns
  # a null pointer for an unavailable command. Loading discards every
  # previously resolved entry point, so call it again after switching to a
  # context with a different pixel format or driver.
  #
  # On loader builds (see `.loader?`) `LibGL` calls and the default
  # `GL::Context` dispatcher resolve through this resolver. Elsewhere `LibGL`
  # keeps linking directly and the resolver only serves `.proc_address`.
  def self.load(&resolver : String -> Void*) : Nil
    Loader.install(resolver)
  end

  # Installs the platform's own resolver: `wglGetProcAddress` with a
  # `GetProcAddress(opengl32.dll)` fallback on Windows, the GL library's
  # exported symbols elsewhere.
  def self.load : Nil
    Loader.install(nil)
  end

  # Resolves *name* through the installed resolver, or the platform resolver
  # when none is installed. Returns a null pointer if the command is unavailable.
  def self.proc_address(name : String) : Void*
    Loader.resolve(name)
  end

  # Caches the entry points that loader-build `LibGL` commands call.
  #
  # Generated commands each own a numbered slot. The first call through a slot
  # resolves the command by name; later calls reuse the cached pointer until
  # the next `GL.load`.
  module Loader
    @@resolver : Proc(String, Void*)? = nil
    @@slots = Pointer(Void*).null
    @@capacity = 0
    @@lock = Thread::Mutex.new

    # :nodoc:
    def self.install(resolver : Proc(String, Void*)?) : Nil
      @@lock.synchronize do
        @@resolver = resolver
        @@capacity = 0
        @@slots = Pointer(Void*).null
      end
    end

    # Resolves *name* without caching. Returns a null pointer if it is unavailable.
    def self.resolve(name : String) : Void*
      if resolver = @@resolver
        resolver.call(name)
      else
        platform_address(name)
      end
    end

    # Returns the cached entry point for *slot*, resolving *name* on first use.
    #
    # Raises `GL::UnsupportedCommand` if the resolver cannot provide it.
    def self.entry(slot : Int32, name : String) : Void*
      pointer = entry?(slot, name)
      raise UnsupportedCommand.new("#{name} is unavailable from the GL loader") if pointer.null?
      pointer
    end

    # Returns the cached entry point for *slot*, resolving *name* on first use,
    # or a null pointer if the resolver cannot provide it.
    def self.entry?(slot : Int32, name : String) : Void*
      slots = @@slots
      if slot < @@capacity
        pointer = slots[slot]
        return pointer unless pointer.null?
      end
      pointer = resolve(name)
      store(slot, pointer) unless pointer.null?
      pointer
    end

    # :nodoc:
    # Entry point for the generated `LibGL` commands. Crystal calls `lib` funs
    # without unwinding support, so an exception could not reach the caller's
    # `rescue` or `ensure`: an unavailable command ends the process instead,
    # as a missing link-time export would.
    def self.command(slot : Int32, name : String) : Void*
      pointer = entry?(slot, name)
      if pointer.null?
        abort "GL loader: #{name} is unavailable. Call GL.load with the native context current, " \
              "and check that the context provides this command."
      end
      pointer
    end

    private def self.store(slot : Int32, pointer : Void*) : Nil
      @@lock.synchronize do
        if slot >= @@capacity
          # Readers may still hold the old table, so grow into a fresh copy
          # and publish it before the larger capacity.
          capacity = Math.max(Math.max(slot + 1, @@capacity * 2), 64)
          slots = Pointer(Void*).malloc(capacity)
          slots.copy_from(@@slots, @@capacity) if @@capacity > 0
          @@slots = slots
          @@capacity = capacity
        end
        @@slots[slot] = pointer
      end
    end

    # Resolves *name* with the platform's own lookup.
    def self.platform_address(name : String) : Void*
      {% if flag?(:win32) %}
        pointer = LibGLLoader.wglGetProcAddress(name)
        # wglGetProcAddress returns small sentinel values instead of null on
        # some drivers, and nothing for the OpenGL 1.1 exports.
        unless {0_u64, 1_u64, 2_u64, 3_u64, UInt64::MAX}.includes?(pointer.address)
          return pointer
        end
        LibGLLoader.GetProcAddress(opengl32, name)
      {% elsif flag?(:wasm32) %}
        LibGLLoader.emscripten_webgl_get_proc_address(name)
      {% else %}
        library = gl_library
        library.null? ? Pointer(Void).null : LibGLLoader.dlsym(library, name)
      {% end %}
    end

    {% if flag?(:win32) %}
      @@opengl32 = Pointer(Void).null

      private def self.opengl32 : Void*
        @@opengl32 = LibGLLoader.LoadLibraryA("opengl32.dll") if @@opengl32.null?
        @@opengl32
      end
    {% elsif !flag?(:wasm32) %}
      @@gl_library = Pointer(Void).null

      # Opens the GL library itself rather than searching the whole process,
      # which on loader builds would find the generated commands first.
      private def self.gl_library : Void*
        if @@gl_library.null?
          {% if flag?(:darwin) %}
            path = "/System/Library/Frameworks/OpenGL.framework/OpenGL"
          {% elsif flag?(:android) %}
            path = "libGLESv2.so"
          {% elsif flag?(:gles) %}
            path = "libGLESv2.so.2"
          {% else %}
            path = "libGL.so.1"
          {% end %}
          @@gl_library = LibGLLoader.dlopen(path, 1)
        end
        @@gl_library
      end
    {% end %}
  end
end

{% if flag?(:win32) %}
  @[Link("opengl32")]
{% end %}
lib LibGLLoader
  {% if flag?(:win32) %}
    fun wglGetProcAddress(name : UInt8*) : Void*
    fun LoadLibraryA(name : UInt8*) : Void*
    fun GetProcAddress(library : Void*, name : UInt8*) : Void*
  {% elsif flag?(:wasm32) %}
    # Needs `-sGL_ENABLE_GET_PROC_ADDRESS` at link time.
    fun emscripten_webgl_get_proc_address(name : UInt8*) : Void*
  {% else %}
    fun dlopen(path : UInt8*, mode : Int32) : Void*
    fun dlsym(handle : Void*, name : UInt8*) : Void*
  {% end %}
end
