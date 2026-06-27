module ApplicationHelper
  def dashboard_path_for(user)
    case user.role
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
