class SubscriptionActivationService
  attr_reader :subscription

  def initialize(subscription:)
    @subscription = subscription
  end

  def call
    ActiveRecord::Base.transaction do
      subscription.activate!
      enroll_user_in_courses
    end

    subscription
  end

  private

  def enroll_user_in_courses
    courses.each do |course|
      CourseEnrollment.find_or_initialize_by(user: subscription.user, course:).tap do |enrollment|
        enrollment.status = :active
        enrollment.expires_at = subscription.expires_at
        enrollment.save!
      end
    end
  end

  def courses
    level = subscription.package.level

    case level
    when nil, "", "mixed"
      Course.all
    else
      Course.where(level: [level, "mixed"])
    end
  end
end
