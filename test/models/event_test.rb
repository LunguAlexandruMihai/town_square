require "test_helper"

class EventTest < ActiveSupport::TestCase
  setup do
    @user = set_current_user
    @group = Group.create(name: "Sample Group", description: "A sample group for testing")
    @valid_attributes = {
      group: @group,
      title: "Test Event",
      description: "This a model test",
      date: "2026-12-25"
    }
  end

  test "should not save event without required fields" do
    event = Event.new
    assert_not event.save, "Saved the event without required fields"
  end

  test "should save event with all required fields" do
    event = Event.new(@valid_attributes)
    assert event.save, "Failed to save the event with all required fields"
  end

  test "should not save event without title" do
    event = Event.new(@valid_attributes.except(:title))
    assert_not event.save, "Saved the event without title"
  end

  test "should not save event without description" do
    event = Event.new(@valid_attributes.except(:description))
    assert_not event.save, "Saved the event without description"
  end

  test "should not save event without date" do
    event = Event.new(@valid_attributes.except(:date))
    assert_not event.save, "Saved the event without date"
  end

  test "should not save event with invalid date format" do
    event = Event.new(@valid_attributes.merge(date: "07-20-2025"))
    assert_not event.save, "Saved the event with invalid date format"
  end

  test "should not save event with non-existent date" do
    event = Event.new(@valid_attributes.merge(date: "2026-02-30"))
    assert_not event.save, "Saved the event with non-existent date"
  end

  test "should not save event with past date" do
    event = Event.new(@valid_attributes.merge(date: "2000-01-01"))
    assert_not event.save, "Saved the event with past date"
  end

  test "should belong to a group" do
    event = Event.new(@valid_attributes)
    assert event.save, "Failed to save the event with valid group"
    assert_equal @group, event.group, "Event does not belong to the correct group"
  end

  test "should belong to an author (user)" do
    event = Event.new(@valid_attributes)
    assert event.save, "Failed to save the event with valid author"
    assert_equal Current.user, event.author, "Event does not belong to the correct author"
  end

  test "should set author_name before saving" do
    event = Event.new(@valid_attributes)
    assert event.save, "Failed to save the event"
    assert_equal Current.user.full_name, event.author_name, "Event author_name not set correctly"
  end
end