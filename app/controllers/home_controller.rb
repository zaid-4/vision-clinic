class HomeController < ApplicationController
  skip_before_action :authenticate_user!, raise: false

  def index
    @settings = SiteSetting.all_as_hash
    @recent_posts = BlogPost.published.order(published_at: :desc).limit(3)
    @pages = Page.published
  end
end
