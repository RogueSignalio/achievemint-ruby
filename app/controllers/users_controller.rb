class UsersController < ApplicationController
  before_action :set_content_type
  before_action :doorkeeper_authorize!

  def create
    @user = User.new(user_params)

    if @user.save
      render json: { status: 'success', user: @user }, except: [:password, :session, :oauth_tokens], status: :created
    else
      render json: { status: 'error', errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private


  def set_content_type
    request.format = :json
  end

  def user_params
    params.require(:user).permit(:email, :name)
  end
end
