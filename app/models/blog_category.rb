class BlogCategory < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  has_many :blog_posts, dependent: :nullify

  validates :name, presence: true, uniqueness: { case_sensitive: false }

  scope :ordered, -> { order(:name) }
end
