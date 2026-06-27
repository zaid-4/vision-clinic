class Patient::DashboardsController < Patient::BaseController
  def show
    @profile = current_user.patient_profile
  end
end
