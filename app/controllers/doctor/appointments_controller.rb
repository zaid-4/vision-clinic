class Doctor::AppointmentsController < Doctor::BaseController
  before_action :set_appointment, only: [ :show, :start, :complete ]

  def index
    @profile = current_user.doctor_profile
    return redirect_to doctor_dashboard_path, alert: "Doctor profile not set up." unless @profile

    @appointments = policy_scope(Appointment)
                      .includes(:patient_profile)
                      .order(scheduled_at: :desc)
  end

  def show
  end

  def start
    authorize @appointment, :start?
    @appointment.update!(status: :in_consultation)
    redirect_back_or_to doctor_appointment_path(@appointment), notice: "Consultation started."
  end

  def complete
    authorize @appointment, :complete?
    @appointment.update!(status: :completed, completed_at: Time.current)
    redirect_to doctor_appointments_path, notice: "Appointment completed."
  end

  private

  def set_appointment
    @appointment = policy_scope(Appointment).find(params[:id])
    authorize @appointment
  end
end
