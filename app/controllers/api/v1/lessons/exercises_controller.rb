module Api
  module V1
    module Lessons
      class ExercisesController < Api::V1::BaseController
        before_action :set_lesson

        def index
          exercises = @lesson.exercises.ordered
          render_success(exercises: exercises.map { ExerciseSerializer.new(_1).as_json })
        end

        def show
          exercise = @lesson.exercises.find(params[:id])
          render_success(exercise: ExerciseSerializer.new(exercise).as_json)
        end

        private

        def set_lesson
          @lesson = Lesson.find_by(slug: params[:lesson_id]) || Lesson.find(params[:lesson_id])
        end
      end
    end
  end
end
