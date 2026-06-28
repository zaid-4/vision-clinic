class Reception::BaseController < ApplicationController
  layout "dashboard"
  before_action :authenticate_user!
  before_action :require_receptionist!

  private

  def require_receptionist!
    unless current_user.receptionist? || current_user.admin? || current_user.super_admin?
      flash[:alert] = "Access denied."
      redirect_to root_path
    end
  end
end
