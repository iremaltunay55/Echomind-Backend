class ExerciseSerializer
  def initialize(exercise)
    @exercise = exercise
  end

  def as_json(*)
    {
      id: exercise.id,
      lesson_id: exercise.lesson_id,
      title: exercise.title,
      prompt: exercise.prompt,
      exercise_type: exercise.exercise_type,
      difficulty: exercise.difficulty,
      content: exercise.content,
      answer_key: exercise.answer_key,
      order_index: exercise.order_index,
      estimated_time_seconds: exercise.estimated_time_seconds,
      explanation: exercise.explanation,
      created_at: exercise.created_at,
      updated_at: exercise.updated_at
    }
  end

  private

  attr_reader :exercise
end
