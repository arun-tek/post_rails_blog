class UsersController < ApplicationController
  def create
    user = User.new(user_params)
    if user.save
      token = JwtToken.encode(user_id: user.id)
      render json: {user: user.full_name, token: token}
    else
      render json: user.errors, status: :unprocessable_entity
    end
  end

  def login
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      token = JwtToken.encode(user_id: user.id)
      render json: {user: user.full_name, token: token}
    else
      render json: {error: 'Invalid user'}, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.permit(:full_name, :email, :password)
  end
end
