class User < ApplicationRecord
  has_paper_trail

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :lockable

  enum :role, {
    admin: 0,
    doctor: 1,
    patient: 2,
    receptionist: 3,
    pharmacist: 4,
    content_manager: 5,
    super_admin: 6
  }

  has_one  :doctor_profile,  dependent: :destroy
  has_one  :patient_profile, dependent: :destroy
  has_many :blog_posts,      foreign_key: :author_id, dependent: :nullify

  validates :name, presence: true
  validates :role, presence: true

  before_validation :set_default_role, on: :create
  after_create :create_patient_profile_if_patient

  scope :active, -> { where(active: true) }

  private

  def set_default_role
    self.role ||= :patient
  end

  def create_patient_profile_if_patient
    create_patient_profile! if patient?
  end
end
