class Admin::AuditLogController < Admin::BaseController
  AUDITED_TYPES = %w[User Appointment PatientRecord Prescription Invoice Payment].freeze

  def index
    authorize :audit_log, :index?

    @versions = PaperTrail::Version.order(created_at: :desc)

    if params[:item_type].present? && AUDITED_TYPES.include?(params[:item_type])
      @versions = @versions.where(item_type: params[:item_type])
    end

    if params[:whodunnit].present?
      @versions = @versions.where(whodunnit: params[:whodunnit])
    end

    @pagy, @versions = pagy(@versions, limit: 50)
    @item_types = AUDITED_TYPES
    @users = User.order(:name).pluck(:name, :id)
  end
end
