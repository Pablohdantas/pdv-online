class CategoriesController < ApplicationController
  before_action :authorize_request
  before_action :authorize_admin, only: [:create, :update, :destroy]
  before_action :set_category, only: [:show, :update, :destroy]

  def index
    categories = Category.all
    render json: CategoryBlueprint.render(categories)
  end

  def show
    render json: CategoryBlueprint.render(@category)
  end

  def create
    category = Category.new(category_params)

    if category.save  
      render json: CategoryBlueprint.render(category), status: :created
    else
      render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @category.update(category_params)
      render json: CategoryBlueprint.render(@category)
    else
      render json: { errors: @category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @category.destroy
    head :no_content
  end

  private

  def set_category
    @category = Category.find(params[:id])
  end

  def category_params
    params.permit(:name)
  end
end