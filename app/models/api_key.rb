# frozen_string_literal: true

class ApiKey < ApplicationRecord
  belongs_to :organization

  STATUES = %W[active, revoked].freeze
  PREFIX    = "pk_live_".freeze

  validates :name, presence: true
  validates :key_hash, presence: true, uniqueness: true
  validates :status, presence: true, inclusion: { in: STATUES }

  scope :active, -> { where(status: "active") }
  scope :revoked, -> { where(status: "revoked") }
  scope :valid, -> { active.where("expires_at is null or expires_at > ?", Time.zone.now) }

  def self.generate!
    plain_key = "#{PREFIX}#{SecureRandom.hex(24)}"
    key_hash = BCrypt::Password.create(plain_key)
    [plain_key, key_hash]
  end

  def self.authenticate(plain_key)
    valid.find do |key|
      BCrypt::Password.new(key.key_hash) == plain_key
    end
  end

  def revoke!
    update!(status: "revoked")
  end

  def expired?
    expires_at.present? && expires_at < Time.current
  end

  def active?
    status == "active" && !expired?
  end

  def touch_last_used!
    update_column(:last_used_at, Time.current)
  end
end

