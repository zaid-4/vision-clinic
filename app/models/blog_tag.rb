class BlogTag < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  has_many :blog_post_tags, dependent: :destroy
  has_many :blog_posts, through: :blog_post_tags

  validates :name, presence: true, uniqueness: { case_sensitive: false }

  scope :ordered, -> { order(:name) }
end
