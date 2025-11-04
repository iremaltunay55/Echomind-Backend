class LessonProgress < ApplicationRecord
  belongs_to :user
  belongs_to :lesson

  enum :status, {
    not_started: "not_started",
    in_progress: "in_progress",
    completed: "completed",
    needs_review: "needs_review"
  }, suffix: true

  validates :status, inclusion: { in: statuses.keys }
  validates :score, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }

  scope :recent, -> { order(updated_at: :desc) }

  before_save :set_completion_timestamp

  private

  def set_completion_timestamp
    self.completed_at = Time.current if completed_status? && completed_at.blank?
  end
end
