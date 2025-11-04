class ExerciseSubmissionSerializer
  def initialize(submission)
    @submission = submission
  end

  def as_json(*)
    {
      id: submission.id,
      exercise_id: submission.exercise_id,
      user_id: submission.user_id,
      response_content: submission.response_content,
      score: submission.score,
      feedback: submission.feedback,
      attempt_number: submission.attempt_number,
      submitted_at: submission.submitted_at,
      created_at: submission.created_at,
      updated_at: submission.updated_at
    }
  end

  private

  attr_reader :submission
end
