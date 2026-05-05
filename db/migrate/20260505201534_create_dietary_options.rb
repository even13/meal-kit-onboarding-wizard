class CreateDietaryOptions < ActiveRecord::Migration[8.1]
  def change
    create_table :dietary_options do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.integer :position, null: false

      t.timestamps
    end

    add_index :dietary_options, :slug, unique: true
    add_index :dietary_options, :position
  end
end
