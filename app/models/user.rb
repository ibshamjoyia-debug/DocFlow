class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :approvals, dependent: :destroy
  has_many :document_audit_logs, dependent: :destroy
  has_many :documents, dependent: :destroy
  validates :email, presence: true, uniqueness: true
end
