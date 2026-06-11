class Event
  attr_reader :type, :description, :duration, :timestamp

  def initialize(type, description, duration)
    @type = type.upcase
    @description = description
    @duration = duration.to_i
    @timestamp = Time.now.strftime("%Y-%m-%d %H:%M")
  end
end 