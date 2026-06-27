class PatientProfile < ApplicationRecord
  belongs_to :user

  has_many :appointments,    dependent: :destroy
  has_many :patient_records, dependent: :destroy
  has_many :prescriptions,   dependent: :destroy
  has_many :invoices,        dependent: :destroy

  enum :gender, { male: 0, female: 1, other: 2, prefer_not_to_say: 3 }

  validates :user_id, presence: true, uniqueness: true

  before_create :assign_patient_number

  scope :active, -> { joins(:user).where(users: { active: true }) }

  delegate :name, :email, :phone, to: :user, prefix: false

  def age
    return nil unless date_of_birth
    today = Date.current
    years = today.year - date_of_birth.year
    years -= 1 if today < date_of_birth + years.years
    years
  end

  private

  def assign_patient_number
    return if patient_number.present?
    last = PatientProfile.order(:id).last
    next_num = last ? last.id + 1 : 1
    self.patient_number = "P#{next_num.to_s.rjust(5, '0')}"
  end
end
