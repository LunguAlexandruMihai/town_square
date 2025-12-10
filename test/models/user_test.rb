require "test_helper"

class UserTest < ActiveSupport::TestCase
  setup do
    @valid_attributes = {
      first_name: "John",
      last_name: "Doe",
      email: "john.doe@example.com",
      password: "password",
      password_confirmation: "password"
    }
  end

  test "should not save user without required fields" do
    user = User.new
    assert_not user.save, "Saved the user without required fields"
  end

  test "should save user with all required fields" do
    user = User.new(@valid_attributes)
    assert user.save, "Failed to save the user with all required fields"
  end

  test "should not save user without first name" do
    user = User.new(@valid_attributes.except(:first_name))
    assert_not user.save, "Saved the user without first name"
  end

  test "should not save user without last name" do
    user = User.new(@valid_attributes.except(:last_name))
    assert_not user.save, "Saved the user without last name"
  end

  test "should not save user without email" do
    user = User.new(@valid_attributes.except(:email))
    assert_not user.save, "Saved the user without email"
  end

  test "should not save user with invalid email format" do
    user = User.new(@valid_attributes.merge(email: "invalidemail"))
    assert_not user.save, "Saved the user with invalid email format"
  end

  test "should not save user with duplicate email" do
    user1 = User.create(@valid_attributes)
    user2 = User.new(@valid_attributes)
    assert_not user2.save, "Saved the user with duplicate email"
  end

  test "should have secure password" do
    user = User.new(@valid_attributes)
    assert user.save, "Failed to save the user with valid password"
    assert user.authenticate("password"), "Password authentication failed"
    assert_not user.authenticate("wrongpassword"), "Password authentication succeeded with wrong password"
  end

  test "should have sessions association" do
    user = User.create(@valid_attributes)
    session = user.sessions.create
    assert_includes user.sessions, session, "User does not have the associated session"
  end
end