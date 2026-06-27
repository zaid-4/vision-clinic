class AppointmentPolicy < ApplicationPolicy
  def index?
    user.admin? || user.doctor? || user.patient? || user.receptionist?
  end

  def show?
    admin_or_receptionist? ||
      (user.doctor?   && record.doctor_profile.user_id == user.id) ||
      (user.patient?  && record.patient_profile.user_id == user.id)
  end

  def create?
    user.admin? || user.receptionist? || user.patient?
  end

  def new?  = create?

  def update?
    admin_or_receptionist? ||
      (user.doctor? && record.doctor_profile.user_id == user.id)
  end

  def edit? = update?

  def destroy?
    user.admin?
  end

  # Status transitions
  def confirm?      = admin_or_receptionist?
  def check_in?     = admin_or_receptionist?
  def start?        = user.admin? || (user.doctor? && record.doctor_profile.user_id == user.id)
  def complete?     = user.admin? || (user.doctor? && record.doctor_profile.user_id == user.id)
  def cancel?       = admin_or_receptionist? || (user.patient? && record.patient_profile.user_id == user.id && record.cancellable?)
  def no_show?      = admin_or_receptionist?

  class Scope < ApplicationPolicy::Scope
    def resolve
      case user.role
      when "admin", "receptionist"
        scope.all
      when "doctor"
        scope.joins(:doctor_profile).where(doctor_profiles: { user_id: user.id })
      when "patient"
        scope.joins(:patient_profile).where(patient_profiles: { user_id: user.id })
      else
        scope.none
      end
    end
  end

  private

  def admin_or_receptionist?
    user.admin? || user.receptionist?
  end
end
