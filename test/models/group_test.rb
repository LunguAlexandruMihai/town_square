require "test_helper"

class GroupTest < ActiveSupport::TestCase
  setup do
    @valid_attributes = {
      name: "Test Group",
      description: "This is a test group"
    }
  end

  test "should not save group without required fields" do
    group = Group.new
    assert_not group.save, "Saved the group without required fields"
  end

  test "should save group with all required fields" do
    group = Group.new(@valid_attributes)
    assert group.save, "Failed to save the group with all required fields"
  end

  test "should not save group without name" do
    group = Group.new(@valid_attributes.except(:name))
    assert_not group.save, "Saved the group without name"
  end

  test "should not save group without description" do
    group = Group.new(@valid_attributes.except(:description))
    assert_not group.save, "Saved the group without description"
  end
end
