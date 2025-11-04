class Lesson < ApplicationRecord
  belongs_to :course
  has_many :exercises, -> { order(:order_index) }, dependent: :destroy
  has_many :sentences, -> { order(:order_index) }, dependent: :destroy
  has_many :lesson_progresses, dependent: :destroy

  validates :title, :slug, presence: true
  validates :slug, uniqueness: { scope: :course_id }
  validates :order_index, numericality: { greater_than_or_equal_to: 0 }
  validates :estimated_duration_minutes, numericality: { greater_than_or_equal_to: 0 }

  before_validation :ensure_slug

  scope :ordered, -> { order(:order_index) }

  private

  def ensure_slug
    self.slug = title.to_s.parameterize if slug.blank? && title.present?
  end
end
