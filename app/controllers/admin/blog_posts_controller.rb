class Admin::BlogPostsController < Admin::BaseController
  before_action :set_post, only: [:show, :edit, :update, :destroy, :publish, :unpublish]

  def index
    @pagy, @posts = pagy(policy_scope(BlogPost).recent.includes(:author, :blog_category))
  end

  def show
    authorize @post
  end

  def new
    @post = BlogPost.new
    authorize @post
    load_form_data
  end

  def create
    @post = BlogPost.new(post_params)
    @post.author = current_user
    authorize @post
    if @post.save
      redirect_to admin_blog_post_path(@post), notice: "Post created."
    else
      load_form_data
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @post
    load_form_data
  end

  def update
    authorize @post
    @post.cover_image.purge if params[:blog_post][:remove_cover_image] == "1"
    if @post.update(post_params)
      redirect_to admin_blog_post_path(@post), notice: "Post updated."
    else
      load_form_data
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @post
    @post.destroy
    redirect_to admin_blog_posts_path, notice: "Post deleted."
  end

  def publish
    authorize @post
    @post.publish!
    redirect_to admin_blog_post_path(@post), notice: "Post published."
  end

  def unpublish
    authorize @post
    @post.unpublish!
    redirect_to admin_blog_post_path(@post), notice: "Post moved to draft."
  end

  private

  def set_post
    @post = BlogPost.friendly.find(params[:id])
  end

  def load_form_data
    @categories = BlogCategory.ordered
    @tags       = BlogTag.ordered
  end

  def post_params
    params.require(:blog_post).permit(
      :title, :excerpt, :blog_category_id, :body, :status, :cover_image, :cover_image_url,
      blog_tag_ids: []
    )
  end
end
