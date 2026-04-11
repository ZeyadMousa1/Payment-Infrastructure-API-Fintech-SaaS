# frozen_string_literal: true

class User < ApplicationRecord
  belongs_to :organization

  has_secure_password

  ROLES = %W[owner admin member].freeze

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :role, presence: true, inclusion: { in: ROLES }

  scope :owners, -> { where(role: "owner") }
  scope :admins, -> { where(role: "admin") }
  scope :members, -> { where(role: "member") }

  def owner?
    role == "owner"
  end

  def admin?
    role == "admin"
  end

  def member?
    role == "member"
  end

  def can_manage_members?
    owner? || admin?
  end

  def can_manage_billing?
    owner?
  end
end

