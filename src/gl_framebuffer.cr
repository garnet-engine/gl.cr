module GL
  enum FramebufferTarget : UInt32
    # Binds the default framebuffer for this target and clears its tracked reference.
    def unbind
      owner = Context.current
      entry = Proc(UInt32, UInt32, Nil).new(owner.address("glBindFramebuffer"), Pointer(Void).null)
      entry.call(value, 0_u32)
      owner.bind_reference("framebuffer:#{value}", nil)
      if value == LibGL::FRAMEBUFFER
        owner.bind_reference("framebuffer:#{LibGL::DRAW_FRAMEBUFFER}", nil)
        owner.bind_reference("framebuffer:#{LibGL::READ_FRAMEBUFFER}", nil)
      end
    end
  end
end
