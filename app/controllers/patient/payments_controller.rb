class Patient::PaymentsController < Patient::BaseController
  def index
    @payments = policy_scope(Payment).recent
    authorize Payment
  end

  def show
    @payment = Payment.joins(:invoice)
                      .where(invoices: { patient_profile_id: current_user.patient_profile&.id })
                      .find(params[:id])
    authorize @payment
  end
end
