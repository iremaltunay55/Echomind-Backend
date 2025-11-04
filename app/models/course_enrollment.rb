class CourseEnrollment < ApplicationRecord
  belongs_to :user
  belongs_to :course

  enum :status, {
    active: "active",
    paused: "paused",
    completed: "completed",
    expired: "expired"
  }, suffix: true

  validates :status, inclusion: { in: statuses.keys }
  validates :progress_percentage, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }

  scope :active_now, -> { where(status: :active).where("expires_at IS NULL OR expires_at > ?", Time.current) }
end
