class SiteSetting < ApplicationRecord
  DEFAULTS = {
    "clinic_name"    => "Vision Clinic",
    "tagline"        => "Clear Vision, Compassionate Care",
    "address"        => "",
    "phone"          => "",
    "email"          => "",
    "facebook_url"   => "",
    "instagram_url"  => "",
    "working_hours"  => "Mon–Sat: 9am – 6pm"
  }.freeze

  validates :key, presence: true, uniqueness: { case_sensitive: false }

  def self.get(key)
    find_by(key: key)&.value || DEFAULTS[key.to_s]
  end

  def self.set(key, value)
    record = find_or_initialize_by(key: key)
    record.update!(value: value)
  end

  def self.all_as_hash
    DEFAULTS.merge(where(key: DEFAULTS.keys).pluck(:key, :value).to_h)
  end
end
