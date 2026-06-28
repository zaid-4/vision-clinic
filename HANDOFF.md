# Handoff

## Last Session Summary

Phases 1–12 complete. Email delivery is fully wired: appointment confirmations
and cancellations fire `deliver_later` from both the reception and patient
controllers. Three mailer actions exist (confirmation, cancellation, reminder)
with HTML and plain-text views. Production uses ENV-var SMTP; development uses
letter_opener. `.env.example` is committed to the repo.

## Files Changed In Phase 12

- `app/mailers/application_mailer.rb` — default from: uses `DEFAULT_FROM_EMAIL` ENV
- `app/mailers/appointment_mailer.rb` — new; confirmation, cancellation, reminder
- `app/views/appointment_mailer/confirmation.{html,text}.erb`
- `app/views/appointment_mailer/cancellation.{html,text}.erb`
- `app/views/appointment_mailer/reminder.{html,text}.erb`
- `app/controllers/reception/appointments_controller.rb` — deliver_later on create + cancel
- `app/controllers/patient/appointments_controller.rb` — deliver_later on create + cancel
- `.env.example` — created with all required ENV keys (no values)
- `.gitignore` — added `!/.env.example` to allow committing the template

## Commands Run In Phase 12

None (no migrations, no bundle install — letter_opener was already in Gemfile).

## Current Working State

- Booking an appointment (reception or patient) sends a confirmation email
- Cancelling an appointment sends a cancellation email
- `reminder` action exists for future cron/job wiring
- In development: emails open in browser via letter_opener
- In production: emails sent via SMTP using ENV vars in production.rb

## Next Agent Should Do

**Phase 13 — Audit Logging & Security Hardening:**

1. **PaperTrail** — already in Gemfile; migration may already exist. Check:
   - `rails db:migrate:status | grep paper_trail` — if not run, run it
   - Add `has_paper_trail` to: `User`, `Appointment`, `PatientRecord`,
     `Prescription`, `Invoice`, `Payment`
   - PaperTrail needs `Current.user` wired as `whodunnit` — add
     `PaperTrail.request.whodunnit = current_user&.id&.to_s` in
     `ApplicationController` before_action

2. **Admin audit log** (`/admin/audit_log`):
   - `Admin::AuditLogController` with `index` (paginated versions, newest first)
   - Filter by item_type (User, Appointment, etc.) and whodunnit
   - View: table with columns: when, who, model, record ID, event (create/update/destroy)
   - Route: `get "audit_log", to: "audit_log#index"` inside admin namespace

3. **Rack::Attack** rate limiting:
   - Add `gem "rack-attack"` to Gemfile and `bundle install`
   - `config/initializers/rack_attack.rb`:
     - Throttle login attempts: 5 per 20s per IP on `POST /users/sign_in`
     - Throttle all requests: 300 per 5min per IP

4. **Security headers** — check `config/initializers/content_security_policy.rb`:
   - Ensure it's not completely commented out
   - Allow `self`, `blob:`, Action Cable ws:// for CSP script/connect sources
   - Keep it non-blocking (report-only is fine for MVP)

5. **Devise lockable** — check `config/initializers/devise.rb`:
   - `config.lock_strategy = :failed_attempts`
   - `config.maximum_attempts = 10`
   - `config.unlock_strategy = :time`
   - `config.unlock_in = 1.hour`
   - If `lockable` not in the Devise modules list on `User`, add it and generate
     a migration to add `locked_at` and `failed_attempts` columns

6. Mark Phase 13 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe
- Do not add AI/RAG
- Pagy pagination is Phase 14
- UI polish is Phase 14
