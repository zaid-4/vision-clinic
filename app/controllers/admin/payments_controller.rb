class Admin::PaymentsController < Admin::BaseController
  def index
    @payments = policy_scope(Payment).recent
    authorize Payment
  end

  def show
    @payment = Payment.find(params[:id])
    authorize @payment
  end
end
