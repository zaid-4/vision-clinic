class Admin::BlogTagsController < Admin::BaseController
  before_action :set_tag, only: [:edit, :update, :destroy]

  def index
    @tags = BlogTag.ordered
    authorize BlogTag
  end

  def new
    @tag = BlogTag.new
    authorize @tag
  end

  def create
    @tag = BlogTag.new(tag_params)
    authorize @tag
    if @tag.save
      redirect_to admin_blog_tags_path, notice: "Tag created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @tag
  end

  def update
    authorize @tag
    if @tag.update(tag_params)
      redirect_to admin_blog_tags_path, notice: "Tag updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @tag
    @tag.destroy
    redirect_to admin_blog_tags_path, notice: "Tag deleted."
  end

  private

  def set_tag
    @tag = BlogTag.find(params[:id])
  end

  def tag_params
    params.require(:blog_tag).permit(:name)
  end
end
