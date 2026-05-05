FactoryBot.define do
  factory :subscription do
    association :customer
    servings_per_meal { 2 }
    meals_per_week    { 3 }
  end
end
