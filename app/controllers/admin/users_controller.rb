class Admin::UsersController < Admin::BaseController
  before_action :require_full_admin!

  def index
    @pagy, @users = pagy(User.order(:name))
  end

  def show
    @user = User.find(params[:id])
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to admin_user_path(@user), notice: "User created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])
    if @user.update(user_params)
      redirect_to admin_user_path(@user), notice: "User updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user = User.find(params[:id])
    @user.destroy
    redirect_to admin_users_path, notice: "User deleted."
  end

  private

  def require_full_admin!
    redirect_to admin_dashboard_path, alert: "Access denied." unless current_user.admin?
  end

  def user_params
    params.require(:user).permit(:name, :email, :phone, :role, :active, :password, :password_confirmation)
  end
end
