class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, {
    admin: 0,
    doctor: 1,
    patient: 2,
    receptionist: 3,
    pharmacist: 4,
    content_manager: 5
  }

  validates :name, presence: true
  validates :role, presence: true

  before_validation :set_default_role, on: :create

  scope :active, -> { where(active: true) }

  private

  def set_default_role
    self.role ||= :patient
  end
end
