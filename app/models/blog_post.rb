class BlogPost < ApplicationRecord
  include PgSearch::Model

  extend FriendlyId
  friendly_id :title, use: :slugged

  pg_search_scope :search_full_text,
    against: { title: "A", excerpt: "B" },
    associated_against: {
      blog_category: :name,
      blog_tags: :name
    },
    using: {
      tsearch: { dictionary: "english", prefix: true },
      trigram: { threshold: 0.1 }
    }

  belongs_to :author, class_name: "User"
  belongs_to :blog_category, optional: true

  has_many :blog_post_tags, dependent: :destroy
  has_many :blog_tags, through: :blog_post_tags

  has_one_attached :cover_image
  has_rich_text :body

  enum :status, { draft: 0, published: 1 }

  validates :title, presence: true
  validates :author, presence: true

  scope :published,   -> { where(status: :published).order(published_at: :desc) }
  scope :by_author,   ->(u) { where(author: u) }
  scope :in_category, ->(c) { where(blog_category: c) }
  scope :recent,      -> { order(created_at: :desc) }

  def publish!
    update!(status: :published, published_at: Time.current)
  end

  def unpublish!
    update!(status: :draft, published_at: nil)
  end

  def reading_time_minutes
    words = body.to_plain_text.split.size
    [(words / 200.0).ceil, 1].max
  end
end
