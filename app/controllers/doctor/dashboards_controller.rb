class Doctor::DashboardsController < Doctor::BaseController
  def show
    @profile = current_user.doctor_profile
  end
end
