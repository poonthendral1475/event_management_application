class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    @created_events = @user.events
    @event_attendees = @user.event_attendees
  end
end
