class Medicine < ApplicationRecord
  has_many :prescription_items, dependent: :restrict_with_error

  UNITS = %w[tablet capsule syrup drops injection cream ointment inhaler patch other].freeze
  CATEGORIES = %w[antibiotic antiviral antifungal analgesic antihistamine
                  vitamin supplement eye_drop steroid other].freeze

  validates :name, presence: true, uniqueness: { case_sensitive: false }
  validates :stock_quantity, numericality: { greater_than_or_equal_to: 0 }

  scope :active,    -> { where(active: true) }
  scope :in_stock,  -> { where("stock_quantity > 0") }
  scope :by_name,   -> { order(:name) }

  def display_name
    generic_name.present? ? "#{name} (#{generic_name})" : name
  end

  def low_stock? = stock_quantity < 10
end
