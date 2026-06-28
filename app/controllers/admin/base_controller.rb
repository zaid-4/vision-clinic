class Admin::BaseController < ApplicationController
  layout "dashboard"
  before_action :authenticate_user!
  before_action :require_admin!

  private

  def require_admin!
    unless current_user.admin? || current_user.content_manager? || current_user.super_admin?
      flash[:alert] = "Access denied."
      redirect_to root_path
    end
  end
end
