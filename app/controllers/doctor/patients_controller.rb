class Doctor::PatientsController < Doctor::BaseController
  def index
    if current_user.super_admin? || !current_user.doctor_profile
      @pagy, @patient_profiles = pagy(PatientProfile.includes(:user).order("users.name"))
    else
      @pagy, @patient_profiles = pagy(
        PatientProfile
          .joins(:appointments)
          .where(appointments: { doctor_profile_id: current_user.doctor_profile.id })
          .distinct
          .includes(:user)
          .order("users.name")
      )
    end
    authorize PatientProfile, :index?
  end

  def show
    base = current_user.super_admin? || !current_user.doctor_profile ?
      PatientProfile.all :
      PatientProfile.joins(:appointments)
        .where(appointments: { doctor_profile_id: current_user.doctor_profile.id }).distinct
    @patient_profile = base.find(params[:id])
    authorize @patient_profile
    @records      = @patient_profile.patient_records.order(created_at: :desc).limit(5)
    @appointments = @patient_profile.appointments.order(scheduled_at: :desc).limit(5)
    @prescriptions = Prescription.where(patient_profile: @patient_profile)
                                 .includes(:doctor_profile, :prescription_items)
                                 .order(created_at: :desc).limit(5)
    @invoices = Invoice.where(patient_profile: @patient_profile)
                       .order(created_at: :desc).limit(5)
  end
end
