class CreateBlogPosts < ActiveRecord::Migration[8.0]
  def change
    create_table :blog_posts do |t|
      t.string     :title,    null: false
      t.string     :slug,     null: false
      t.bigint     :author_id, null: false
      t.references :blog_category, null: true, foreign_key: true
      t.integer    :status,   default: 0, null: false
      t.datetime   :published_at
      t.string     :excerpt

      t.timestamps
    end
    add_index :blog_posts, :slug,      unique: true
    add_index :blog_posts, :author_id
    add_index :blog_posts, :status
  end
end
