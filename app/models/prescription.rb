class Prescription < ApplicationRecord
  has_paper_trail
  belongs_to :patient_profile, optional: true
  belongs_to :doctor_profile
  belongs_to :appointment, optional: true
  belongs_to :dispensed_by, class_name: "User", optional: true

  has_many :prescription_items, dependent: :destroy
  accepts_nested_attributes_for :prescription_items,
                                allow_destroy: true,
                                reject_if: :all_blank

  enum :status, { pending: 0, dispensed: 1, cancelled: 2 }

  validates :doctor_profile, presence: true
  validate :patient_or_walkin_present

  def patient_display_name
    patient_profile&.name || walk_in_patient_name || "Walk-in Patient"
  end

  def walk_in? = patient_profile_id.nil?
  validate  :must_have_at_least_one_item, on: :update

  scope :pending_queue, -> { pending.order(created_at: :asc) }
  scope :for_patient,  ->(pp) { where(patient_profile: pp) }
  scope :for_doctor,   ->(dp) { where(doctor_profile: dp) }
  scope :recent,       -> { order(created_at: :desc) }

  STATUS_COLORS = { "pending" => "warning", "dispensed" => "success", "cancelled" => "danger" }.freeze

  def status_color = STATUS_COLORS[status] || "secondary"

  private

  def patient_or_walkin_present
    if patient_profile_id.blank? && walk_in_patient_name.blank?
      errors.add(:base, "must have a patient or a walk-in patient name")
    end
  end

  def must_have_at_least_one_item
    if prescription_items.reject(&:marked_for_destruction?).empty?
      errors.add(:base, "must have at least one medicine")
    end
  end
end
