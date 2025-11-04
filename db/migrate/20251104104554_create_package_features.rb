class CreatePackageFeatures < ActiveRecord::Migration[8.1]
  def change
    create_table :package_features do |t|
      t.references :package, null: false, foreign_key: true
      t.string :title, null: false
      t.text :description
      t.integer :order_index, null: false, default: 0

      t.timestamps
    end

    add_index :package_features, [:package_id, :order_index]
  end
end
