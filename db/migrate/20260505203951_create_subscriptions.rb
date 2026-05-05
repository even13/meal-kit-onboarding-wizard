class CreateSubscriptions < ActiveRecord::Migration[8.1]
  def change
    create_table :subscriptions do |t|
      t.references :customer, null: false, foreign_key: true, index: false
      t.integer :servings_per_meal, null: false
      t.integer :meals_per_week,    null: false

      t.timestamps
    end

    add_index :subscriptions, :customer_id, unique: true
  end
end
