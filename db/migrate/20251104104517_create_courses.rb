class CreateCourses < ActiveRecord::Migration[8.1]
  def change
    create_table :courses do |t|
      t.string :title, null: false
      t.string :slug, null: false
      t.string :level, null: false, default: "mixed"
      t.text :description
      t.string :target_skill
      t.integer :estimated_duration_minutes, null: false, default: 0
      t.string :icon_url

      t.timestamps
    end

    add_index :courses, :slug, unique: true
    add_index :courses, :level
  end
end
