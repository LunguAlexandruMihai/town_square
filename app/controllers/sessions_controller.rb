class SessionsController < ApplicationController
  skip_before_action :authenticate, only: [:new, :create]
  layout "auth"

  def new
  end

  def create
    if user = User.authenticate_by(resource_params)
      @session = user.sessions.create!
      cookies.signed[:session_token] = { value: @session.signed_id, httponly: true, expires: 30.days.from_now }
      redirect_to root_path(format: :html), notice: "Signed in successfully."
    else
      redirect_to sign_in_path, alert: "Invalid email or password."
    end
  end

  def destroy
    cookies.delete(:session_token)
    redirect_to sign_in_path, notice: "Logged out successfully."
  end

  private

  def resource_params
    params.permit(:email, :password)
  end
end
