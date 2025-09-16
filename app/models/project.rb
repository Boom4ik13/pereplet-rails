# Модель проекта фотокниги
class Project < ApplicationRecord
  # Связи
  belongs_to :user
  has_many :photos, dependent: :destroy
  has_one :order, dependent: :destroy
  
  # Валидации
  validates :title, presence: true
  validates :format, presence: true
  validates :page_count, presence: true, numericality: { greater_than: 0 }
  
  # Перечисления
  enum status: { draft: 'draft', in_progress: 'in_progress', review: 'review', 
                 completed: 'completed', archived: 'archived' }
  
  # Коллбэки
  before_create :generate_uuid
end