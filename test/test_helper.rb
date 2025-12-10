ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

require 'simplecov'
SimpleCov.start

module AuthIntegrationHelper
  # adjust route/params to match your app
  def log_in_test_user
    user = User.create(
      first_name: "Test",
      last_name:  "User",
      email:      "test@example.com",
      password:               "password",
      password_confirmation:  "password"
    )
    post sign_in_path, params: { email: user.email, password: "password" }
    user
  end
end

class ActionDispatch::IntegrationTest
  include AuthIntegrationHelper
end

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors)

    # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
    # fixtures :all

    # Add more helper methods to be used by all tests here...


    def set_current_user
      Current.ip_address = "127.0.0.1"
      Current.user_agent = "TestAgent"
      user = User.create(first_name: "Test", last_name: "User", email: "test@example.com", password: "password", password_confirmation: "password")
      session = user.sessions.create!(ip_address: "127.0.0.1", user_agent: "TestAgent")
      Current.session = session
      user
    end
  end
end
