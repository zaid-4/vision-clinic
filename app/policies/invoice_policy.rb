class InvoicePolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.receptionist?
        scope.all
      elsif user.patient?
        scope.for_patient(user.patient_profile)
      else
        scope.none
      end
    end
  end

  def index?   = user.admin? || user.receptionist? || user.patient?
  def show?    = owner_or_staff?
  def new?     = user.admin? || user.receptionist?
  def create?  = new?
  def edit?    = (user.admin? || user.receptionist?) && record.draft?
  def update?  = edit?
  def destroy? = user.admin? && record.draft?
  def issue?   = (user.admin? || user.receptionist?) && record.draft?

  private

  def owner_or_staff?
    user.admin? || user.receptionist? ||
      (user.patient? && record.patient_profile == user.patient_profile)
  end
end
