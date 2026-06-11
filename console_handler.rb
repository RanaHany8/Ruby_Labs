# console_handler.rb
require_relative 'base_handler'

class ConsoleHandler < BaseHandler
  def handle(event)
    puts "\n[#{event.timestamp}] #{event.type} — #{event.description} (#{event.duration} min)"
    puts "✓ Event logged."
  end
end 