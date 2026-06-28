class Admin::PagesController < Admin::BaseController
  before_action :set_page, only: [:show, :edit, :update, :destroy]

  def index
    @pages = Page.ordered
    authorize Page
  end

  def show
    authorize @page
  end

  def new
    @page = Page.new
    authorize @page
  end

  def create
    @page = Page.new(page_params)
    authorize @page
    if @page.save
      redirect_to admin_page_path(@page), notice: "Page created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @page
  end

  def update
    authorize @page
    @page.cover_image.purge if params[:page][:remove_cover_image] == "1"
    if @page.update(page_params)
      redirect_to admin_page_path(@page), notice: "Page updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @page
    if %w[about-us contact].include?(@page.slug)
      redirect_to admin_pages_path, alert: "\"#{@page.title}\" is a system page and cannot be deleted."
      return
    end
    @page.destroy
    redirect_to admin_pages_path, notice: "Page deleted."
  end

  private

  def set_page
    @page = Page.friendly.find(params[:id])
  end

  def page_params
    params.require(:page).permit(:title, :published, :body, :cover_image, :cover_image_url)
  end
end
