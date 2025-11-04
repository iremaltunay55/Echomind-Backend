class CreateExerciseSubmissions < ActiveRecord::Migration[8.1]
  def change
    create_table :exercise_submissions do |t|
      t.references :exercise, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.jsonb :response_content, null: false, default: {}
      t.integer :score, null: false, default: 0
      t.text :feedback
      t.integer :attempt_number, null: false, default: 1
      t.datetime :submitted_at, null: false, default: -> { "CURRENT_TIMESTAMP" }

      t.timestamps
    end

    add_index :exercise_submissions, [:user_id, :exercise_id]
    add_index :exercise_submissions, :submitted_at
  end
end
