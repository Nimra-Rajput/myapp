class SessionsController < ApplicationController
  def signin
  end

  def create
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to root_path, notice: "Signed in."
    else
      flash.now[:alert] = "Invalid email or password"
      render :signin, status: :unprocessable_entity
    end
  end

  def signup
    @user = User.new
  end

  def register
    @user = User.new(user_params)
    if @user.save
      redirect_to signin_path, notice: "Account created. Please sign in."
    else
      flash.now[:alert] = @user.errors.full_messages.to_sentence
      render :signup, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to signin_path
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end
