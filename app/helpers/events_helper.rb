module EventsHelper
  def formatted_event_date(event)
    event.scheduled_at.strftime("%B %d, %Y %l:%M %p")
  end
end
