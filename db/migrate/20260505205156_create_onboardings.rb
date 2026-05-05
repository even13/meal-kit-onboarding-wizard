class CreateOnboardings < ActiveRecord::Migration[8.1]
  def change
    create_table :onboardings do |t|
      t.string   :token,        null: false
      t.integer  :current_step, null: false, default: 1
      t.datetime :completed_at
      t.references :customer, foreign_key: true, index: false  # nullable — set on promote!

      # Step 1 — Personal Details
      t.string :first_name
      t.string :last_name
      t.string :email
      t.string :phone

      # Step 2 — Delivery Address
      t.string :address_line_1
      t.string :address_line_2
      t.string :city
      t.string :postcode
      t.string :country, default: "GB"

      # Step 3 — Meal Preferences
      t.integer :servings_per_meal
      t.integer :meals_per_week

      t.timestamps
    end

    add_index :onboardings, :token,        unique: true
    add_index :onboardings, :completed_at
    add_index :onboardings, :customer_id
  end
end
