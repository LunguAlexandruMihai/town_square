require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @valid_attributes = {
      first_name: "Jane",
      last_name: "Doe",
      email: "jane.doe@example.com",
      password: "password",
      password_confirmation: "password"
    }
  end

  test "should create user with valid attributes" do
    assert_difference("User.count") do
      post sign_up_path, params: { user: @valid_attributes }
      assert_redirected_to sign_in_path
      assert_equal "Account created successfully. Please sign in.", flash[:notice]
    end
  end

  test "should not create user with missing attributes" do
    assert_no_difference("User.count") do
      post sign_up_path, params: { user: @valid_attributes.except(:email) }
      assert_response :unprocessable_entity
    end
  end

  test "should not create user with password mismatch" do
    assert_no_difference("User.count") do
      post sign_up_path, params: { user: @valid_attributes.merge(password_confirmation: "wrongpassword") }
      assert_response :unprocessable_entity
    end
  end

  test "should not create user with duplicate email" do
    User.create!(@valid_attributes)
    assert_no_difference("User.count") do
      post sign_up_path, params: { user: @valid_attributes }
      assert_response :unprocessable_entity
    end
  end

  test "should not create user with invalid email format" do
    assert_no_difference("User.count") do
      post sign_up_path, params: { user: @valid_attributes.merge(email: "invalidemail") }
      assert_response :unprocessable_entity
    end
  end

  test "should not create user with missing first name" do
    assert_no_difference("User.count") do
      post sign_up_path, params: { user: @valid_attributes.except(:first_name) }
      assert_response :unprocessable_entity
    end
  end

  test "should not create user with missing last name" do
    assert_no_difference("User.count") do
      post sign_up_path, params: { user: @valid_attributes.except(:last_name) }
      assert_response :unprocessable_entity
    end
  end
end
