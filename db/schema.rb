# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_05_203954) do
  create_table "addresses", force: :cascade do |t|
    t.string "address_line_1", null: false
    t.string "address_line_2"
    t.string "city", null: false
    t.string "country", default: "GB", null: false
    t.datetime "created_at", null: false
    t.integer "customer_id", null: false
    t.string "postcode", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_addresses_on_customer_id", unique: true
  end

  create_table "customers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "phone", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_customers_on_email", unique: true
  end

  create_table "dietary_options", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.integer "position", null: false
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["position"], name: "index_dietary_options_on_position"
    t.index ["slug"], name: "index_dietary_options_on_slug", unique: true
  end

  create_table "subscription_dietary_options", id: false, force: :cascade do |t|
    t.integer "dietary_option_id", null: false
    t.integer "subscription_id", null: false
    t.index ["dietary_option_id"], name: "index_subscription_dietary_options_on_dietary_option_id"
    t.index ["subscription_id", "dietary_option_id"], name: "index_subscription_dietary_options_uniqueness", unique: true
    t.index ["subscription_id"], name: "index_subscription_dietary_options_on_subscription_id"
  end

  create_table "subscriptions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "customer_id", null: false
    t.integer "meals_per_week", null: false
    t.integer "servings_per_meal", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_subscriptions_on_customer_id", unique: true
  end

  add_foreign_key "addresses", "customers"
  add_foreign_key "subscription_dietary_options", "dietary_options"
  add_foreign_key "subscription_dietary_options", "subscriptions"
  add_foreign_key "subscriptions", "customers"
end
