class Admin::ServicesController < Admin::BaseController
  before_action :set_service, only: [:show, :edit, :update, :destroy]

  def index
    @services = Service.ordered
  end

  def show; end

  def new
    @service = Service.new(position: (Service.maximum(:position) || 0) + 1)
  end

  def create
    @service = Service.new(service_params)
    if @service.save
      redirect_to admin_services_path, notice: "Service created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    @service.image.purge if params[:service][:remove_image] == "1"
    if @service.update(service_params)
      redirect_to admin_services_path, notice: "Service updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @service.destroy
    redirect_to admin_services_path, notice: "Service deleted."
  end

  private

  def set_service
    @service = Service.friendly.find(params[:id])
  end

  def service_params
    params.require(:service).permit(
      :title, :subtitle, :description, :icon, :published, :position, :image, :image_url, :body
    )
  end
end
