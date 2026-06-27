class Admin::InvoicesController < Admin::BaseController
  before_action :set_invoice, only: [:show, :destroy]

  def index
    @invoices = policy_scope(Invoice).recent
  end

  def show
    authorize @invoice
    @payments = @invoice.payments.recent
  end

  def destroy
    authorize @invoice
    @invoice.destroy
    redirect_to admin_invoices_path, notice: "Invoice deleted."
  end

  private

  def set_invoice
    @invoice = Invoice.find(params[:id])
  end
end
