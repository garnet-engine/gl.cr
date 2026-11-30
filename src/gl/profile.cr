require "../lib_gl"

module GL
  # Identifies the current native context's desktop OpenGL or OpenGL ES family.
  enum Profile
    Desktop
    GLES

    # Reads the version string from the current native context and identifies its API family.
    #
    # Raises when the driver provides no version string.
    def self.current : Profile
      pointer = LibGL.get_string(LibGL::VERSION)
      raise "A current GL context is required" if pointer.null?
      version = String.new(pointer)
      version.starts_with?("OpenGL ES") ? GLES : Desktop
    end
  end
end
