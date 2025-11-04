module Api
  module V1
    class ExerciseSubmissionsController < Api::V1::BaseController
      def index
        submissions = current_user.exercise_submissions.order(submitted_at: :desc)
        submissions = submissions.where(exercise_id: params[:exercise_id]) if params[:exercise_id].present?

        render_success(submissions: submissions.map { ExerciseSubmissionSerializer.new(_1).as_json })
      end

      def show
        submission = current_user.exercise_submissions.find(params[:id])
        render_success(submission: ExerciseSubmissionSerializer.new(submission).as_json)
      end

      def create
        exercise = Exercise.find(submission_params[:exercise_id])

        submission = current_user.exercise_submissions.new(submission_params)
        submission.exercise = exercise
        submission.score = evaluate_score(exercise, submission.response_content) if submission.score.blank?

        if submission.save
          render_success(submission: ExerciseSubmissionSerializer.new(submission).as_json, status: :created)
        else
          render json: { errors: submission.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def submission_params
        params.require(:exercise_submission).permit(
          :exercise_id,
          :score,
          :feedback,
          :attempt_number,
          response_content: {}
        )
      end

      def evaluate_score(exercise, response_content)
        return 0 if exercise.answer_key.blank? || response_content.blank?

        case exercise.exercise_type
        when "multiple_choice"
          correct_option = exercise.answer_key["correct_option"]
          selected = response_content["selected_option"]
          correct_option.present? && selected == correct_option ? 100 : 0
        when "fill_in_blank"
          acceptable_answers = Array(exercise.answer_key["acceptable_answers"]).map { |answer| normalize_text(answer) }
          acceptable_answers.include?(normalize_text(response_content["answer"])) ? 100 : 0
        else
          0
        end
      end

      def normalize_text(value)
        value.to_s.strip.downcase
      end
    end
  end
end
