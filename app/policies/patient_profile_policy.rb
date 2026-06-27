class PatientProfilePolicy < ApplicationPolicy
  def index?   = user.admin? || user.receptionist? || user.doctor?
  def show?    = user.admin? || user.receptionist? || user.doctor? || (user.patient? && record.user_id == user.id)
  def create?  = user.admin? || user.receptionist?
  def new?     = create?
  def update?  = user.admin? || user.receptionist?
  def edit?    = update?
  def destroy? = user.admin?

  class Scope < ApplicationPolicy::Scope
    def resolve
      case user.role
      when "admin", "receptionist", "doctor" then scope.all
      when "patient" then scope.where(user: user)
      else scope.none
      end
    end
  end
end
