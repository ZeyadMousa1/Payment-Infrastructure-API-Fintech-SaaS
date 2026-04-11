# frozen_string_literal: true

class Organization < ApplicationRecord
  has_many :users , dependent: :destroy
  has_many :api_keys, dependent: :destroy
  # has_one :wallet, dependent: :destroy
  # has_one :subscription, dependent: :destroy
  # has_many :invoices, dependent: :destroy

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true,
            format: { with: /\A[a-z0-9-]+\z/, message: "only lowercase letters, numbers, and hyphens" }
  validates :status, presence: true, inclusion: {in: %w[active suspended cancelled]}

  before_validation :generate_slug, on: :create

  scope :active,    -> { where(status: "active") }
  scope :suspended, -> { where(status: "suspended") }


  def active?
    status == "active"
  end

  def suspended?
    status == "suspended"
  end

  def suspend!
    update!(status: "suspended")
  end

  def activate!
    update!(status: "active")
  end

  private
  def generate_slug
    self.slug ||= name.to_s.downcase.gsub(/[^a-z0-9]+/, "-").gsub(/^-|-$/, "")
  end
end
