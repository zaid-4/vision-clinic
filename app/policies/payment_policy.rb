class PaymentPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.admin? || user.receptionist?
        scope.all
      elsif user.patient?
        scope.joins(:invoice).where(invoices: { patient_profile_id: user.patient_profile&.id })
      else
        scope.none
      end
    end
  end

  def index?  = user.admin? || user.receptionist? || user.patient?
  def show?   = user.admin? || user.receptionist? || patient_owns_invoice?
  def new?    = user.admin? || user.receptionist?
  def create? = new?

  private

  def patient_owns_invoice?
    user.patient? && record.invoice.patient_profile == user.patient_profile
  end
end
