class Doctor::DashboardsController < Doctor::BaseController
  def show
    @profile = current_user.doctor_profile
    if @profile
      @today_count    = @profile.appointments.today.count
      @upcoming_count = @profile.appointments.upcoming.count
    end
  end
end
