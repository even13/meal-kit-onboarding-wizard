class OnboardingStepsController < ApplicationController
  STEP_FORM_CLASSES = {
    1 => Onboarding::PersonalDetailsForm,
    2 => Onboarding::AddressForm,
    3 => Onboarding::PreferencesForm
  }.freeze
  LAST_STEP = STEP_FORM_CLASSES.keys.max

  before_action :load_onboarding
  before_action :enforce_step_order, only: [:show, :update]
  before_action :load_dietary_options, only: [:show, :update]

  def show
    @step = current_step
    @form = current_form_class.new(prefill_attributes)
  end

  def update
    @step = current_step
    @form = current_form_class.new(step_params)
    if @form.save(@onboarding)
      advance_and_redirect
    else
      render :show, status: :unprocessable_content
    end
  end

  private

  def load_onboarding
    @onboarding = Onboarding.find_by!(token: params[:onboarding_id])
  end

  def current_step
    params[:id].to_i
  end

  def current_form_class
    STEP_FORM_CLASSES[current_step]
  end

  def enforce_step_order
    valid   = STEP_FORM_CLASSES.key?(current_step)
    on_time = current_step <= @onboarding.current_step
    redirect_to onboarding_step_path(@onboarding, [@onboarding.current_step, LAST_STEP].min) unless valid && on_time
  end

  def load_dietary_options
    @dietary_options = DietaryOption.ordered if current_step == 3
  end

  def advance_and_redirect
    next_step = current_step + 1
    @onboarding.update!(current_step: next_step) if next_step > @onboarding.current_step
    if next_step > LAST_STEP
      redirect_to summary_onboarding_path(@onboarding)
    else
      redirect_to onboarding_step_path(@onboarding, next_step)
    end
  end

  def prefill_attributes
    case current_step
    when 1
      @onboarding.slice(:first_name, :last_name, :email, :phone)
    when 2
      @onboarding.slice(:address_line_1, :address_line_2, :city, :postcode, :country)
    when 3
      @onboarding.slice(:servings_per_meal, :meals_per_week)
                 .merge(dietary_option_ids: @onboarding.dietary_option_ids)
    end
  end

  def step_params
    case current_step
    when 1
      params.require(:onboarding).permit(:first_name, :last_name, :email, :phone)
    when 2
      params.require(:onboarding).permit(:address_line_1, :address_line_2, :city, :postcode, :country)
    when 3
      params.require(:onboarding).permit(:servings_per_meal, :meals_per_week, dietary_option_ids: [])
    end
  end
end
