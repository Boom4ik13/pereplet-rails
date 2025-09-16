class PhotosController < ApplicationController
  before_action :authenticate_user!
  before_action :set_photo, only: [:show, :update, :destroy]
  
  def show
    render json: @photo
  end
  
  def create
    @photo = current_user.photos.new(photo_params)
    @photo.project = Project.find(params[:project_id]) if params[:project_id]
    
    if @photo.save
      render json: @photo, status: :created
    else
      render json: { errors: @photo.errors }, status: :unprocessable_entity
    end
  end
  
  def update
    if @photo.update(photo_params)
      render json: @photo
    else
      render json: { errors: @photo.errors }, status: :unprocessable_entity
    end
  end
  
  def destroy
    @photo.destroy
    render json: { message: 'Photo deleted successfully' }
  end
  
  private
  
  def set_photo
    @photo = current_user.photos.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Photo not found' }, status: :not_found
  end
  
  def photo_params
    params.require(:photo).permit(:original_filename, :file_size, :width, :height, :format, 
                                  :page_number, :position_x, :position_y, :scale, :rotation)
  end
end