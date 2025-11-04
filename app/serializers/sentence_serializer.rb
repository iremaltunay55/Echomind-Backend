class SentenceSerializer
  def initialize(sentence)
    @sentence = sentence
  end

  def as_json(*)
    {
      id: sentence.id,
      lesson_id: sentence.lesson_id,
      text: sentence.text,
      translation: sentence.translation,
      audio_url: sentence.audio_url,
      order_index: sentence.order_index,
      created_at: sentence.created_at,
      updated_at: sentence.updated_at
    }
  end

  private

  attr_reader :sentence
end


