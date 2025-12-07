class UsersController < ApplicationController
  before_action :authorize_request
  before_action :authorize_admin, only: [:index, :create, :destroy, :update]
  before_action :set_user, only: [:show, :update, :destroy]

  def index
    caixas = User.caixa
    render json: UserBlueprint.render(caixas)
  end

  def show
    render json: UserBlueprint.render(@user)
  end

  def create
    user = User.new(user_params)
    
    if user.save
      render json: {
        message: 'Usuário criado com sucesso',
        user: UserBlueprint.render_as_hash(user) 
      }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @user.update(user_params)
      render json: UserBlueprint.render(@user)
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @user.destroy
    head :no_content
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.permit(:name, :email, :password, :password_confirmation, :role)
  end
end