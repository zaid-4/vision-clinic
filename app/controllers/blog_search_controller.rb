class BlogSearchController < ApplicationController
  def index
    @query = params[:q].to_s.strip
    @posts = if @query.present?
               BlogPost.published
                       .search_full_text(@query)
                       .includes(:author, :blog_category, :blog_tags)
             else
               BlogPost.none
             end
  end
end
