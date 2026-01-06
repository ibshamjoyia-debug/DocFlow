class DocumentPolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    admin? || owns_document? || user.is_a?(Reviewer) && record.approvals.exists?(user_id: user.id)
  end

  def create?
    submitter?
  end

  def update?
    owns_document? && record.draft?
  end

  def destroy?
    owns_document?
  end

  def submit?
    owns_document? && record.draft?
  end

  def revise?
    owns_document? && record.changes_requested?
  end

  class Scope
    attr_reader :user, :scope

    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      if user.is_a?(Admin)
        scope.all
      else
        scope.where(user_id: user.id)
      end
    end
  end

  private

  def owns_document?
    record.user == user
  end

  def admin?
    user.is_a?(Admin)
  end

  def submitter?
    user.is_a?(Submitter)
  end
end
