# stats_handler.rb
require_relative 'handler_interface'

class StatsHandler < HandlerInterface
  def initialize
    @total_minutes = 0
    @event_counts = Hash.new(0)
    at_exit { print_summary }
  end

  def handle(event)
    @total_minutes += event.duration.to_i
    @event_counts[event.type] += 1
  end

  private

  def print_summary
    puts "\n=== LifeTrack Session Summary ==="
    puts "Total time logged: #{@total_minutes} minutes"
    @event_counts.each do |type, count|
      puts "- #{type}: #{count} session(s)"
    end
    puts "================================="
  end
end