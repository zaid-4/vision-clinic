class Admin::DoctorProfilesController < Admin::BaseController
  before_action :set_profile, only: [ :show, :edit, :update, :destroy ]

  def index
    @profiles = policy_scope(DoctorProfile).includes(:user).order("users.name")
  end

  def show
  end

  def new
    @profile = DoctorProfile.new
    authorize @profile
  end

  def create
    @profile = DoctorProfile.new(profile_params)
    authorize @profile
    if @profile.save
      redirect_to admin_doctor_profile_path(@profile), notice: "Doctor profile created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @profile.update(profile_params)
      redirect_to admin_doctor_profile_path(@profile), notice: "Doctor profile updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @profile.destroy
    redirect_to admin_doctor_profiles_path, notice: "Doctor profile deleted."
  end

  private

  def set_profile
    @profile = DoctorProfile.find(params[:id])
    authorize @profile
  end

  def profile_params
    params.require(:doctor_profile).permit(
      :user_id, :specialization, :qualification, :bio,
      :consultation_fee, :active, :profile_image
    )
  end
end
