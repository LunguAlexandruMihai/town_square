require "test_helper"

class EventsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = log_in_test_user
    @group = Group.create!(name: "Test Group", description: "A group for testing events")
    @valid_event_params = {
      group_id: @group.id,
      title: "Sample Event",
      description: "This is a sample event for testing",
      date: "2026-07-15",
      author: @user,
    }
  end

  test "should get index with paginated groups" do
    get group_events_url(@group)
    assert_response :success
  end

  test "should create event with valid parameters" do
    assert_difference("Event.count") do
      post group_events_url(@group, format: :turbo_stream), params: { event: @valid_event_params }
      assert_response :success
      assert_equal "Event created successfully.", flash[:notice]
    end
  end

  test "should not create event with invalid parameters" do
    assert_no_difference("Event.count") do
      post group_events_url(@group), params: { event: @valid_event_params.except(:title) }
      assert_response :unprocessable_entity
    end
  end

  test "should update event with valid parameters" do
    event = Event.create!(@valid_event_params)
    patch group_event_url(@group, event, format: :turbo_stream), params: { event: { title: "Updated Event Title" } }
    assert_equal "Event updated successfully.", flash[:notice]
    assert_response :success
    event.reload
    assert_equal "Updated Event Title", event.title
  end

  test "should not update event with invalid parameters" do
    event = Event.create!(@valid_event_params)
    patch group_event_url(@group, event), params: { event: { date: "invalid-date" } }
    assert_response :unprocessable_entity
    event.reload
    assert_not_equal "invalid-date", event.date
  end

  test "should destroy event" do
    event = Event.create!(@valid_event_params)
    assert_difference("Event.count", -1) do
      delete group_event_url(@group, event)
      assert_redirected_to group_events_path(@group)
      assert_equal "Event deleted successfully.", flash[:notice]
    end
  end

  test "should handle non-existent group" do
    get group_events_url("invalid-group")

    assert_response :not_found
  end
end
