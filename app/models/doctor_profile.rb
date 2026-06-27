class DoctorProfile < ApplicationRecord
  belongs_to :user

  has_many :appointments,    dependent: :destroy
  has_many :patient_records, dependent: :nullify
  has_many :prescriptions,   dependent: :nullify

  has_one_attached :profile_image

  validates :user_id, presence: true, uniqueness: true
  validates :specialization, presence: true
  validates :consultation_fee, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  scope :active, -> { where(active: true) }

  delegate :name, :email, :phone, to: :user, prefix: false

  def display_name
    "Dr. #{user.name}"
  end
end
