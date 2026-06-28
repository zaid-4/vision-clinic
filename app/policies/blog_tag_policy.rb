class BlogTagPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve = scope.all
  end

  def index?   = true
  def new?     = user.admin? || user.content_manager?
  def create?  = new?
  def edit?    = new?
  def update?  = new?
  def destroy? = user.admin?
end
