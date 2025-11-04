module Api
  module V1
    module Lessons
      class SentencesController < ::Api::V1::BaseController
        skip_before_action :authenticate_user!, only: %i[index show]

        def index
          lesson = find_lesson
          sentences = lesson.sentences
          render_success(sentences: sentences.map { SentenceSerializer.new(_1).as_json })
        end

        def show
          lesson = find_lesson
          sentence = lesson.sentences.find(params[:id])
          render_success(sentence: SentenceSerializer.new(sentence).as_json)
        end

        private

        def find_lesson
          Lesson.find_by(slug: params[:lesson_id]) || Lesson.find(params[:lesson_id])
        end
      end
    end
  end
end


