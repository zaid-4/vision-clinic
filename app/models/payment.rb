class Payment < ApplicationRecord
  has_paper_trail
  belongs_to :invoice
  belongs_to :recorded_by, class_name: "User"

  enum :payment_method, { cash: 0, card: 1, bank_transfer: 2, cheque: 3 }

  validates :amount_cents, numericality: { greater_than: 0 }
  validates :paid_at, :recorded_by, presence: true

  before_validation :set_paid_at
  after_create      :update_invoice_status

  scope :for_invoice, ->(inv) { where(invoice: inv) }
  scope :recent,      -> { order(paid_at: :desc) }

  def amount_rupees = amount_cents.to_f / 100

  private

  def set_paid_at
    self.paid_at ||= Time.current
  end

  def update_invoice_status
    invoice.reload
    invoice.update_column(:status, "paid") if invoice.fully_paid?
  end
end
