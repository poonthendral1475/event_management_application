class EventsController < ApplicationController
  before_action :set_event, only: %i[show destroy]


  def index
    @events = Event.all.includes(:category, :user, :tags)

    if params[:status] == "upcoming"
      @events = @events.upcoming
    elsif params[:status] == "past"
      @events = @events.past
    end

    if params[:category_id].present?
      @events = @events.where(category_id: params[:category_id])
    end

    if params[:tag_id].present?
      @events = @events.joins(:tags).where(tags: { id: params[:tag_id] })
    end

  end


  def show
    @event_tags = @event.tags
    @event_attendees = @event.event_attendees.includes(:user)
  end



  def new
    @event = Event.new
    @tags = Tag.all
  end


  def create
    @event = Event.new(event_params)

    if @event.save
      redirect_to @event, notice: "Event created successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end



  private

  def set_event
    @event = Event.find(params[:id])
  end


  def event_params
    params.require(:event).permit(:title, :description, :scheduled_at, :category_id, :user_id, tag_ids: [])
  end

end