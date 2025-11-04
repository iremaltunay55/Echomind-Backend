module Api
  module V1
    module Courses
      class LessonsController < Api::V1::BaseController
        before_action :set_course

        def index
          lessons = @course.lessons.ordered.includes(:exercises)
          render_success(lessons: lessons.map { LessonSerializer.new(_1).as_json })
        end

        def show
          lesson = @course.lessons.find_by(slug: params[:id]) || @course.lessons.find(params[:id])
          render_success(lesson: LessonSerializer.new(lesson, include_exercises: true).as_json)
        end

        private

        def set_course
          @course = Course.find_by(slug: params[:course_id]) || Course.find(params[:course_id])
        end
      end
    end
  end
end
