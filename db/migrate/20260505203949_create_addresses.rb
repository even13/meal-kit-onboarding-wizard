class CreateAddresses < ActiveRecord::Migration[8.1]
  def change
    create_table :addresses do |t|
      t.references :customer, null: false, foreign_key: true, index: false
      t.string :address_line_1, null: false
      t.string :address_line_2
      t.string :city,           null: false
      t.string :postcode,       null: false
      t.string :country,        null: false, default: "GB"

      t.timestamps
    end

    add_index :addresses, :customer_id, unique: true
  end
end
