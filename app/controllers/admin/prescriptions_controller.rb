class Admin::PrescriptionsController < Admin::BaseController
  before_action :set_prescription, only: [:show, :edit, :update, :destroy, :print]

  def index
    @prescriptions = policy_scope(Prescription).includes(:patient_profile, :doctor_profile).recent
  end

  def show
    authorize @prescription
  end

  def new
    @prescription = Prescription.new
    @prescription.prescription_items.build
    authorize @prescription
    load_form_data
  end

  def create
    @prescription = Prescription.new(prescription_params)
    authorize @prescription
    if @prescription.save
      redirect_to admin_prescription_path(@prescription), notice: "Prescription created."
    else
      load_form_data
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @prescription
    @prescription.prescription_items.build if @prescription.prescription_items.empty?
    load_form_data
  end

  def update
    authorize @prescription
    if @prescription.update(prescription_params)
      redirect_to admin_prescription_path(@prescription), notice: "Prescription updated."
    else
      load_form_data
      render :edit, status: :unprocessable_entity
    end
  end

  def print
    authorize @prescription
    render layout: "print"
  end

  def destroy
    authorize @prescription
    @prescription.destroy
    redirect_to admin_prescriptions_path, notice: "Prescription deleted."
  end

  private

  def set_prescription
    @prescription = Prescription.find(params[:id])
  end

  def load_form_data
    @patients  = PatientProfile.includes(:user).order("users.name").joins(:user)
    @doctors   = DoctorProfile.includes(:user).where(active: true).order("users.name").joins(:user)
    @medicines = Medicine.active.by_name
  end

  def prescription_params
    params.require(:prescription).permit(
      :patient_profile_id, :doctor_profile_id, :appointment_id,
      :notes, :walk_in_patient_name,
      prescription_items_attributes: [
        :id, :medicine_id, :dosage, :frequency, :duration,
        :quantity, :instructions, :_destroy
      ]
    )
  end
end
