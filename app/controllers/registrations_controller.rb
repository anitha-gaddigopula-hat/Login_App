class RegistrationsController < ApplicationController
  def new
    @user=User.new       # instance variable (we can use it in views)
  end
  def create
    @user=User.new(user_params)
    if @user.save
      session[:user_id]=@user.id
      redirect_to root_path, notice: "Successfully created account"
    else
      render :new           # registrations#new
    end

    # params
    # Parameters: {"authenticity_token" => "[FILTERED]", "user" => {"email" => "[FILTERED]", "password" => "[FILTERED]", "password_confirmation" => "[FILTERED]"}, "commit" => "Sign Up"}
    # params[:user]
    # {"email" => "anithagaddigopula@gmail.com", "password" => "123456", "password_confirmation" => "123456"}
  end

  private
  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end
