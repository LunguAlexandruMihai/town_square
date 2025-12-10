class RegistrationsController < ApplicationController
  layout "auth"
  skip_before_action :authenticate, only: [:new, :create]

  def new
    @user = User.new
  end

  def create
    @user = User.new(resource_params)
    if @user.save
      redirect_to sign_in_path, notice: "Account created successfully. Please sign in."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def resource_params
    params.require(:user).permit(:first_name, :last_name, :email, :password, :password_confirmation)
  end
end