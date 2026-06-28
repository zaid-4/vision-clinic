class Reception::AppointmentsController < Reception::BaseController
  before_action :set_appointment, only: [ :show, :edit, :update, :confirm, :check_in, :cancel, :no_show ]

  def index
    @appointments = policy_scope(Appointment)
                      .includes(:patient_profile, :doctor_profile)
                      .order(scheduled_at: :desc)
  end

  def show
  end

  def new
    @appointment = Appointment.new(scheduled_at: 1.hour.from_now, duration_minutes: 30)
    authorize @appointment
  end

  def create
    @appointment = Appointment.new(appointment_params)
    @appointment.created_by = current_user
    @appointment.status = :confirmed
    authorize @appointment
    if @appointment.save
      AppointmentMailer.confirmation(@appointment).deliver_later
      redirect_to reception_appointment_path(@appointment), notice: "Appointment booked."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @appointment.update(appointment_params)
      redirect_to reception_appointment_path(@appointment), notice: "Appointment updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def confirm
    authorize @appointment, :confirm?
    @appointment.update!(status: :confirmed)
    redirect_back_or_to reception_appointment_path(@appointment), notice: "Appointment confirmed."
  end

  def check_in
    authorize @appointment, :check_in?
    @appointment.update!(status: :checked_in, checked_in_at: Time.current)
    redirect_back_or_to reception_appointments_path, notice: "Patient checked in."
  end

  def cancel
    authorize @appointment, :cancel?
    @appointment.update!(status: :cancelled, cancelled_at: Time.current)
    AppointmentMailer.cancellation(@appointment).deliver_later
    redirect_back_or_to reception_appointments_path, notice: "Appointment cancelled."
  end

  def no_show
    authorize @appointment, :no_show?
    @appointment.update!(status: :no_show)
    redirect_back_or_to reception_appointments_path, notice: "Marked as no-show."
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
    authorize @appointment
  end

  def appointment_params
    params.require(:appointment).permit(
      :patient_profile_id, :doctor_profile_id, :scheduled_at,
      :duration_minutes, :reason, :notes
    )
  end
end
