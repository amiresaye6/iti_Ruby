require_relative 'event'
require_relative 'event_router'
require_relative './handlers/console_handler'
require_relative './handlers/file_handler'
require_relative './handlers/stats_handler'
require_relative 'event_validator'

router = EventRouter.new

router.register(ConsoleHandler.new)
router.register(FileHandler.new)
router.register(StatsHandler.new)


loop do
  puts "\n=== LifeTrack ==="
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"
  print "\nChoose an option: "
  
  choice = gets.chomp

  break if choice == '5'

  event_types = {
    '1' => 'Work',
    '2' => 'Study',
    '3' => 'Exercise',
    '4' => 'Meal'
  }

  type = event_types[choice]

  if type.nil?
    puts "Invalid choice. Please pick 1-5."
    next
  end

  print "Description: "
  description = gets.chomp

  print "Duration (minutes): "
  duration = gets.chomp.to_i

  errors = EventValidator.validate(type, description, duration)

  if errors.any?
    puts "\n❌ Validation Failed:"
    errors.each { |err| puts "  - #{err}" }
    puts "Let's try that again."
    next
  end

  event = Event.new(type, description, duration, Time.now)

  router.dispatch(event)
end