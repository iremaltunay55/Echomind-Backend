class CourseSerializer
  def initialize(course, include_lessons: false)
    @course = course
    @include_lessons = include_lessons
  end

  def as_json(*)
    {
      id: course.id,
      title: course.title,
      slug: course.slug,
      level: course.level,
      description: course.description,
      target_skill: course.target_skill,
      estimated_duration_minutes: course.estimated_duration_minutes,
      icon_url: course.icon_url,
      lessons_count: course.lessons.size,
      lessons: lessons_payload,
      created_at: course.created_at,
      updated_at: course.updated_at
    }
  end

  private

  attr_reader :course, :include_lessons

  def lessons_payload
    return [] unless include_lessons

    course.lessons.map { LessonSerializer.new(_1, include_exercises: false).as_json }
  end
end
