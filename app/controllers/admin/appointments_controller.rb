class Admin::AppointmentsController < Admin::BaseController
  before_action :set_appointment, only: [ :show, :edit, :update, :destroy, :confirm, :check_in, :start, :complete, :cancel, :no_show ]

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
    authorize @appointment
    if @appointment.save
      redirect_to admin_appointment_path(@appointment), notice: "Appointment created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @appointment.update(appointment_params)
      redirect_to admin_appointment_path(@appointment), notice: "Appointment updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @appointment.destroy
    redirect_to admin_appointments_path, notice: "Appointment deleted."
  end

  def confirm
    authorize @appointment
    @appointment.update!(status: :confirmed)
    redirect_back_or_to admin_appointment_path(@appointment), notice: "Appointment confirmed."
  end

  def check_in
    authorize @appointment
    @appointment.update!(status: :checked_in, checked_in_at: Time.current)
    redirect_back_or_to admin_appointment_path(@appointment), notice: "Patient checked in."
  end

  def start
    authorize @appointment
    @appointment.update!(status: :in_consultation)
    redirect_back_or_to admin_appointment_path(@appointment), notice: "Consultation started."
  end

  def complete
    authorize @appointment
    @appointment.update!(status: :completed, completed_at: Time.current)
    redirect_back_or_to admin_appointment_path(@appointment), notice: "Appointment completed."
  end

  def cancel
    authorize @appointment
    @appointment.update!(status: :cancelled, cancelled_at: Time.current)
    redirect_back_or_to admin_appointment_path(@appointment), notice: "Appointment cancelled."
  end

  def no_show
    authorize @appointment
    @appointment.update!(status: :no_show)
    redirect_back_or_to admin_appointment_path(@appointment), notice: "Marked as no-show."
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
    authorize @appointment
  end

  def appointment_params
    params.require(:appointment).permit(
      :patient_profile_id, :doctor_profile_id, :scheduled_at,
      :duration_minutes, :status, :reason, :notes
    )
  end
end
