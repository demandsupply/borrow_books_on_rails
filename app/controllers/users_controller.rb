class UsersController < ApplicationController
  

  def index
    @users = User.all
  end

  def show
  
  end

  def new

  end

  def create

  end

  def edit
    @user = User.find(params[:id])
    puts  "user: #{@user}"
  end

  def update
    @user = User.find(params[:id])
    puts  "user: #{@user}"
    if @user.update(user_params)
      redirect_to users_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :role, :avatar)
  end
end
