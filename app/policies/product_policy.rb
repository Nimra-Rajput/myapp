class ProductPolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    true
  end

  def create?
    user_has_role?(:super_admin, :admin)
  end

  def edit?
    user_has_role?(:super_admin, :admin)
  end

  def update?
    user_has_role?(:super_admin, :admin)
  end

  def destroy?
    user_has_role?(:super_admin)
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end

  private

  def user_has_role?(*roles)
    user && roles.any? { |role| user.respond_to?("#{role}?") && user.public_send("#{role}?") }
  end
end
