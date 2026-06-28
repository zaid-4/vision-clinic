# Handoff

## Last Session Summary

Phases 1–13 complete. Security hardening is done: PaperTrail audits 6 key models
with user attribution; an admin audit log browser lives at `/admin/audit_log`;
Rack::Attack throttles login attempts and global request rates; Devise lockable
locks accounts after 10 failed logins for 1 hour; CSP is enabled in report-only
mode. One pre-existing bug fixed: pharmacy sidebar "Orders" link (route never existed)
removed.

## Files Changed In Phase 13

- `app/models/user.rb` — `has_paper_trail`, `:lockable` added to devise modules
- `app/models/appointment.rb` / `patient_record.rb` / `prescription.rb` / `invoice.rb` / `payment.rb` — `has_paper_trail`
- `app/controllers/application_controller.rb` — `before_action :set_paper_trail_whodunnit`
- `app/controllers/admin/audit_log_controller.rb` — new; index with model/user filters
- `app/policies/audit_log_policy.rb` — admin-only
- `app/views/admin/audit_log/index.html.erb` — filterable versions table
- `app/helpers/application_helper.rb` — `event_badge_color` helper
- `config/routes.rb` — `get "audit_log"` inside admin namespace
- `app/views/layouts/_sidebar_nav.html.erb` — Audit Log link; removed broken Orders link
- `config/initializers/rack_attack.rb` — new; 3 throttle rules + 429 responder
- `config/initializers/content_security_policy.rb` — enabled in report-only mode
- `config/initializers/devise.rb` — lockable strategy/attempts/unlock_in uncommented
- `config/application.rb` — `config.middleware.use Rack::Attack`
- `Gemfile` / `Gemfile.lock` — `rack-attack` added
- `db/migrate/*_add_lockable_to_users.rb` — `failed_attempts`, `locked_at` columns

## Commands Run In Phase 13

- `rails generate migration AddLockableToUsers ...`
- `rails db:migrate`
- `bundle install` (rack-attack)

## Current Working State

- Every create/update/destroy on User, Appointment, PatientRecord, Prescription,
  Invoice, Payment is recorded in the `versions` table with the actor's user ID
- Admin can browse the audit log at `/admin/audit_log` with model and user filters
- Login throttled: 5 attempts/20s per IP, 10/min per email; 300 req/5min global
- Accounts lock after 10 failed logins; auto-unlock after 1 hour
- CSP report-only — no breakage, violations logged to browser console

## Next Agent Should Do

**Phase 14 — UI Polish & Pagy Pagination:**

Pagy is already in the Gemfile (`gem "pagy"`). Just needs wiring:

1. **Include Pagy in ApplicationController:**
   ```ruby
   include Pagy::Backend
   ```
   **Include Pagy in ApplicationHelper:**
   ```ruby
   include Pagy::Frontend
   ```

2. **Add Pagy to the heaviest admin indexes** (replace `@records = Model.all` pattern):
   - `Admin::UsersController#index` — `@pagy, @users = pagy(User.order(:name), limit: 25)`
   - `Admin::AppointmentsController#index` — pagy with includes
   - `Admin::BlogPostsController#index` — pagy
   - `Admin::AuditLogController#index` — replace `.limit(200)` with pagy(limit: 50)
   - `Reception::AppointmentsController#index` — pagy

3. **Add pagination nav to those views** using `<%== pagy_bootstrap_nav(@pagy) %>` below each table.

4. **Flash auto-dismiss** — add a short vanilla JS snippet to the dashboard layout
   to fade out `.alert` elements after 4 seconds:
   ```js
   document.addEventListener('DOMContentLoaded', () => {
     setTimeout(() => document.querySelectorAll('.alert.auto-dismiss')
       .forEach(el => el.classList.add('fade', 'show') && setTimeout(() => el.remove(), 300)), 4000)
   })
   ```
   Add `auto-dismiss` class to flash partials for success/notice alerts only.

5. **Public blog tag cloud** — add a tags sidebar widget in `blog_posts/index.html.erb`
   below the categories list: `BlogTag.joins(:blog_posts).group(:id).order('count_all desc').limit(15)`

6. **Empty state polish** — verify every index table has a "No records yet" centered
   message when the collection is empty (most already do).

7. **Mobile sidebar** — verify the Bootstrap collapse toggle works on `< lg` viewport.
   The sidebar should be hidden behind a hamburger on mobile.

8. Mark Phase 14 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe
- Do not add AI/RAG
