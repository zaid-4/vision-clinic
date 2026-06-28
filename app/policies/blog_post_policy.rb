class BlogPostPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      if user.admin? || user.content_manager?
        scope.all
      elsif user.doctor?
        scope.by_author(user)
      else
        scope.published
      end
    end
  end

  def index?   = true
  def show?    = record.published? || author_or_admin?
  def new?     = can_author?
  def create?  = can_author?
  def edit?    = author_or_admin?
  def update?  = author_or_admin?
  def destroy? = user.admin? || user.content_manager?
  def publish?   = user.admin? || user.content_manager?
  def unpublish? = publish?

  private

  def can_author?
    user.admin? || user.content_manager? || user.doctor?
  end

  def author_or_admin?
    user.admin? || user.content_manager? ||
      (user.doctor? && record.author == user)
  end
end
