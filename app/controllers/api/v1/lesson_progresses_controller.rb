module Api
  module V1
    class LessonProgressesController < Api::V1::BaseController
      before_action :set_lesson, only: %i[show update]

      def index
        progresses = current_user.lesson_progresses.includes(:lesson).recent
        render_success(
          progress: progresses.map { LessonProgressSerializer.new(_1, include_lesson: true).as_json }
        )
      end

      def show
        progress = find_or_initialize_progress
        render_success(progress: LessonProgressSerializer.new(progress, include_lesson: true).as_json)
      end

      def update
        progress = find_or_initialize_progress
        progress.last_accessed_at = Time.current

        if progress.update(progress_params)
          render_success(progress: LessonProgressSerializer.new(progress, include_lesson: true).as_json)
        else
          render json: { errors: progress.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def set_lesson
        @lesson = Lesson.find_by(slug: params[:lesson_id]) || Lesson.find(params[:lesson_id])
      end

      def find_or_initialize_progress
        current_user.lesson_progresses.find_or_initialize_by(lesson: @lesson).tap do |progress|
          progress.last_accessed_at ||= Time.current
        end
      end

      def progress_params
        params.require(:lesson_progress).permit(:status, :score, :notes)
      end
    end
  end
end
