class CreateSubscriptionDietaryOptions < ActiveRecord::Migration[8.1]
  def change
    create_table :subscription_dietary_options, id: false do |t|
      t.references :subscription,    null: false, foreign_key: true
      t.references :dietary_option,  null: false, foreign_key: true
    end

    add_index :subscription_dietary_options,
              [ :subscription_id, :dietary_option_id ],
              unique: true,
              name: "index_subscription_dietary_options_uniqueness"
  end
end
