class InvoiceItem < ApplicationRecord
  belongs_to :invoice

  attr_writer :unit_price_rupees

  validates :description, presence: true
  validates :quantity,         numericality: { greater_than: 0 }
  validates :unit_price_cents, numericality: { greater_than_or_equal_to: 0 }

  before_validation :convert_rupees_to_cents

  def compute_total
    self.total_cents = quantity.to_i * unit_price_cents.to_i
  end

  def unit_price_rupees = unit_price_cents.to_f / 100
  def total_rupees      = total_cents.to_f / 100

  private

  def convert_rupees_to_cents
    if @unit_price_rupees.present?
      self.unit_price_cents = (@unit_price_rupees.to_f * 100).to_i
    end
  end
end
