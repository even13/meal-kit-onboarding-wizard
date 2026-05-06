# Meal Kit Onboarding Wizard

A multi-step onboarding wizard built with Ruby on Rails for a fictional meal kit subscription service.

## Setup

**Requirements:** Ruby 4.0.1, Bundler

```bash
bundle install
rails db:migrate
rails db:seed
bin/dev
```

`bin/dev` starts both the Rails server and the Tailwind CSS watcher. Visit `http://localhost:3000`.

**Tests:**

```bash
bundle exec rspec
```

## Design decisions

### Staging area pattern

All wizard fields are stored on the `Onboarding` record as the user progresses. Domain records (`Customer`, `Address`, `Subscription`) are only created atomically via `Onboarding#promote!` when the user confirms on the summary screen. This avoids half-baked domain records if a user abandons the flow partway through, and keeps domain tables clean.

### Form objects per step

Each step has its own form object (`Onboarding::PersonalDetailsForm`, etc.) using `ActiveModel::Model`. This keeps step-specific validation out of the `Onboarding` model, which would otherwise require conditional guards (`if current_step >= 2`). Each form object owns its validation rules and its `save` method, which writes only the relevant fields.

### Token-based URLs

Onboardings use a random hex token in the URL rather than a sequential integer ID, to avoid enumeration. `Onboarding#to_param` returns the token so all path helpers use it automatically.

### Dietary options as a lookup table

Dietary preferences are stored as a many-to-many join (`onboarding_dietary_options`) referencing a seeded `dietary_options` table, rather than a serialised array. This keeps the data queryable and makes it straightforward to add or remove options without a migration.

### Querying incomplete onboardings

The `Onboarding` model exposes `complete` and `incomplete` scopes via `completed_at`. Drop-off by step is queryable with:

```ruby
Onboarding.where(current_step: 2, completed_at: nil)
```

## Known limitations

**Email validation** uses `URI::MailTo::EMAIL_REGEXP` from the Ruby standard library, which is intentionally permissive (no TLD required). A dedicated gem such as `validates_email_format_of` would be more appropriate in production.

**Session recovery:** if a user closes their browser mid-flow, they cannot resume their onboarding — they would need to start again. A production implementation would store the token in the session and redirect returning visitors to their incomplete onboarding, or send a magic-link email.

**Duplicate email on confirmation:** if a user confirms with an email already belonging to an existing customer, `promote!` fails and surfaces a raw ActiveRecord error message. A production system would look up or merge the existing customer record rather than rejecting the submission.

**Single address per customer:** `Customer has_one :address`. A production data model would use `has_many :addresses` with a default flag (e.g. a partial unique index on `customer_id` where `primary = true`).

## What I would improve with more time

- **Session recovery** — redirect returning visitors to their incomplete onboarding
- **Admin dashboard** — view and filter incomplete onboardings by step for funnel analysis
- **Richer address handling** — postcode format validation, address lookup via API, multiple addresses per customer
- **Authentication** — onboardings are currently accessible to anyone with the token URL; a production system would require authentication to view or modify an onboarding
- **Accessibility audit** — the radio button and checkbox patterns use `sr-only` inputs with label styling, which should be verified against WCAG 2.1 AA
