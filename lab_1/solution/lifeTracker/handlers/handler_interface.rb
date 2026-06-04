class HandlerInterface
  def handle(event)
    raise NotImplementedError, "#{self.class} must implment this 'handler' method"
  end
end
