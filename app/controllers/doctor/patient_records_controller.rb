class Doctor::PatientRecordsController < Doctor::BaseController
  before_action :set_patient_profile
  before_action :set_record, only: [:show, :edit, :update]

  def index
    @records = policy_scope(PatientRecord).for_patient(@patient_profile).recent
  end

  def show
    authorize @record
  end

  def new
    @record = PatientRecord.new(
      patient_profile: @patient_profile,
      doctor_profile: current_user.doctor_profile,
      appointment_id: params[:appointment_id]
    )
    authorize @record
  end

  def create
    @record = PatientRecord.new(record_params)
    @record.patient_profile = @patient_profile
    @record.doctor_profile  = current_user.doctor_profile
    authorize @record
    if @record.save
      redirect_to doctor_patient_profile_patient_record_path(@patient_profile, @record),
                  notice: "Record saved."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @record
  end

  def update
    authorize @record
    if @record.update(record_params)
      redirect_to doctor_patient_profile_patient_record_path(@patient_profile, @record),
                  notice: "Record updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_patient_profile
    @patient_profile = PatientProfile.find(params[:patient_profile_id])
  end

  def set_record
    @record = @patient_profile.patient_records.find(params[:id])
  end

  def record_params
    params.require(:patient_record).permit(
      :appointment_id, :chief_complaint, :diagnosis,
      :examination_notes, :visit_type, :clinical_notes
    )
  end
end
