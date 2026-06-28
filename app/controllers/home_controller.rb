class HomeController < ApplicationController
  skip_before_action :authenticate_user!, raise: false

  def index
    @settings        = SiteSetting.all_as_hash
    @recent_posts    = BlogPost.published.includes(:author, :blog_category).order(published_at: :desc).limit(3)
    @pages           = Page.published
    @services        = Service.published
    @doctor_profiles = DoctorProfile.active.includes(:user).limit(4)
    @patient_count   = PatientProfile.count
    @doctor_count    = DoctorProfile.active.count
    @appointment_count = Appointment.count
  end
end
