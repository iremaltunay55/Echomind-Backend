class CreatePackages < ActiveRecord::Migration[8.1]
  def change
    create_table :packages do |t|
      t.string :title, null: false
      t.string :slug, null: false
      t.text :description
      t.string :level
      t.integer :price_cents, null: false, default: 0
      t.string :currency, null: false, default: "USD"
      t.integer :duration_in_days, null: false, default: 30
      t.text :feature_summary
      t.boolean :active, null: false, default: true

      t.timestamps
    end
    add_index :packages, :slug, unique: true
    add_index :packages, :level
    add_index :packages, :active
  end
end
