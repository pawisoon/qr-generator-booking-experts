class ApplicationController < ActionController::Base
  before_action :authorize

  # Only allow modern browsers
  allow_browser versions: :modern

  helper_method :current_user

  protected

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def authorize
    redirect_to login_url, notice: "Please log in" unless current_user
  end

  def require_admin
    unless current_user&.admin?
      redirect_to login_url, notice: "You are not authorized to access this page."
    end
  end
end
