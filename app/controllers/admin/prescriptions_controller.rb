class Admin::PrescriptionsController < Admin::BaseController
  before_action :set_prescription, only: [:show, :destroy]

  def index
    @prescriptions = policy_scope(Prescription).recent
  end

  def show
    authorize @prescription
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
end
