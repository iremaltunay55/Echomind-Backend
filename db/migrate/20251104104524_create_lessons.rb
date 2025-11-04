class CreateLessons < ActiveRecord::Migration[8.1]
  def change
    create_table :lessons do |t|
      t.references :course, null: false, foreign_key: true
      t.string :title, null: false
      t.string :slug, null: false
      t.text :description
      t.text :content
      t.text :objective
      t.integer :order_index, null: false, default: 0
      t.integer :estimated_duration_minutes, null: false, default: 0
      t.string :media_url

      t.timestamps
    end

    add_index :lessons, [:course_id, :slug], unique: true
    add_index :lessons, :order_index
  end
end
