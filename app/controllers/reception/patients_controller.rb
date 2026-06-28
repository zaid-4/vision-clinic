class Reception::PatientsController < Reception::BaseController
  before_action :set_patient, only: [ :show, :edit, :update ]

  def index
    @pagy, @patient_profiles = pagy(
      policy_scope(PatientProfile).includes(:user).order("users.name")
    )
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(new_patient_params.merge(role: :patient, password: SecureRandom.hex(8)))
    if @user.save
      redirect_to reception_patient_path(@user.patient_profile), notice: "Patient registered. A password reset email should be sent to #{@user.email}."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    authorize @patient_profile
    @appointments = @patient_profile.appointments.order(scheduled_at: :desc).limit(5)
    @invoices     = @patient_profile.invoices.order(created_at: :desc).limit(5)
  end

  def edit
    authorize @patient_profile
  end

  def update
    authorize @patient_profile
    if @patient_profile.update(patient_params)
      redirect_to reception_patient_path(@patient_profile), notice: "Patient updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_patient
    @patient_profile = PatientProfile.find(params[:id])
  end

  def new_patient_params
    params.require(:user).permit(:name, :email, :phone)
  end

  def patient_params
    params.require(:patient_profile).permit(
      :date_of_birth, :gender, :blood_group, :address,
      :emergency_contact_name, :emergency_contact_phone
    )
  end
end
