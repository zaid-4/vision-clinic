class Admin::SiteSettingsController < Admin::BaseController
  def show
    authorize SiteSetting
    @settings = SiteSetting.all_as_hash
  end

  def update
    authorize SiteSetting
    params[:settings]&.each do |key, value|
      SiteSetting.set(key, value) if SiteSetting::DEFAULTS.key?(key)
    end
    redirect_to admin_site_settings_path, notice: "Settings saved."
  end
end
