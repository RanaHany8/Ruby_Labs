# stats_handler.rb
require_relative 'base_handler'

class StatsHandler < BaseHandler
  def initialize
    @counts = Hash.new(0)
    setup_at_exit_hook
  end

  def handle(event)
    @counts[event.type] += 1
  end

  private

  def setup_at_exit_hook
    at_exit do
      puts "\n=========================================="
      puts "=== LifeTrack Final Statistics Summary ==="
      puts "=========================================="
      if @counts.empty?
        puts "  No events logged in this session."
      else
        @counts.each do |type, count|
          puts "  #{type}: #{count} time(s)"
        end
      end
      puts "=========================================="
    end
  end
end