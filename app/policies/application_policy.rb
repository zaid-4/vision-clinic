# frozen_string_literal: true

class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end

  def super_admin? = user&.super_admin?

  def index?   = user.admin?   || super_admin?
  def show?    = user.admin?   || super_admin?
  def create?  = user.admin?   || super_admin?
  def new?     = create?
  def update?  = user.admin?   || super_admin?
  def edit?    = update?
  def destroy? = user.admin?   || super_admin?

  class Scope
    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      raise NoMethodError, "You must define #resolve in #{self.class}"
    end

    private

    attr_reader :user, :scope
  end
end
