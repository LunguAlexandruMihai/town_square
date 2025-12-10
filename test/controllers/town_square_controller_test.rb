require "test_helper"

class TownSquareControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = log_in_test_user
    @group = Group.create!(name: "Community Group", description: "A group for community events")
    @event1 = Event.create!(group: @group, title: "Event 1", description: "First event", date: "2026-05-01", allow_in_town_square: true, author: @user)
    @event2 = Event.create!(group: @group, title: "Event 2", description: "Second event", date: "2026-04-15", allow_in_town_square: true, author: @user)
    @event3 = Event.create!(group: @group, title: "Event 3", description: "Third event", date: "2026-03-20", allow_in_town_square: false, author: @user)
  end

  test "should get index with allowed events" do
    get root_path
    assert_response :success
  end
end
