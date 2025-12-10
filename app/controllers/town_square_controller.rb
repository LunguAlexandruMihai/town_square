class TownSquareController < ApplicationController
  def index
    @pagy, @events = pagy(:countish, Event.where(allow_in_town_square: true).order(date: :asc), page: page, limit: 5)
  end

  private

  def page
    params.fetch(:page, 1).to_i
  end
end
