# Модель пользователя
class User < ApplicationRecord
  has_secure_password
  
  # Связи
  has_many :projects, dependent: :destroy
  has_many :photos, dependent: :destroy
  has_many :orders, dependent: :destroy
  
  # Валидации
  validates :email, presence: true, uniqueness: true
  validates :first_name, :last_name, presence: true
  
  # Коллбэки
  before_create :generate_uuid
  
  private
  
  # Генерация UUID перед созданием
  def generate_uuid
    self.id = SecureRandom.uuid
  end
end