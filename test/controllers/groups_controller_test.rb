require "test_helper"

class GroupsControllerTest < ActionDispatch::IntegrationTest
  setup do
    log_in_test_user
    Group.delete_all
    @group1 = Group.create!(name: "Alpha Group", description: "First group")
    @group2 = Group.create!(name: "Beta Group", description: "Second group")
  end

  test "should get index with paginated groups" do
    get groups_url
    assert_response :success
  end
end
