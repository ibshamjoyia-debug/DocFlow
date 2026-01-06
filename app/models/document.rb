class Document < ApplicationRecord
  include AASM

  belongs_to :user
  has_many :approvals, dependent: :destroy

  validates :title, :document_type, presence: true

  def changes_requested?
    approvals.any?(&:changes_requested?)
  end

  aasm column: "state" do
    state :draft, initial: true
    state :under_review
    state :changes_requested
    state :approved
    state :rejected

    event :submit do
      transitions from: :draft, to: :under_review
    end

    event :request_changes do
      transitions from: :under_review, to: :changes_requested
    end

    event :revise do
      transitions from: :changes_requested, to: :draft
      after :reset_change_requested_approvals
    end

    event :approve do
      transitions from: :under_review, to: :approved
    end

    event :reject do
      transitions from: :under_review, to: :rejected
    end
  end

  private

  def reset_change_requested_approvals
    approvals.each do |approval|
      approval.reset! if approval.may_reset?
    end
  end
end
