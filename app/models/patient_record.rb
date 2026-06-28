class PatientRecord < ApplicationRecord
  has_paper_trail
  belongs_to :patient_profile
  belongs_to :doctor_profile
  belongs_to :appointment, optional: true

  has_rich_text :clinical_notes

  validates :chief_complaint, :diagnosis, presence: true

  VISIT_TYPES = %w[consultation follow_up emergency].freeze
  validates :visit_type, inclusion: { in: VISIT_TYPES }

  scope :for_patient, ->(pp) { where(patient_profile: pp) }
  scope :for_doctor,  ->(dp) { where(doctor_profile: dp) }
  scope :recent,      -> { order(created_at: :desc) }

  def visit_type_label = visit_type.humanize
end
