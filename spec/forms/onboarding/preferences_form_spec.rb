RSpec.describe Onboarding::PreferencesForm, type: :model do
  subject { described_class.new(servings_per_meal: 2, meals_per_week: 3) }

  describe "validations" do
    it { is_expected.to be_valid }
    it { is_expected.to validate_inclusion_of(:servings_per_meal).in_array(Subscription::SERVINGS_OPTIONS) }
    it { is_expected.to validate_inclusion_of(:meals_per_week).in_array(Subscription::MEALS_OPTIONS) }

    it "is valid with no dietary options selected" do
      subject.dietary_option_ids = []
      expect(subject).to be_valid
    end
  end

  describe "#save" do
    let(:onboarding) { create(:onboarding) }

    it "updates servings and meals on the onboarding" do
      subject.save(onboarding)
      expect(onboarding.reload).to have_attributes(servings_per_meal: 2, meals_per_week: 3)
    end

    it "sets dietary options on the onboarding" do
      vegetarian = create(:dietary_option, slug: "vegetarian")
      subject.dietary_option_ids = [vegetarian.id.to_s]
      subject.save(onboarding)
      expect(onboarding.reload.dietary_options).to contain_exactly(vegetarian)
    end

    it "clears dietary options when an empty array is passed" do
      vegetarian = create(:dietary_option, slug: "vegetarian")
      onboarding.dietary_options << vegetarian
      subject.dietary_option_ids = []
      subject.save(onboarding)
      expect(onboarding.reload.dietary_options).to be_empty
    end
  end
end
