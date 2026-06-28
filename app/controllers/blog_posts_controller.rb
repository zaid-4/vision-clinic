class BlogPostsController < ApplicationController
  def index
    @posts = BlogPost.published.includes(:author, :blog_category, :blog_tags)

    if params[:slug].present?
      @category = BlogCategory.friendly.find(params[:slug])
      @posts = @posts.in_category(@category)
    end

    @categories = BlogCategory.ordered
    @popular_tags = BlogTag.joins(:blog_posts)
                           .merge(BlogPost.published)
                           .group("blog_tags.id")
                           .order("count_all desc")
                           .limit(15)
                           .select("blog_tags.*, COUNT(*) as count_all")
  end

  def show
    @post = BlogPost.friendly.find(params[:slug])
    unless @post.published?
      authenticate_user!
      authorize @post
    end
    @related = BlogPost.published
                       .in_category(@post.blog_category)
                       .where.not(id: @post.id)
                       .limit(3) if @post.blog_category
  end
end
