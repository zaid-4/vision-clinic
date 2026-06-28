class Admin::InvoicesController < Admin::BaseController
  before_action :set_invoice, only: [:show, :edit, :update, :destroy, :adjust, :print]

  def index
    @invoices = policy_scope(Invoice).includes(:patient_profile).recent
  end

  def show
    authorize @invoice
    @payments = @invoice.payments.recent
  end

  def new
    @invoice = Invoice.new
    @invoice.invoice_items.build
    authorize @invoice
    load_form_data
  end

  def create
    @invoice = Invoice.new(invoice_params)
    @invoice.created_by = current_user
    authorize @invoice
    if @invoice.save
      redirect_to admin_invoice_path(@invoice), notice: "Invoice created."
    else
      load_form_data
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @invoice
    @invoice.invoice_items.build if @invoice.invoice_items.empty?
    load_form_data
  end

  def update
    authorize @invoice
    if @invoice.update(invoice_params)
      redirect_to admin_invoice_path(@invoice), notice: "Invoice updated."
    else
      load_form_data
      render :edit, status: :unprocessable_entity
    end
  end

  def adjust
    authorize @invoice, :update?
    discount_rs = params[:discount_rupees].to_f
    @invoice.discount_cents = (discount_rs * 100).round
    @invoice.notes = params[:notes] if params[:notes]
    if @invoice.save
      redirect_to admin_invoice_path(@invoice), notice: "Invoice adjusted."
    else
      redirect_to admin_invoice_path(@invoice), alert: "Could not adjust invoice."
    end
  end

  def print
    authorize @invoice
    @payments = @invoice.payments.recent
    render layout: "print"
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

  def load_form_data
    @patients     = PatientProfile.includes(:user).joins(:user).order("users.name")
    @appointments = Appointment.includes(:patient_profile).order(scheduled_at: :desc).limit(50)
    @medicines    = Medicine.active.by_name
  end

  def invoice_params
    params.require(:invoice).permit(
      :patient_profile_id, :appointment_id, :notes, :status,
      invoice_items_attributes: [
        :id, :description, :quantity, :unit_price_rupees, :_destroy
      ]
    )
  end
end
