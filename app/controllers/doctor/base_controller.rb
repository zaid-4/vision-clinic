class Doctor::BaseController < ApplicationController
  layout "dashboard"
  before_action :authenticate_user!
  before_action :require_doctor!

  private

  def require_doctor!
    unless current_user.doctor? || current_user.admin? || current_user.super_admin?
      flash[:alert] = "Access denied."
      redirect_to root_path
    end
  end
end
