class Admin::DocumentsController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_admin
  before_action :set_document, only: [ :get_reviewers, :update_reviewers ]

  def index
    @documents = policy_scope([ :admin, Document ])
  end

  def get_reviewers
    authorize [ :admin, @document ]
    @reviewers = Reviewer.all
  end

  def update_reviewers
  authorize [ :admin, @document ]

  selected_reviewer_ids = params[:reviewer_ids] || []

  document = Document.includes(:approvals).find(@document.id)

  current_approvals = document.approvals.select { |a| a.approver_role == "reviewer" }
  current_reviewer_ids = current_approvals.map(&:user_id)

  selected_reviewer_ids.each do |reviewer_id|
    next if current_reviewer_ids.include?(reviewer_id.to_i)

    document.approvals.create!(
      user_id: reviewer_id,
      approver_role: "reviewer",
      status: "pending"
    )
  end

  current_approvals.each do |approval|
    unless selected_reviewer_ids.include?(approval.user_id.to_s)
      approval.destroy
    end
  end

    redirect_to admin_documents_path, notice: "Reviewers updated successfully!"
  end

  private

  def set_document
    @document = Document.find(params[:id])
  end

  def ensure_admin
    unless current_user.is_a?(Admin)
      redirect_to documents_path, alert: "Access denied"
    end
  end
end
