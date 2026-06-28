class AppointmentPolicy < ApplicationPolicy
  def index?
    super_admin? || user.admin? || user.doctor? || user.patient? || user.receptionist?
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
  def confirm?      = super_admin? || admin_or_receptionist?
  def check_in?     = super_admin? || admin_or_receptionist?
  def start?        = super_admin? || user.admin? || (user.doctor? && record.doctor_profile.user_id == user.id)
  def complete?     = super_admin? || user.admin? || (user.doctor? && record.doctor_profile.user_id == user.id)
  def cancel?       = super_admin? || admin_or_receptionist? || (user.patient? && record.patient_profile.user_id == user.id && record.cancellable?)
  def no_show?      = super_admin? || admin_or_receptionist?

  class Scope < ApplicationPolicy::Scope
    def resolve
      case user.role
      when "super_admin", "admin", "receptionist"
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
