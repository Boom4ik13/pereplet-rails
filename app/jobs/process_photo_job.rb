class ProcessPhotoJob < ApplicationJob
  queue_as :default
  
  def perform(photo_id)
    photo = Photo.find(photo_id)
    
    # Update status to processing
    photo.update(processing_status: 'processing')
    
    # Simulate photo processing (in a real app, this would do actual work)
    # This might include:
    # - Resizing the photo
    # - Creating thumbnails
    # - Extracting metadata
    # - Running AI analysis
    
    # For now, we'll just simulate the work with a sleep
    sleep(2)
    
    # Update status to completed
    photo.update(processing_status: 'completed')
    
  rescue StandardError => e
    # Log the error and update photo status to failed
    Rails.logger.error "ProcessPhotoJob failed for photo #{photo_id}: #{e.message}"
    photo&.update(processing_status: 'failed')
  end
end