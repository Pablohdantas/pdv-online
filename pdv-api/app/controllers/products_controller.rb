class ProductsController < ApplicationController
  before_action :authorize_request
  before_action :authorize_admin, only: [:create, :update, :destroy]
  before_action :set_product, only: [:show, :update, :destroy]

  def index
    products = Product.includes(:category).all
    render json: ProductBlueprint.render(products)
  end

  def show
    render json: ProductBlueprint.render(@product)
  end

  def create
    product = Product.new(product_params)

    if product.save
      render json: ProductBlueprint.render(product), status: :created
    else
      render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @product.update(product_params)
      render json: ProductBlueprint.render(@product)
    else
      render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    head :no_content
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
    params.permit(
      :name, :code, :stock_quantity, :min_stock, 
      :purchase_price, :sale_price, :active, :category_id
    )
  end
end