# file_handler.rb
require_relative 'base_handler'

class FileHandler < BaseHandler
  def initialize(file_path = "lifetrack.log")
    @file_path = file_path
  end

  def handle(event)
    File.open(@file_path, "a") do |file|
      file.puts "[#{event.timestamp}] #{event.type} — #{event.description} (#{event.duration} min)"
    end
  end
end