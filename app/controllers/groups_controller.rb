class GroupsController < ApplicationController

  def index
    @pagy, @groups = pagy(:countish, Group.order(:name), page: page, limit: 10)
  end

  private
  
  def page
    params.fetch(:page, 1).to_i
  end
end
