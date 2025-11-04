class User < ApplicationRecord
  has_secure_password

  enum :role, {
    student: "student",
    instructor: "instructor",
    admin: "admin"
  }, suffix: true

  has_many :subscriptions, dependent: :destroy
  has_many :packages, through: :subscriptions
  has_many :course_enrollments, dependent: :destroy
  has_many :courses, through: :course_enrollments
  has_many :lesson_progresses, dependent: :destroy
  has_many :exercise_submissions, dependent: :destroy

  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :password, length: { minimum: 8 }, allow_nil: true
  validates :role, inclusion: { in: roles.keys }

  before_validation :normalize_email

  def full_name
    [first_name, last_name].compact_blank.join(" ")
  end

  def active_subscription
    subscriptions.active.order(expires_at: :desc).first
  end

  private

  def normalize_email
    self.email = email.to_s.strip.downcase
  end
end
