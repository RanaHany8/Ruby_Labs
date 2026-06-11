# base_handler.rb
class BaseHandler
  def handle(event)
    raise NotImplementedError, "#{self.class} must implement the 'handle' method."
  end
end