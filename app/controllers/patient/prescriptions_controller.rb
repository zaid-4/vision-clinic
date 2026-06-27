class Patient::PrescriptionsController < Patient::BaseController
  before_action :set_prescription, only: [:show]

  def index
    @prescriptions = policy_scope(Prescription).for_patient(current_user.patient_profile).recent
    authorize Prescription
  end

  def show
    authorize @prescription
  end

  private

  def set_prescription
    @prescription = current_user.patient_profile.prescriptions.find(params[:id])
  end
end
