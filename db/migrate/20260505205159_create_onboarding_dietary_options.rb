class CreateOnboardingDietaryOptions < ActiveRecord::Migration[8.1]
  def change
    create_table :onboarding_dietary_options, id: false do |t|
      t.references :onboarding,     null: false, foreign_key: true
      t.references :dietary_option, null: false, foreign_key: true
    end

    add_index :onboarding_dietary_options,
              [ :onboarding_id, :dietary_option_id ],
              unique: true,
              name: "index_onboarding_dietary_options_uniqueness"
  end
end
