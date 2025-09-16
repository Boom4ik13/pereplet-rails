class ProjectsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_project, only: [:show, :update, :destroy, :sort]
  
  def index
    @projects = current_user.projects
    render json: @projects
  end
  
  def show
    render json: @project
  end
  
  def create
    @project = current_user.projects.new(project_params)
    if @project.save
      render json: @project, status: :created
    else
      render json: { errors: @project.errors }, status: :unprocessable_entity
    end
  end
  
  def update
    if @project.update(project_params)
      render json: @project
    else
      render json: { errors: @project.errors }, status: :unprocessable_entity
    end
  end
  
  def destroy
    @project.destroy
    render json: { message: 'Project deleted successfully' }
  end
  
  def sort
    # This will trigger the AI sorting service
    # For now, we'll just return a placeholder response
    render json: { message: 'AI sorting initiated', project_id: @project.id }
  end
  
  private
  
  def set_project
    @project = current_user.projects.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Project not found' }, status: :not_found
  end
  
  def project_params
    params.require(:project).permit(:title, :description, :format, :page_count, :layout_data)
  end
end