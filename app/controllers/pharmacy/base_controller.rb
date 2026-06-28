class Pharmacy::BaseController < ApplicationController
  layout "dashboard"
  before_action :authenticate_user!
  before_action :require_pharmacist!

  private

  def require_pharmacist!
    unless current_user.pharmacist? || current_user.admin? || current_user.super_admin?
      flash[:alert] = "Access denied."
      redirect_to root_path
    end
  end
end
