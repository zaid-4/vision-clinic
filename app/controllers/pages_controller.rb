class PagesController < ApplicationController
  def show
    @page = Page.friendly.find(params[:slug])
    authorize @page
    unless @page.published?
      authenticate_user!
    end
  end
end
