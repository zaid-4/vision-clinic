class BlogSearchController < ApplicationController
  def index
    @query = params[:q].to_s.strip
    @posts = if @query.present?
               BlogPost.published
                       .where("title ILIKE ? OR excerpt ILIKE ?", "%#{@query}%", "%#{@query}%")
                       .includes(:author, :blog_category)
                       .order(published_at: :desc)
             else
               BlogPost.none
             end
  end
end
