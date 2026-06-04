require_relative 'handler_interface'

class ConsoleHandler < HandlerInterface
  def handle(event)
    puts "\n[#{event.timestamp.strftime('%Y-%m-%d %H:%M')}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
    puts "✓ Event logged."
  end
end