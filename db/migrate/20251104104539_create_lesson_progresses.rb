class CreateLessonProgresses < ActiveRecord::Migration[8.1]
  def change
    create_table :lesson_progresses do |t|
      t.references :user, null: false, foreign_key: true
      t.references :lesson, null: false, foreign_key: true
      t.string :status, null: false, default: "not_started"
      t.integer :score, null: false, default: 0
      t.datetime :completed_at
      t.datetime :last_accessed_at
      t.text :notes

      t.timestamps
    end

    add_index :lesson_progresses, [:user_id, :lesson_id], unique: true
    add_index :lesson_progresses, :status
  end
end
