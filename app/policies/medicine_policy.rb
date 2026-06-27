class MedicinePolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      user.admin? || user.doctor? || user.pharmacist? ? scope.all : scope.none
    end
  end

  def index?   = user.admin? || user.doctor? || user.pharmacist?
  def show?    = index?
  def new?     = user.admin?
  def create?  = user.admin?
  def edit?    = user.admin?
  def update?  = user.admin?
  def destroy? = user.admin?
end
