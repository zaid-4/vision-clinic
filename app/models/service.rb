class Service < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged

  has_rich_text :body
  has_one_attached :image

  validates :title, presence: true, uniqueness: { case_sensitive: false }
  validates :description, presence: true

  scope :published, -> { where(published: true).order(:position, :title) }
  scope :ordered,   -> { order(:position, :title) }
end
