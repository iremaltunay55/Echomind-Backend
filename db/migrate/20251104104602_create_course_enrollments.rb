class CreateCourseEnrollments < ActiveRecord::Migration[8.1]
  def change
    create_table :course_enrollments do |t|
      t.references :user, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true
      t.string :status, null: false, default: "active"
      t.decimal :progress_percentage, precision: 5, scale: 2, null: false, default: 0
      t.datetime :expires_at

      t.timestamps
    end

    add_index :course_enrollments, [:user_id, :course_id], unique: true
    add_index :course_enrollments, :status
  end
end
