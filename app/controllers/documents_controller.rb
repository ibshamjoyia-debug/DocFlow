class DocumentsController < ApplicationController
  before_action :set_document, only: %i[show edit update destroy submit revise]

  def index
    @documents = policy_scope(Document)
  end

  def show
    authorize @document
  end

  def new
    @document = Document.new
    authorize @document
  end

  def create
    @document = Document.new(document_params)
    @document.user = current_user
    authorize @document

    if @document.save
      redirect_to @document, notice: "Document created successfully."
    else
      render :new
    end
  end

  def edit
    authorize @document
  end

  def update
    authorize @document

    if @document.update(document_params)
      redirect_to @document, notice: "Document updated successfully."
    else
      render :edit
    end
  end

  def destroy
    authorize @document
    @document.destroy
    redirect_to documents_path, notice: "Document deleted."
  end

  def submit
    authorize @document, :submit?

    if @document.submit!
      redirect_to @document, notice: "Document submitted."
    else
      redirect_to @document, alert: "Failed to submit."
    end
  end

  def revise
    authorize @document, :revise?

    if @document.revise!
      redirect_to @document, notice: "Document moved back to draft."
    else
      redirect_to @document, alert: "Failed to revise."
    end
  end

  private

  def set_document
    @document = Document.find(params[:id])
  end

  def document_params
    params.require(:document).permit(:title, :document_type)
  end
end
