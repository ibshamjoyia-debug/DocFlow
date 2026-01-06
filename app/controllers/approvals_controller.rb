class ApprovalsController < ApplicationController
  before_action :set_approval, only: %i[update_status destroy]
  after_action :update_comments, only: %i[update_status]

  def index
    authorize Approval
    @approvals = policy_scope(Approval)
  rescue Pundit::NotAuthorizedError
    redirect_to documents_path, alert: "You are not authorized to access approvals."
  end

  def update_status
    authorize @approval

    status_action = params[:status_action]
    case status_action
    when "approve"
      if @approval.may_approve?
        @approval.approve!
        redirect_to approvals_path, notice: "Document approved."
      else
        redirect_to approvals_path, alert: "Document cannot be approved."
      end
    when "reject"
      if @approval.may_reject?
        @approval.reject!
        redirect_to approvals_path, notice: "Document rejected."
      else
        redirect_to approvals_path, alert: "Document cannot be rejected."
      end
    when "request_changes"
      if @approval.may_request_changes?
        @approval.request_changes!
        redirect_to approvals_path, notice: "Changes requested."
      else
        redirect_to approvals_path, alert: "Cannot request changes."
      end
    else
      redirect_to approvals_path, alert: "Invalid status action."
    end
  end

  def destroy
    authorize @approval
    @approval.destroy
    redirect_to approvals_path, notice: "Approval deleted."
  end

  private

  def set_approval
    @approval = Approval.find(params[:id])
  end

  def update_comments
    if params[:comments].present?
      @approval.update(comments: params[:comments])
    end
  end
end
