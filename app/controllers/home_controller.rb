class HomeController < ApplicationController
  def index
    render json: { 
      message: "Welcome to Pereplet API", 
      version: "1.0",
      documentation: "/api/docs"
    }
  end
end