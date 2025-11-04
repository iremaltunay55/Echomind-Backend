class Exercise < ApplicationRecord
  TYPES = %w[multiple_choice fill_in_blank matching listening speaking writing review].freeze
  DIFFICULTIES = %w[beginner elementary intermediate upper_intermediate advanced].freeze

  belongs_to :lesson
  has_many :exercise_submissions, dependent: :destroy

  validates :title, :prompt, :exercise_type, :difficulty, presence: true
  validates :exercise_type, inclusion: { in: TYPES }
  validates :difficulty, inclusion: { in: DIFFICULTIES }
  validates :order_index, numericality: { greater_than_or_equal_to: 0 }

  scope :ordered, -> { order(:order_index) }

  def multiple_choice?
    exercise_type == "multiple_choice"
  end

  def answer_for(option)
    answer_key&.dig(option)
  end
end
