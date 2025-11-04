class CreateExercises < ActiveRecord::Migration[8.1]
  def change
    create_table :exercises do |t|
      t.references :lesson, null: false, foreign_key: true
      t.string :title, null: false
      t.text :prompt, null: false
      t.string :exercise_type, null: false, default: "multiple_choice"
      t.string :difficulty, null: false, default: "intermediate"
      t.jsonb :content, null: false, default: {}
      t.jsonb :answer_key, null: false, default: {}
      t.integer :order_index, null: false, default: 0
      t.integer :estimated_time_seconds, null: false, default: 0
      t.text :explanation

      t.timestamps
    end

    add_index :exercises, [:lesson_id, :order_index]
    add_index :exercises, :exercise_type
    add_index :exercises, :difficulty
  end
end
