class Reception::PaymentsController < Reception::BaseController
  def new
    @invoice = Invoice.find(params[:invoice_id])
    @payment = Payment.new(invoice: @invoice)
    authorize @payment
  end

  def create
    @invoice = Invoice.find(params[:payment][:invoice_id])
    @payment = Payment.new(payment_params)
    @payment.amount_cents = params[:payment][:amount_cents].to_i * 100
    @payment.recorded_by  = current_user
    authorize @payment
    if @payment.save
      redirect_to reception_invoice_path(@invoice),
                  notice: "Payment of Rs #{@payment.amount_rupees.to_i} recorded."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def payment_params
    params.require(:payment).permit(:invoice_id, :amount_cents, :payment_method, :notes, :paid_at)
  end
end
