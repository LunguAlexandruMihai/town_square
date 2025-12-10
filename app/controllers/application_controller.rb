class ApplicationController < ActionController::Base
  include Pagy::Method
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :set_current_request_details
  before_action :authenticate

  private
  
  def set_current_request_details
    Current.ip_address = request.ip
    Current.user_agent = request.user_agent
  end

  def authenticate
    if session = Session.find_signed(cookies.signed[:session_token])
      Current.session = session
    else
      redirect_to sign_in_path, alert: "Please sign in to continue."
    end
  end
end
