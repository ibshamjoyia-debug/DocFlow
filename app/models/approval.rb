class Approval < ApplicationRecord
  include AASM

  belongs_to :document
  belongs_to :user

  validates :approver_role, presence: true

  aasm column: "status" do
    state :pending, initial: true
    state :approved
    state :rejected
    state :changes_requested

    event :approve do
      transitions from: :pending, to: :approved
      after :update_document_state
    end

    event :reject do
      transitions from: :pending, to: :rejected
      after :update_document_state
    end

    event :request_changes do
      transitions from: :pending, to: :changes_requested
      after :update_document_state
    end

    event :reset do
      transitions from: :changes_requested, to: :pending
    end
  end

  private

  def update_document_state
    document.reload

    if document.approvals.all?(&:approved?)
      document.approve! if document.may_approve?
    elsif document.approvals.any?(&:rejected?)
      document.reject! if document.may_reject?
    elsif document.approvals.any?(&:changes_requested?)
      document.request_changes! if document.may_request_changes?
    end
  end
end
