class OrdersController < ApplicationController
  def index
    render json: Order.all.includes(:product)
  end

  def create
    order = Order.new(order_params)
    if order.save
      render json: order, status: :created
    else
      render json: order.errors, status: :unprocessable_entity
    end
  end

  private

  def order_params
    params.require(:order).permit(:buyer_email, :product_id)
  end
end