class Patient::AppointmentsController < Patient::BaseController
  before_action :set_profile
  before_action :set_appointment, only: [ :show, :cancel ]

  def index
    @appointments = policy_scope(Appointment)
                      .includes(:doctor_profile)
                      .order(scheduled_at: :desc)
  end

  def show
  end

  def new
    @appointment = Appointment.new(duration_minutes: 30)
    authorize @appointment
    @doctors = DoctorProfile.active.includes(:user)
  end

  def create
    @appointment = Appointment.new(appointment_params)
    @appointment.patient_profile = @profile
    @appointment.created_by = current_user
    @appointment.status = :requested
    authorize @appointment
    if @appointment.save
      AppointmentMailer.confirmation(@appointment).deliver_later
      redirect_to patient_appointment_path(@appointment), notice: "Appointment requested. We will confirm shortly."
    else
      @doctors = DoctorProfile.active.includes(:user)
      render :new, status: :unprocessable_entity
    end
  end

  def cancel
    authorize @appointment, :cancel?
    if @appointment.cancellable?
      @appointment.update!(status: :cancelled, cancelled_at: Time.current)
      AppointmentMailer.cancellation(@appointment).deliver_later
      redirect_to patient_appointments_path, notice: "Appointment cancelled."
    else
      redirect_to patient_appointment_path(@appointment), alert: "This appointment cannot be cancelled."
    end
  end

  private

  def set_profile
    @profile = current_user.patient_profile
    redirect_to patient_dashboard_path, alert: "Patient profile not found." unless @profile
  end

  def set_appointment
    @appointment = policy_scope(Appointment).find(params[:id])
    authorize @appointment
  end

  def appointment_params
    params.require(:appointment).permit(:doctor_profile_id, :scheduled_at, :duration_minutes, :reason)
  end
end
