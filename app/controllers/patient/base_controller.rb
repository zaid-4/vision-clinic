class Patient::BaseController < ApplicationController
  layout "dashboard"
  before_action :authenticate_user!
  before_action :require_patient!

  private

  def require_patient!
    unless current_user.patient? || current_user.admin? || current_user.super_admin?
      flash[:alert] = "Access denied."
      redirect_to root_path
    end
  end
end
