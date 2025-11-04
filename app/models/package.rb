class Package < ApplicationRecord
  has_many :package_features, -> { order(:order_index) }, dependent: :destroy
  has_many :subscriptions, dependent: :restrict_with_error

  validates :title, :slug, :price_cents, :currency, :duration_in_days, presence: true
  validates :slug, uniqueness: true
  validates :price_cents, numericality: { greater_than_or_equal_to: 0 }
  validates :duration_in_days, numericality: { greater_than: 0 }
  validates :currency, format: { with: /\A[A-Z]{3}\z/, message: "must be a 3-letter ISO code" }

  before_validation :ensure_slug

  scope :active, -> { where(active: true) }

  def price_amount
    price_cents.to_i / 100.0
  end

  private

  def ensure_slug
    self.slug = title.to_s.parameterize if slug.blank? && title.present?
  end
end
