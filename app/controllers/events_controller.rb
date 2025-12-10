class EventsController < ApplicationController
  before_action :set_group
  before_action :set_event, only: [:edit, :update, :destroy]

  def index
    @pagy, @events = pagy(:countish, @group.events.order(date: :asc), limit: 5, page: page)
  end

  def new
    @event = @group.events.new
  end

  def create
    @event = @group.events.new(resource_params)
    if @event.save
      flash.now[:notice] = "Event created successfully."
      render :create
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @event.update(resource_params)
      flash.now[:notice] = "Event updated successfully."
      render :update
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy
    redirect_to group_events_path(@group), notice: "Event deleted successfully."
  end

  private

  def set_group
    @group = Group.find(params[:group_id])
  end

  def set_event
    @event = @group.events.find(params[:id])
  end

  def page
    params.fetch(:page, 1).to_i
  end

  def resource_params
    params.require(:event).permit(:title, :description, :date, :allow_in_town_square)
  end
end