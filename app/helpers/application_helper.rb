module ApplicationHelper
  include Pagy::Frontend
  EVENT_BADGE_COLORS = { "create" => "success", "update" => "primary", "destroy" => "danger" }.freeze

  def event_badge_color(event)
    EVENT_BADGE_COLORS.fetch(event.to_s, "secondary")
  end

  def dashboard_path_for(user)
    case user.role
    when "super_admin"   then admin_dashboard_path
    when "admin"         then admin_dashboard_path
    when "doctor"        then doctor_dashboard_path
    when "patient"       then patient_dashboard_path
    when "receptionist"  then reception_dashboard_path
    when "pharmacist"    then pharmacy_dashboard_path
    when "content_manager" then admin_dashboard_path
    else root_path
    end
  end
end
