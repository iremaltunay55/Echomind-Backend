class Course < ApplicationRecord
  LEVELS = %w[beginner elementary intermediate upper_intermediate advanced mixed].freeze

  has_many :lessons, -> { order(:order_index) }, dependent: :destroy
  has_many :course_enrollments, dependent: :destroy
  has_many :users, through: :course_enrollments

  validates :title, :slug, :level, presence: true
  validates :slug, uniqueness: true
  validates :level, inclusion: { in: LEVELS }
  validates :estimated_duration_minutes, numericality: { greater_than_or_equal_to: 0 }

  before_validation :ensure_slug

  scope :by_level, lambda { |level|
    level.present? ? where(level:) : all
  }

  private

  def ensure_slug
    self.slug = title.to_s.parameterize if slug.blank? && title.present?
  end
end
