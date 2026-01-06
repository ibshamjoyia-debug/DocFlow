class Admin::DocumentPolicy < ApplicationPolicy
  def index?
    admin?
  end

  def get_reviewers?
    admin?
  end

  def update_reviewers?
    admin?
  end

  class Scope < Scope
    def resolve
      if user.is_a?(Admin)
        scope.all
      else
        scope.none
      end
    end
  end

  private

  def admin?
    user.is_a?(Admin)
  end
end
