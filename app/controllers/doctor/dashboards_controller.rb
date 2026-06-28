class Doctor::DashboardsController < Doctor::BaseController
  def show
    @profile = current_user.doctor_profile
    if @profile
      @today_count    = @profile.appointments.today.count
      @upcoming_count = @profile.appointments.upcoming.count
      @pending_rx     = @profile.prescriptions.pending.count
      @blog_post_count = BlogPost.where(author: current_user).count
    end
  end
end
