# class ApprovalPolicy < ApplicationPolicy
#   def index?
#     admin? || reviewer?
#   end

#   def approve?
#     reviewer_owns_approval?
#   end

#   def reject?
#     reviewer_owns_approval?
#   end

#   def request_changes?
#     reviewer_owns_approval?
#   end

#   def destroy?
#     admin? || reviewer?
#   end

#   class Scope
#     attr_reader :user, :scope

#     def initialize(user, scope)
#       @user = user
#       @scope = scope
#     end

#     def resolve
#       if user.is_a?(Admin)
#         scope.all
#       elsif user.is_a?(Reviewer)
#         scope.where(user_id: user.id, approver_role: "reviewer")
#       else
#         scope.none
#       end
#     end
#   end

#   private

#   def reviewer_owns_approval?
#     # reviewer? && record.user == user.id && record.pending?
#     #  reviewer? && record.pending?
#     record.user == user
#   end

#   def admin?
#     user.is_a?(Admin)
#   end

#   def reviewer?
#     user.is_a?(Reviewer)
#   end
# end
class ApprovalPolicy < ApplicationPolicy
  def index?
    admin? || reviewer?
  end

  def update_status?
    reviewer_owns_approval?
  end

  def destroy?
    admin? || reviewer?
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
      elsif user.is_a?(Reviewer)
        scope.where(user_id: user.id, approver_role: "reviewer")
      else
        scope.none
      end
    end
  end

  private

  def reviewer_owns_approval?
    # reviewer? && record.user == user.id && record.pending?
    #  reviewer? && record.pending?
    record.user == user
  end

  def admin?
    user.is_a?(Admin)
  end

  def reviewer?
    user.is_a?(Reviewer)
  end
end
