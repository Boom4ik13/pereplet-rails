# Контроллер для управления пользователями и аутентификацией
class UsersController < ApplicationController
  # Фильтры
  before_action :authenticate_user!, except: [:create, :login]
  
  # Создание нового пользователя
  def create
    @user = User.new(user_params)
    if @user.save
      render json: { message: 'User created successfully' }, status: :created
    else
      render json: { errors: @user.errors }, status: :unprocessable_entity
    end
  end
  
  # Вход пользователя в систему
  def login
    @user = User.find_by(email: params[:email])
    if @user && @user.authenticate(params[:password])
      token = JWT.encode({ user_id: @user.id }, Rails.application.secret_key_base, 'HS256')
      render json: { token: token, user: @user }
    else
      render json: { error: 'Invalid credentials' }, status: :unauthorized
    end
  end
  
  # Получение профиля текущего пользователя
  def profile
    render json: current_user
  end
  
  # Обновление профиля текущего пользователя
  def update_profile
    if current_user.update(profile_params)
      render json: current_user
    else
      render json: { errors: current_user.errors }, status: :unprocessable_entity
    end
  end
  
  private
  
  # Параметры для создания пользователя
  def user_params
    params.require(:user).permit(:email, :password, :first_name, :last_name, :phone)
  end
  
  # Параметры для обновления профиля
  def profile_params
    params.require(:user).permit(:first_name, :last_name, :phone)
  end
end