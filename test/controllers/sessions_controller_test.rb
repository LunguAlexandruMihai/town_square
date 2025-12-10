require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(first_name: "John", last_name: "Doe", email: "john.doe@joedoe.com", password: "password", password_confirmation: "password")
  end

  test "should create session with valid credentials" do
    post sign_in_path, params: { email: @user.email, password: "password" }
    assert_response :redirect
    assert_not_nil cookies[:session_token], "Session was not created"
  end

  test "should not create session with invalid credentials" do
    post sign_in_path, params: { email: @user.email, password: "wrongpassword" }
    assert_redirected_to sign_in_path
    assert_nil cookies[:session_token], "Session was created with invalid credentials"
  end

  test "should destroy session on sign out" do
    user = log_in_test_user
    post sign_in_path, params: { email: user.email, password: "password" }
    assert_not_nil cookies[:session_token], "Session was not created"

    delete sign_out_path
    assert_response :redirect
    assert_redirected_to sign_in_path
    assert_equal cookies[:session_token], "", "Session was not destroyed on sign out"
  end
end
