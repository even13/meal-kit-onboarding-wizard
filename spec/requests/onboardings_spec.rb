RSpec.describe "Onboardings", type: :request do
  describe "POST /onboardings" do
    it "creates an onboarding and redirects to step 1" do
      expect { post onboardings_path }.to change(Onboarding, :count).by(1)
      expect(response).to redirect_to(onboarding_step_path(Onboarding.last, 1))
    end
  end

  describe "GET /onboardings/:id/summary" do
    let(:onboarding) { create(:onboarding, :complete_data) }

    it "renders the summary page" do
      get summary_onboarding_path(onboarding)
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /onboardings/:id/confirm" do
    let(:onboarding) { create(:onboarding, :complete_data) }

    it "redirects to the summary page on success" do
      post confirm_onboarding_path(onboarding)
      expect(response).to redirect_to(summary_onboarding_path(onboarding))
    end

    it "creates a customer, address, and subscription" do
      expect { post confirm_onboarding_path(onboarding) }
        .to change(Customer, :count).by(1)
        .and change(Address, :count).by(1)
        .and change(Subscription, :count).by(1)
    end

    it "marks the onboarding as completed" do
      post confirm_onboarding_path(onboarding)
      expect(onboarding.reload.completed_at).to be_present
    end

    it "is idempotent on double-submit" do
      post confirm_onboarding_path(onboarding)
      expect { post confirm_onboarding_path(onboarding) }.not_to change(Customer, :count)
    end

    context "when the email is already taken by another customer" do
      before { create(:customer, email: onboarding.email) }

      it "re-renders the summary with 422" do
        post confirm_onboarding_path(onboarding)
        expect(response).to have_http_status(422)
      end

      it "does not create a customer" do
        expect { post confirm_onboarding_path(onboarding) }.not_to change(Customer, :count)
      end
    end
  end
end
