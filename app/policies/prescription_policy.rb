class PrescriptionPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.doctor?
        scope.for_doctor(user.doctor_profile)
      elsif user.patient?
        scope.for_patient(user.patient_profile)
      elsif user.pharmacist?
        scope.all
      else
        scope.none
      end
    end
  end

  def index?   = user.admin? || user.doctor? || user.patient? || user.pharmacist?
  def show?    = owner_or_staff?
  def new?     = user.admin? || user.doctor?
  def create?  = new?
  def edit?    = user.admin? || prescribing_doctor?
  def update?  = edit?
  def destroy? = user.admin?
  def dispense? = user.pharmacist? || user.admin?

  private

  def owner_or_staff?
    user.admin? || user.pharmacist? ||
      (user.doctor? && prescribing_doctor?) ||
      (user.patient? && record.patient_profile == user.patient_profile)
  end

  def prescribing_doctor?
    user.doctor? && record.doctor_profile == user.doctor_profile
  end
end
