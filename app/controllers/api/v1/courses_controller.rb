module Api
  module V1
    class CoursesController < Api::V1::BaseController
      def index
        courses = Course.includes(:lessons).order(:level, :title)
        courses = courses.by_level(params[:level])
        courses = courses.where("title ILIKE :q OR description ILIKE :q", q: "%#{params[:query]}%") if params[:query].present?

        render_success(courses: courses.map { CourseSerializer.new(_1).as_json })
      end

      def show
        course = find_course
        render_success(course: CourseSerializer.new(course, include_lessons: true).as_json)
      end

      private

      def find_course
        Course.includes(lessons: :exercises).find_by(slug: params[:id]) || Course.includes(lessons: :exercises).find(params[:id])
      end
    end
  end
end
