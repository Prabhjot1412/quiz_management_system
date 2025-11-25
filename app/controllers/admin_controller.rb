class AdminController < ApplicationController
  before_action :authenticate_admin
    
  def index
  end

  private

  def authenticate_admin
    return if user_signed_in? && current_user.admin?

    redirect_to new_user_session_path
  end
end