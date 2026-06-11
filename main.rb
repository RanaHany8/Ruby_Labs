# main.rb
require_relative 'event'
require_relative 'event_router'
require_relative 'console_handler'
require_relative 'file_handler'
require_relative 'stats_handler'

router = EventRouter.new
router.register_handler(ConsoleHandler.new)
router.register_handler(FileHandler.new)
router.register_handler(StatsHandler.new)

OPTIONS = {
  1 => "WORK",
  2 => "STUDY",
  3 => "EXERCISE",
  4 => "MEAL"
}

puts "=== LifeTrack ==="

loop do
  puts "\n1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"
  puts
  print "Choose an option: "
  
  choice = gets.chomp.to_i

  if choice == 5
    puts "Exiting LifeTrack... Goodbye!"
    break
  elsif OPTIONS.key?(choice)
    type = OPTIONS[choice]
    
    print "Description: "
    description = gets.chomp
    
    print "Duration (minutes): "
    duration = gets.chomp.to_i

    event = Event.new(type, description, duration)
    router.dispatch(event)
  else
    puts "Invalid option. Please try again."
  end
end