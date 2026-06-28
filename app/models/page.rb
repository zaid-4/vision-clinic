class Page < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged

  has_rich_text :body

  validates :title, presence: true, uniqueness: { case_sensitive: false }

  scope :published, -> { where(published: true).order(:title) }
  scope :ordered,   -> { order(:title) }
end
