class ExerciseSubmission < ApplicationRecord
  belongs_to :exercise
  belongs_to :user

  validates :attempt_number, numericality: { greater_than: 0 }
  validates :score, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }

  before_validation :assign_submitted_at, on: :create

  scope :recent, -> { order(submitted_at: :desc) }

  def correct?
    score == 100
  end

  private

  def assign_submitted_at
    self.submitted_at ||= Time.current
  end
end
