RSpec.describe Subscription, type: :model do
  describe "validations" do
    subject { build(:subscription) }

    it { is_expected.to validate_inclusion_of(:servings_per_meal).in_array([ 2, 4 ]) }
    it { is_expected.to validate_inclusion_of(:meals_per_week).in_array([ 2, 3, 4, 5 ]) }
  end

  describe "associations" do
    it { is_expected.to belong_to(:customer) }
    it { is_expected.to have_many(:dietary_options).through(:subscription_dietary_options) }
  end
end
