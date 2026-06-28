class SiteSettingPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve = scope.all
  end

  def index?  = user.admin? || user.content_manager?
  def update? = index?
end
