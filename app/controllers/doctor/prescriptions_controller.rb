class Doctor::PrescriptionsController < Doctor::BaseController
  before_action :set_prescription, only: [:show, :edit, :update]

  def index
    @prescriptions = policy_scope(Prescription).recent
  end

  def show
    authorize @prescription
  end

  def new
    @prescription = Prescription.new(
      doctor_profile: current_user.doctor_profile,
      patient_profile_id: params[:patient_profile_id],
      appointment_id: params[:appointment_id]
    )
    @prescription.prescription_items.build
    authorize @prescription
    @medicines = Medicine.active.by_name
  end

  def create
    @prescription = Prescription.new(prescription_params)
    @prescription.doctor_profile = current_user.doctor_profile
    authorize @prescription
    if @prescription.save
      redirect_to doctor_prescription_path(@prescription), notice: "Prescription created."
    else
      @medicines = Medicine.active.by_name
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @prescription
    @medicines = Medicine.active.by_name
  end

  def update
    authorize @prescription
    if @prescription.update(prescription_params)
      redirect_to doctor_prescription_path(@prescription), notice: "Prescription updated."
    else
      @medicines = Medicine.active.by_name
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_prescription
    @prescription = policy_scope(Prescription).find(params[:id])
  end

  def prescription_params
    params.require(:prescription).permit(
      :patient_profile_id, :appointment_id, :notes,
      prescription_items_attributes: [
        :id, :medicine_id, :dosage, :frequency, :duration, :instructions, :quantity, :_destroy
      ]
    )
  end
end
