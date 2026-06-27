class Admin::PatientRecordsController < Admin::BaseController
  before_action :set_patient_profile
  before_action :set_record, only: [:show, :edit, :update, :destroy]

  def index
    @records = policy_scope(PatientRecord).for_patient(@patient_profile).recent
  end

  def show
    authorize @record
  end

  def new
    @record = PatientRecord.new(patient_profile: @patient_profile)
    authorize @record
  end

  def create
    @record = PatientRecord.new(record_params)
    @record.patient_profile = @patient_profile
    authorize @record
    if @record.save
      redirect_to admin_patient_profile_patient_records_path(@patient_profile),
                  notice: "Patient record created."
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
      redirect_to admin_patient_profile_patient_record_path(@patient_profile, @record),
                  notice: "Record updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @record
    @record.destroy
    redirect_to admin_patient_profile_patient_records_path(@patient_profile),
                notice: "Record deleted."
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
      :doctor_profile_id, :appointment_id,
      :chief_complaint, :diagnosis, :examination_notes,
      :visit_type, :clinical_notes
    )
  end
end
