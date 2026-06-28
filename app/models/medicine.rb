class Medicine < ApplicationRecord
  has_paper_trail
  has_many :prescription_items, dependent: :restrict_with_error
  has_one_attached :image

  UNITS = %w[tablet capsule syrup drops injection cream ointment inhaler patch other].freeze
  CATEGORIES = %w[antibiotic antiviral antifungal analgesic antihistamine
                  vitamin supplement eye_drop steroid other].freeze

  validates :name, presence: true, uniqueness: { case_sensitive: false }
  validates :stock_quantity, numericality: { greater_than_or_equal_to: 0 }
  validates :price_cents, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  def price_rupees
    price_cents.to_f / 100
  end

  def price_rupees=(val)
    self.price_cents = (val.to_f * 100).round
  end

  scope :active,    -> { where(active: true) }
  scope :in_stock,  -> { where("stock_quantity > 0") }
  scope :by_name,   -> { order(:name) }

  def price_display
    price_cents.to_i > 0 ? "Rs #{price_rupees.to_i}" : "—"
  end

  def display_name
    generic_name.present? ? "#{name} (#{generic_name})" : name
  end

  def low_stock? = stock_quantity < 10
end
