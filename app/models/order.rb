# Модель заказа
class Order < ApplicationRecord
  # Связи
  belongs_to :user
  belongs_to :project
  
  # Валидации
  validates :total_price, presence: true, 
            numericality: { greater_than_or_equal_to: 0 }
  
  # Перечисления
  enum status: { pending: 'pending', paid: 'paid', processing: 'processing', 
                 printing: 'printing', shipped: 'shipped', delivered: 'delivered',
                 cancelled: 'cancelled', refunded: 'refunded' }
  
  # Коллбэки
  before_create :generate_uuid
  before_create :generate_order_number
  
  private
  
  # Генерация номера заказа
  def generate_order_number
    self.order_number = "PB#{Time.current.strftime('%Y%m%d')}-#{SecureRandom.hex(4).upcase}"
  end
end