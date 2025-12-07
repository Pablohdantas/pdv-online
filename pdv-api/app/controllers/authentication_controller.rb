class AuthenticationController < ApplicationController
  def login
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      token = JsonWebToken.encode(user_id: user.id)

      render json: {token: token, user: user.as_json(except: :password_digest)}, status: :ok
    else
      render json: {error: "Email ou senha inválidos"}, status: :unauthorized
    end
  end
end
