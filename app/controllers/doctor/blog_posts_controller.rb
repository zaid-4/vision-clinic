class Doctor::BlogPostsController < Doctor::BaseController
  before_action :set_post, only: [:show, :edit, :update]

  def index
    @posts = policy_scope(BlogPost).recent.includes(:blog_category)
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
      redirect_to doctor_blog_post_path(@post), notice: "Post saved as draft."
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
    if @post.update(post_params)
      redirect_to doctor_blog_post_path(@post), notice: "Post updated."
    else
      load_form_data
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_post
    @post = policy_scope(BlogPost).find(params[:id])
  end

  def load_form_data
    @categories = BlogCategory.ordered
    @tags       = BlogTag.ordered
  end

  def post_params
    params.require(:blog_post).permit(
      :title, :excerpt, :blog_category_id, :body,
      blog_tag_ids: []
    )
  end
end
