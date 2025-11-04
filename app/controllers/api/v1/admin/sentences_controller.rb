module Api
  module V1
    module Admin
      class SentencesController < BaseController
        before_action :set_lesson
        before_action :set_sentence, only: %i[show update destroy]

        def index
          sentences = @lesson.sentences
          render_success(sentences: sentences.map { SentenceSerializer.new(_1).as_json })
        end

        def show
          render_success(sentence: SentenceSerializer.new(@sentence).as_json)
        end

        def create
          sentence = @lesson.sentences.new(sentence_params)
          if sentence.save
            render_success({ sentence: SentenceSerializer.new(sentence).as_json }, status: :created)
          else
            render json: { errors: sentence.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def update
          if @sentence.update(sentence_params)
            render_success(sentence: SentenceSerializer.new(@sentence).as_json)
          else
            render json: { errors: @sentence.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def destroy
          @sentence.destroy!
          head :no_content
        end

        private

        def set_lesson
          @lesson = Lesson.find_by(slug: params[:lesson_id]) || Lesson.find(params[:lesson_id])
        end

        def set_sentence
          @sentence = @lesson.sentences.find(params[:id])
        end

        def sentence_params
          params.require(:sentence).permit(:text, :translation, :audio_url, :order_index)
        end
      end
    end
  end
end


