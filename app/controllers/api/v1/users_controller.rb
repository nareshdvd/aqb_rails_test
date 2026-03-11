class Api::V1::UsersController < ApplicationController
  def create
    user = User.new(user_params)
    if user.save
      render json: {
        user: Users::ShowSerializer.new(user)
      }
    else
      render_error("Invalid data", errors: user.errors.messages)
    end
  end

  private

  def user_params
    params.require(:user).permit(
      :email,
      :full_name,
      posts: [:title, :status]
    )
  end
end
