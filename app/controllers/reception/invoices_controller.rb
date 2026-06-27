class Reception::InvoicesController < Reception::BaseController
  before_action :set_invoice, only: [:show, :edit, :update, :destroy, :issue]

  def index
    @invoices = policy_scope(Invoice).recent
  end

  def show
    authorize @invoice
    @payments = @invoice.payments.recent
  end

  def new
    @invoice = Invoice.new(
      patient_profile_id: params[:patient_profile_id],
      appointment_id: params[:appointment_id]
    )
    @invoice.invoice_items.build
    authorize @invoice
  end

  def create
    @invoice = Invoice.new(invoice_params)
    @invoice.discount_cents = params[:invoice][:discount_cents].to_i * 100
    @invoice.created_by     = current_user
    authorize @invoice
    if @invoice.save
      redirect_to reception_invoice_path(@invoice), notice: "Invoice created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @invoice
  end

  def update
    authorize @invoice
    @invoice.discount_cents = params[:invoice][:discount_cents].to_i * 100
    if @invoice.update(invoice_params)
      redirect_to reception_invoice_path(@invoice), notice: "Invoice updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @invoice
    @invoice.destroy
    redirect_to reception_invoices_path, notice: "Invoice deleted."
  end

  def issue
    authorize @invoice
    @invoice.update!(status: :issued, issued_at: Time.current)
    redirect_to reception_invoice_path(@invoice), notice: "Invoice issued to patient."
  end

  private

  def set_invoice
    @invoice = Invoice.find(params[:id])
  end

  def invoice_params
    params.require(:invoice).permit(
      :patient_profile_id, :appointment_id, :discount_cents, :notes,
      invoice_items_attributes: [
        :id, :description, :quantity, :unit_price_cents, :unit_price_rupees, :_destroy
      ]
    )
  end
end
