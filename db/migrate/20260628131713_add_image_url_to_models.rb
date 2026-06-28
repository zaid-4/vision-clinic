class AddImageUrlToModels < ActiveRecord::Migration[8.0]
  def change
    add_column :services,   :image_url,      :string
    add_column :medicines,  :image_url,       :string
    add_column :blog_posts, :cover_image_url, :string
    add_column :pages,      :cover_image_url, :string
  end
end
