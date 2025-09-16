class OrdersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_order, only: [:show, :update_status, :pay]
  
  def index
    @orders = current_user.orders
    render json: @orders
  end
  
  def show
    render json: @order
  end
  
  def create
    @order = current_user.orders.new(order_params)
    @order.project = Project.find(params[:project_id]) if params[:project_id]
    
    if @order.save
      render json: @order, status: :created
    else
      render json: { errors: @order.errors }, status: :unprocessable_entity
    end
  end
  
  def update_status
    if @order.update(status: params[:status])
      render json: @order
    else
      render json: { errors: @order.errors }, status: :unprocessable_entity
    end
  end
  
  def pay
    # This would integrate with a payment system
    # For now, we'll just update the status to 'paid'
    if @order.update(status: 'paid')
      render json: { message: 'Order paid successfully', order: @order }
    else
      render json: { errors: @order.errors }, status: :unprocessable_entity
    end
  end
  
  private
  
  def set_order
    @order = current_user.orders.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Order not found' }, status: :not_found
  end
  
  def order_params
    params.require(:order).permit(:total_price, :delivery_info, :payment_data)
  end
end