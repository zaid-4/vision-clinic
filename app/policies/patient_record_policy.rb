class PatientRecordPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.doctor?
        scope.for_doctor(user.doctor_profile)
      elsif user.patient?
        scope.for_patient(user.patient_profile)
      else
        scope.none
      end
    end
  end

  def index?   = admin_or_doctor_or_patient?
  def show?    = owner_or_admin?
  def new?     = user.admin? || user.doctor?
  def create?  = user.admin? || user.doctor?
  def edit?    = user.admin? || record_doctor?
  def update?  = edit?
  def destroy? = user.admin?

  private

  def admin_or_doctor_or_patient?
    user.admin? || user.doctor? || user.patient?
  end

  def owner_or_admin?
    user.admin? ||
      (user.doctor? && record_doctor?) ||
      (user.patient? && record.patient_profile == user.patient_profile)
  end

  def record_doctor?
    user.doctor? && record.doctor_profile == user.doctor_profile
  end
end
