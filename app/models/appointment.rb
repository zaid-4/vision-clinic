class Appointment < ApplicationRecord
  has_paper_trail
  belongs_to :patient_profile
  belongs_to :doctor_profile
  belongs_to :created_by, class_name: "User"

  enum :status, {
    requested:       0,
    confirmed:       1,
    checked_in:      2,
    in_consultation: 3,
    completed:       4,
    cancelled:       5,
    no_show:         6
  }

  validates :scheduled_at, presence: true
  validates :patient_profile, :doctor_profile, :created_by, presence: true
  validates :duration_minutes, numericality: { greater_than: 0 }, allow_nil: true

  scope :today,        -> { where(scheduled_at: Date.current.all_day) }
  scope :upcoming,     -> { where("scheduled_at >= ?", Time.current).order(:scheduled_at) }
  scope :past,         -> { where("scheduled_at < ?", Time.current).order(scheduled_at: :desc) }
  scope :active,       -> { where(status: [ :requested, :confirmed, :checked_in, :in_consultation ]) }
  scope :for_doctor,   ->(doctor_profile) { where(doctor_profile: doctor_profile) }
  scope :for_patient,  ->(patient_profile) { where(patient_profile: patient_profile) }

  STATUS_COLORS = {
    "requested"       => "warning",
    "confirmed"       => "primary",
    "checked_in"      => "info",
    "in_consultation" => "success",
    "completed"       => "secondary",
    "cancelled"       => "danger",
    "no_show"         => "dark"
  }.freeze

  def status_color
    STATUS_COLORS[status] || "secondary"
  end

  def cancellable?
    requested? || confirmed?
  end

  def can_check_in?
    confirmed?
  end

  def can_start_consultation?
    checked_in?
  end

  def can_complete?
    in_consultation?
  end
end
