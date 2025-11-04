class CreateSubscriptions < ActiveRecord::Migration[8.1]
  def change
    create_table :subscriptions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :package, null: false, foreign_key: true
      t.string :status, null: false, default: "pending"
      t.string :payment_reference
      t.string :payment_provider
      t.datetime :started_at
      t.datetime :expires_at
      t.boolean :auto_renew, null: false, default: false
      t.jsonb :metadata, null: false, default: {}

      t.timestamps
    end

    add_index :subscriptions, :status
    add_index :subscriptions, :auto_renew
    add_index :subscriptions, %i[user_id package_id status], name: "index_subscriptions_on_user_package_status"
  end
end
