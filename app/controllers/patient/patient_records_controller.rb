class Patient::PatientRecordsController < Patient::BaseController
  before_action :set_record, only: [:show]

  def index
    @records = policy_scope(PatientRecord)
                 .for_patient(current_user.patient_profile)
                 .recent
    authorize PatientRecord
  end

  def show
    authorize @record
  end

  private

  def set_record
    @record = current_user.patient_profile.patient_records.find(params[:id])
  end
end
