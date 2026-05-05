class ProductsController < ApplicationController
  def index
    render json: Product.all.includes(:creator)
  end

  def show
    render json: Product.find(params[:id])
  end

  def create
    product = Product.new(product_params)
    if product.save
      render json: product, status: :created
    else
      render json: product.errors, status: :unprocessable_entity
    end
  end

  def destroy
    Product.find(params[:id]).destroy
    head :no_content
  end

  private

  def product_params
    params.require(:product).permit(:title, :description, :price, :creator_id)
  end
end