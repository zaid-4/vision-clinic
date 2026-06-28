class PagePolicy < ApplicationPolicy
  class Scope < Scope
    def resolve = user&.admin? || user&.content_manager? ? scope.all : scope.published
  end

  def index?   = true
  def show?    = record.published? || user&.admin? || user&.content_manager?
  def new?     = user&.admin? || user&.content_manager?
  def create?  = new?
  def edit?    = new?
  def update?  = new?
  def destroy? = user&.admin?
end
