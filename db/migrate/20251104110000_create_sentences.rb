class CreateSentences < ActiveRecord::Migration[8.1]
  def change
    create_table :sentences do |t|
      t.references :lesson, null: false, foreign_key: true
      t.string :text, null: false
      t.string :translation
      t.string :audio_url
      t.integer :order_index, null: false, default: 0

      t.timestamps
    end

    add_index :sentences, [:lesson_id, :order_index]
  end
end


