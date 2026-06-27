class DoctorProfilePolicy < ApplicationPolicy
  def index?   = user.admin?
  def show?    = user.admin? || (user.doctor? && record.user_id == user.id)
  def create?  = user.admin?
  def new?     = create?
  def update?  = user.admin? || (user.doctor? && record.user_id == user.id)
  def edit?    = update?
  def destroy? = user.admin?

  class Scope < ApplicationPolicy::Scope
    def resolve
      user.admin? ? scope.all : scope.where(user: user)
    end
  end
end
