class EventValidator
  def self.validate(type, description, duration)
    errors = []

    if description.length < 5
      errors << "Description is too short (minimum 5 characters)."
    elsif description.length > 100
      errors << "Description is too long (maximum 100 characters)."
    end

    if duration <= 0
      errors << "Duration must be greater than 0 minutes."
    elsif duration > 1440
      errors << "Duration cannot exceed 1440 minutes (24 hours)."
    end

    valid_types = ['Work', 'Study', 'Exercise', 'Meal']
    unless valid_types.include?(type)
      errors << "Invalid event type."
    end

    errors
  end
end