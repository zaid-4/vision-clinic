class Pharmacy::PrescriptionsController < Pharmacy::BaseController
  before_action :set_prescription, only: [:show, :dispense]

  def index
    @tab = params[:tab] || "pending"
    @prescriptions = case @tab
                     when "dispensed" then policy_scope(Prescription).dispensed.recent
                     when "all"       then policy_scope(Prescription).recent
                     else                  policy_scope(Prescription).pending_queue
                     end
    authorize Prescription
  end

  def show
    authorize @prescription
  end

  def dispense
    authorize @prescription
    if @prescription.pending?
      @prescription.update!(
        status: :dispensed,
        dispensed_at: Time.current,
        dispensed_by: current_user
      )
      redirect_to pharmacy_prescription_path(@prescription),
                  notice: "Prescription marked as dispensed."
    else
      redirect_to pharmacy_prescription_path(@prescription),
                  alert: "Prescription is already #{@prescription.status}."
    end
  end

  private

  def set_prescription
    @prescription = Prescription.find(params[:id])
  end
end
