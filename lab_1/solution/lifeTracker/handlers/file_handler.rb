require_relative 'handler_interface'

class FileHandler < HandlerInterface
  def initialize(filename = "lifetrack.log")
    @filename = filename
  end

  def handle(event)
    File.open(@filename, 'a') do |file|
      file.puts("[#{event.timestamp}] #{event.type} | #{event.duration}m | #{event.description}")
    end
  end
end