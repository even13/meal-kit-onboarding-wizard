FactoryBot.define do
  factory :customer do
    first_name { "Jane" }
    last_name  { "Doe" }
    sequence(:email) { |n| "jane#{n}@example.com" }
    phone { "07700900000" }
  end
end
