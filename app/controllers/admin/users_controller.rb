class Admin::UsersController < Admin::BaseController
  before_action :require_full_admin_or_super!

  def index
    scope = if current_user.super_admin?
      User.where.not(role: :patient)
    else
      User.where.not(role: [:super_admin, :patient])
    end
    @pagy, @users = pagy(scope.order(:name))
  end

  def show
    @user = find_user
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
    @user = find_user
  end

  def update
    @user = find_user
    if @user.update(user_params)
      redirect_to admin_user_path(@user), notice: "User updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user = find_user
    @user.destroy
    redirect_to admin_users_path, notice: "User deleted."
  end

  private

  def find_user
    scope = current_user.super_admin? ? User.all : User.where.not(role: :super_admin)
    scope.find(params[:id])
  end

  def require_full_admin_or_super!
    unless current_user.admin? || current_user.super_admin?
      redirect_to admin_dashboard_path, alert: "Access denied."
    end
  end

  def user_params
    params.require(:user).permit(:name, :email, :phone, :role, :active, :password, :password_confirmation)
  end
end
