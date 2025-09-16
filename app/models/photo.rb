# Модель фотографии
class Photo < ApplicationRecord
  # Связи
  belongs_to :project
  belongs_to :user
  
  # Валидации
  validates :original_filename, presence: true
  validates :file_size, presence: true
  validates :width, :height, presence: true
  
  # Перечисления
  enum source: { upload: 'upload', yandex_disk: 'yandex_disk', 
                 google_drive: 'google_drive', url: 'url' }
  enum processing_status: { pending: 'pending', processing: 'processing', 
                           completed: 'completed', failed: 'failed' }
  
  # Коллбэки
  before_create :generate_uuid
end