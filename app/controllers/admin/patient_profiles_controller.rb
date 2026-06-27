class Admin::PatientProfilesController < Admin::BaseController
  before_action :set_profile, only: [ :show, :edit, :update, :destroy ]

  def index
    @profiles = policy_scope(PatientProfile).includes(:user).order("users.name")
  end

  def show
  end

  def new
    @profile = PatientProfile.new
    authorize @profile
  end

  def create
    @profile = PatientProfile.new(profile_params)
    authorize @profile
    if @profile.save
      redirect_to admin_patient_profile_path(@profile), notice: "Patient profile created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @profile.update(profile_params)
      redirect_to admin_patient_profile_path(@profile), notice: "Patient profile updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @profile.destroy
    redirect_to admin_patient_profiles_path, notice: "Patient profile deleted."
  end

  private

  def set_profile
    @profile = PatientProfile.find(params[:id])
    authorize @profile
  end

  def profile_params
    params.require(:patient_profile).permit(
      :user_id, :date_of_birth, :gender, :address,
      :emergency_contact_name, :emergency_contact_phone,
      :blood_group, :notes
    )
  end
end
