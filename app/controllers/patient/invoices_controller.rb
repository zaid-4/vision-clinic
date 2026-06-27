class Patient::InvoicesController < Patient::BaseController
  before_action :set_invoice, only: [:show]

  def index
    @invoices = policy_scope(Invoice).for_patient(current_user.patient_profile).recent
    authorize Invoice
  end

  def show
    authorize @invoice
    @payments = @invoice.payments.recent
  end

  private

  def set_invoice
    @invoice = current_user.patient_profile.invoices.find(params[:id])
  end
end
