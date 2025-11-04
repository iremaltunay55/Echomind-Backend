class LessonProgressSerializer
  def initialize(progress, include_lesson: false)
    @progress = progress
    @include_lesson = include_lesson
  end

  def as_json(*)
    {
      id: progress.id,
      lesson_id: progress.lesson_id,
      user_id: progress.user_id,
      status: progress.status,
      score: progress.score,
      completed_at: progress.completed_at,
      last_accessed_at: progress.last_accessed_at,
      notes: progress.notes,
      lesson: lesson_payload,
      created_at: progress.created_at,
      updated_at: progress.updated_at
    }
  end

  private

  attr_reader :progress, :include_lesson

  def lesson_payload
    return nil unless include_lesson

    LessonSerializer.new(progress.lesson).as_json
  end
end
