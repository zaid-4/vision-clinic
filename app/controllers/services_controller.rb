class ServicesController < ApplicationController
  def index
    @services = Service.published
  end

  def show
    @service = Service.friendly.find(params[:slug])
    redirect_to root_path, alert: "Service not available." unless @service.published?
    @other_services = Service.published.where.not(id: @service.id).limit(3)
  end
end
