class PrescriptionItem < ApplicationRecord
  belongs_to :prescription
  belongs_to :medicine

  validates :medicine, presence: true
  validates :quantity, numericality: { greater_than: 0 }, allow_nil: true

  FREQUENCIES = ["Once daily", "Twice daily", "Three times daily", "Four times daily",
                 "Every 6 hours", "Every 8 hours", "As needed", "At bedtime"].freeze
end
