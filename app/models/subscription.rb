class Subscription < ApplicationRecord
  belongs_to :user
  belongs_to :package

  enum :status, {
    pending: "pending",
    active: "active",
    cancelled: "cancelled",
    expired: "expired"
  }, suffix: true

  validates :status, presence: true, inclusion: { in: statuses.keys }
  validates :expires_at, comparison: { greater_than: :started_at }, allow_nil: true

  scope :active, lambda {
    where(status: :active)
      .where("expires_at IS NULL OR expires_at >= ?", Time.current)
  }

  before_validation :set_default_dates, on: :create

  def activate!(start_time: Time.current)
    update!(
      status: :active,
      started_at: start_time,
      expires_at: start_time + package.duration_in_days.days
    )
  end

  def mark_cancelled!
    update!(status: :cancelled, auto_renew: false)
  end

  private

  def set_default_dates
    self.started_at ||= Time.current
    self.expires_at ||= started_at + package.duration_in_days.days if package.present?
  end
end
