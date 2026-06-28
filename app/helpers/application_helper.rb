module ApplicationHelper
  include Pagy::Frontend

  def nav_pages
    @nav_pages ||= Page.published.where.not(slug: "services").order(:title)
  end

  def nav_settings
    @nav_settings ||= SiteSetting.all_as_hash
  end
  EVENT_BADGE_COLORS = { "create" => "success", "update" => "primary", "destroy" => "danger" }.freeze

  def event_badge_color(event)
    EVENT_BADGE_COLORS.fetch(event.to_s, "secondary")
  end

  # Returns the best available image URL for a record.
  # Priority: uploaded file → image_url/cover_image_url field → nil
  def record_image_url(record, field: :image)
    url_field = field == :image ? :image_url : :cover_image_url
    attached  = record.try(field)
    if attached&.attached?
      url_for(attached)
    elsif record.try(url_field).present?
      record.send(url_field)
    end
  end

  def dashboard_path_for(user)
    case user.role
    when "super_admin"   then admin_dashboard_path
    when "admin"         then admin_dashboard_path
    when "doctor"        then doctor_dashboard_path
    when "patient"       then patient_dashboard_path
    when "receptionist"  then reception_dashboard_path
    when "pharmacist"    then pharmacy_dashboard_path
    when "content_manager" then admin_dashboard_path
    else root_path
    end
  end
end
