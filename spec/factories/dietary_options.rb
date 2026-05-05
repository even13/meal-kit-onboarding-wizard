FactoryBot.define do
  factory :dietary_option do
    sequence(:name)     { |n| "Option #{n}" }
    sequence(:slug)     { |n| "option_#{n}" }
    sequence(:position) { |n| n }
  end
end
