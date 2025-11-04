class LessonSerializer
  def initialize(lesson, include_exercises: false)
    @lesson = lesson
    @include_exercises = include_exercises
  end

  def as_json(*)
    {
      id: lesson.id,
      course_id: lesson.course_id,
      title: lesson.title,
      slug: lesson.slug,
      description: lesson.description,
      content: lesson.content,
      objective: lesson.objective,
      order_index: lesson.order_index,
      estimated_duration_minutes: lesson.estimated_duration_minutes,
      media_url: lesson.media_url,
      exercises_count: lesson.exercises.size,
      exercises: exercises_payload,
      created_at: lesson.created_at,
      updated_at: lesson.updated_at
    }
  end

  private

  attr_reader :lesson, :include_exercises

  def exercises_payload
    return [] unless include_exercises

    lesson.exercises.map { ExerciseSerializer.new(_1).as_json }
  end
end
