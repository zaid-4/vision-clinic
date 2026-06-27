class Admin::DashboardsController < Admin::BaseController
  def show
    @total_users    = User.count
    @total_doctors  = DoctorProfile.active.count
    @total_patients = PatientProfile.count
  end
end
