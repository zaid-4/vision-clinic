class ApplicationController < ActionController::Base
  include Pundit::Authorization
  include Pagy::Backend

  allow_browser versions: :modern

  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :set_paper_trail_whodunnit

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  def authorize(record, query = nil)
    return record if current_user&.super_admin?
    super
  end

  def policy_scope(scope)
    return scope if current_user&.super_admin?
    super
  end

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name, :phone ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name, :phone ])
  end

  def after_sign_in_path_for(resource)
    case resource.role
    when "super_admin"     then admin_dashboard_path
    when "admin"           then admin_dashboard_path
    when "doctor"          then doctor_dashboard_path
    when "patient"         then patient_dashboard_path
    when "receptionist"    then reception_dashboard_path
    when "pharmacist"      then pharmacy_dashboard_path
    when "content_manager" then admin_dashboard_path
    else root_path
    end
  end

  private

  def user_not_authorized
    flash[:alert] = "You are not authorized to perform this action."
    redirect_back_or_to root_path
  end
end
