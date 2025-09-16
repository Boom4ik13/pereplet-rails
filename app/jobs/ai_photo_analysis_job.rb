class AIPhotoAnalysisJob < ApplicationJob
  queue_as :ai_analysis
  
  def perform(photo_id)
    PhotoService.analyze_with_ai(photo_id)
  rescue StandardError => e
    Rails.logger.error "AIPhotoAnalysisJob failed for photo #{photo_id}: #{e.message}"
    raise e
  end
end