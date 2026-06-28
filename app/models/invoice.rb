class Invoice < ApplicationRecord
  has_paper_trail
  belongs_to :patient_profile
  belongs_to :appointment, optional: true
  belongs_to :created_by, class_name: "User"

  has_many :invoice_items, dependent: :destroy
  has_many :payments,      dependent: :destroy

  accepts_nested_attributes_for :invoice_items,
                                allow_destroy: true,
                                reject_if: :all_blank

  enum :status, { draft: 0, issued: 1, paid: 2, cancelled: 3 }

  validates :patient_profile, :created_by, presence: true

  before_save :compute_totals

  scope :for_patient, ->(pp) { where(patient_profile: pp) }
  scope :recent,      -> { order(created_at: :desc) }
  scope :outstanding, -> { where(status: [:issued]) }

  STATUS_COLORS = { "draft" => "secondary", "issued" => "warning",
                    "paid" => "success", "cancelled" => "danger" }.freeze

  def status_color    = STATUS_COLORS[status] || "secondary"
  def invoice_number  = "INV-%05d" % id

  def total_rupees    = total_cents.to_f / 100
  def subtotal_rupees = subtotal_cents.to_f / 100
  def discount_rupees = discount_cents.to_f / 100
  def amount_paid     = payments.sum(:amount_cents).to_f / 100
  def amount_due      = total_rupees - amount_paid
  def fully_paid?     = amount_due <= 0

  private

  def compute_totals
    self.subtotal_cents = invoice_items.reject(&:marked_for_destruction?).sum do |item|
      item.compute_total
      item.total_cents.to_i
    end
    self.total_cents = subtotal_cents - discount_cents.to_i
    self.total_cents = 0 if total_cents < 0
  end
end
