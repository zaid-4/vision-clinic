class Admin::BlogCategoriesController < Admin::BaseController
  before_action :set_category, only: [:show, :edit, :update, :destroy]

  def index
    @categories = BlogCategory.ordered
    authorize BlogCategory
  end

  def show
    authorize @category
  end

  def new
    @category = BlogCategory.new
    authorize @category
  end

  def create
    @category = BlogCategory.new(category_params)
    authorize @category
    if @category.save
      redirect_to admin_blog_categories_path, notice: "Category created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @category
  end

  def update
    authorize @category
    if @category.update(category_params)
      redirect_to admin_blog_categories_path, notice: "Category updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @category
    @category.destroy
    redirect_to admin_blog_categories_path, notice: "Category deleted."
  end

  private

  def set_category
    @category = BlogCategory.find(params[:id])
  end

  def category_params
    params.require(:blog_category).permit(:name)
  end
end
