# Базовый контроллер приложения
class ApplicationController < ActionController::API
  # Фильтры
  before_action :set_default_response_format
  
  private
  
  # Установка формата ответа по умолчанию
  def set_default_response_format
    request.format = :json
  end
  
  # Аутентификация пользователя
  def authenticate_user!
    token = request.headers['Authorization']&.split(' ')&.last
    return render json: { error: 'Missing token' }, status: :unauthorized unless token
    
    begin
      decoded_token = JWT.decode(token, Rails.application.secret_key_base, true, algorithm: 'HS256')
      user_id = decoded_token[0]['user_id']
      @current_user = User.find_by(id: user_id)
      return render json: { error: 'Invalid token' }, status: :unauthorized unless @current_user
    rescue JWT::DecodeError
      return render json: { error: 'Invalid token' }, status: :unauthorized
    end
  end
  
  # Получение текущего пользователя
  def current_user
    @current_user
  end
end