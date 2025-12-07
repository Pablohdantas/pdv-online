class ApplicationController < ActionController::API
  attr_reader :current_user

  private

  def authorize_request
    header = request.headers['Authorization']
    
    token = header&.split(' ')&.last
    
    decoded = JsonWebToken.decode(token)

    if decoded
      @current_user = User.find(decoded[:user_id])
    else
      render json: { error: 'Token inválido ou expirado' }, status: :unauthorized
    end

  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Usuário não encontrado' }, status: :unauthorized
  rescue JWT::DecodeError
    render json: { error: 'Token malformado' }, status: :unauthorized
  end

  def authorize_admin
    unless @current_user.admin?
      render json: { error: 'Acesso negado' }, status: :forbidden
    end
  end
end