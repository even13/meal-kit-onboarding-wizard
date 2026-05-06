RSpec.describe "Onboarding Steps", type: :request do
  let(:onboarding) { create(:onboarding) }

  describe "GET /onboardings/:token/steps/:id" do
    it "renders the step form" do
      get onboarding_step_path(onboarding, 1)
      expect(response).to have_http_status(:ok)
    end

    it "redirects to current_step when requesting a future step" do
      get onboarding_step_path(onboarding, 3)  # current_step is 1
      expect(response).to redirect_to(onboarding_step_path(onboarding, 1))
    end

    it "redirects to the last step when current_step is beyond the wizard" do
      onboarding.update!(current_step: 4)
      get onboarding_step_path(onboarding, 4)
      expect(response).to redirect_to(onboarding_step_path(onboarding, 3))
    end

    it "allows navigating back to a completed step" do
      onboarding.update!(current_step: 3)
      get onboarding_step_path(onboarding, 1)
      expect(response).to have_http_status(:ok)
    end
  end

  describe "PATCH /onboardings/:token/steps/1" do
    let(:valid_params) do
      { onboarding: { first_name: "Jane", last_name: "Doe", email: "jane@example.com", phone: "07700900000" } }
    end
    let(:invalid_params) do
      { onboarding: { first_name: "", last_name: "", email: "", phone: "" } }
    end

    context "with valid params" do
      it "saves the data and redirects to step 2" do
        patch onboarding_step_path(onboarding, 1), params: valid_params
        expect(response).to redirect_to(onboarding_step_path(onboarding, 2))
      end

      it "persists the data to the onboarding" do
        patch onboarding_step_path(onboarding, 1), params: valid_params
        expect(onboarding.reload.first_name).to eq("Jane")
      end

      it "advances current_step" do
        patch onboarding_step_path(onboarding, 1), params: valid_params
        expect(onboarding.reload.current_step).to eq(2)
      end

      it "does not regress current_step when resubmitting a completed step" do
        onboarding.update!(current_step: 3)
        patch onboarding_step_path(onboarding, 1), params: valid_params
        expect(onboarding.reload.current_step).to eq(3)
      end
    end

    context "with invalid params" do
      it "re-renders with 422" do
        patch onboarding_step_path(onboarding, 1), params: invalid_params
        expect(response).to have_http_status(422)
      end

      it "does not advance current_step" do
        patch onboarding_step_path(onboarding, 1), params: invalid_params
        expect(onboarding.reload.current_step).to eq(1)
      end
    end
  end

  describe "PATCH /onboardings/:token/steps/2" do
    let(:onboarding) { create(:onboarding, current_step: 2) }
    let(:valid_params) do
      { onboarding: { address_line_1: "10 Downing St", city: "London", postcode: "SW1A 2AA", country: "GB" } }
    end
    let(:invalid_params) do
      { onboarding: { address_line_1: "", city: "", postcode: "", country: "GB" } }
    end

    context "with valid params" do
      it "saves the data and redirects to step 3" do
        patch onboarding_step_path(onboarding, 2), params: valid_params
        expect(response).to redirect_to(onboarding_step_path(onboarding, 3))
      end

      it "persists the data to the onboarding" do
        patch onboarding_step_path(onboarding, 2), params: valid_params
        expect(onboarding.reload.city).to eq("London")
      end

      it "advances current_step" do
        patch onboarding_step_path(onboarding, 2), params: valid_params
        expect(onboarding.reload.current_step).to eq(3)
      end
    end

    context "with invalid params" do
      it "re-renders with 422" do
        patch onboarding_step_path(onboarding, 2), params: invalid_params
        expect(response).to have_http_status(422)
      end

      it "does not advance current_step" do
        patch onboarding_step_path(onboarding, 2), params: invalid_params
        expect(onboarding.reload.current_step).to eq(2)
      end
    end

    context "with an invalid country" do
      it "re-renders with 422" do
        patch onboarding_step_path(onboarding, 2), params: {
          onboarding: valid_params[:onboarding].merge(country: "ZZ")
        }
        expect(response).to have_http_status(422)
      end
    end
  end

  describe "PATCH /onboardings/:token/steps/3 (last step)" do
    let(:onboarding) { create(:onboarding, :complete_data) }
    let(:valid_params) { { onboarding: { servings_per_meal: 2, meals_per_week: 3 } } }

    it "redirects to the summary page after the last step" do
      patch onboarding_step_path(onboarding, 3), params: valid_params
      expect(response).to redirect_to(summary_onboarding_path(onboarding))
    end
  end
end
