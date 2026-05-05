RSpec.describe DietaryOption, type: :model do
  describe "validations" do
    subject { build(:dietary_option) }

    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_presence_of(:slug) }
    it { is_expected.to validate_presence_of(:position) }
    it { is_expected.to validate_uniqueness_of(:slug) }
  end

  describe ".ordered" do
    it "returns records sorted by position" do
      third  = create(:dietary_option, slug: "c", position: 3)
      first  = create(:dietary_option, slug: "a", position: 1)
      second = create(:dietary_option, slug: "b", position: 2)

      expect(DietaryOption.ordered).to eq([ first, second, third ])
    end
  end
end
