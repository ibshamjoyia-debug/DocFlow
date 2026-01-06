class DocumentAuditLog < ApplicationRecord
  belongs_to :document
  belongs_to :user
  validates :action, presence: true
  validates :from_state, presence: true
  validates :to_state, presence: true
end
