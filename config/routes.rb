Rails.application.routes.draw do
  # API routes
  namespace :api do
    namespace :v1 do
      # Authentication
      post '/auth/register', to: 'users#create'
      post '/auth/login', to: 'users#login'
      post '/auth/logout', to: 'users#logout'
      post '/auth/refresh', to: 'users#refresh'
      
      # Users
      get '/users/profile', to: 'users#profile'
      put '/users/profile', to: 'users#update_profile'
      
      # Projects
      resources :projects, only: [:index, :show, :create, :update, :destroy] do
        post :sort, on: :member
      end
      
      # Photos
      resources :photos, only: [:show, :create, :update, :destroy]
      
      # Orders
      resources :orders, only: [:index, :show, :create] do
        put :status, on: :member
        post :pay, on: :member
      end
    end
  end
  
  # Root route
  root 'home#index'
end