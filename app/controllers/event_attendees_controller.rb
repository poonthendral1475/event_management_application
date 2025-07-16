class EventAttendeesController < ApplicationController
  def create
    @event = Event.find(params[:event_id])

    user = User.find_by(id: params[:user_id])

    if user.nil?
      redirect_to @event, alert: "please user selected."
      return
    end

    @event_attendee = @event.event_attendees.build(user: user)

    if @event_attendee.save
      redirect_to @event, notice: "Registered successfully!"
    else
      redirect_to @event, alert: @event_attendee.errors.full_messages.to_sentence
    end
  end


  def destroy
    @event_attendee = EventAttendee.find(params[:id])
    event = @event_attendee.event
    @event_attendee.destroy
    redirect_to event, notice: "Registration cancelled."
  end
end
