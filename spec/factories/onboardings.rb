FactoryBot.define do
  factory :onboarding do
    current_step { 1 }

    trait :complete_data do
      first_name        { "Jane" }
      last_name         { "Doe" }
      sequence(:email)  { |n| "jane#{n}@example.com" }
      phone             { "07700900000" }
      address_line_1    { "1 Food Street" }
      city              { "London" }
      postcode          { "EC1A 1BB" }
      country           { "GB" }
      servings_per_meal { 2 }
      meals_per_week    { 3 }
      current_step      { 4 }  # past all wizard steps, at summary
    end
  end
end
