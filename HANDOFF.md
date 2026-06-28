# Handoff

## All 14 Phases Complete

The Vision Clinic Rails 8 MVP monolith is fully built. All planned features are
implemented and committed.

## Phase 14 Summary

**Files Changed:**
- `Gemfile` — pagy pinned to `~> 9.0`
- `config/initializers/pagy.rb` — new; bootstrap extra, default limit 25
- `app/controllers/application_controller.rb` — `include Pagy::Backend`
- `app/helpers/application_helper.rb` — `include Pagy::Frontend`
- `app/controllers/admin/users_controller.rb` — `pagy(User.order(:name))`
- `app/controllers/admin/appointments_controller.rb` — pagy on index
- `app/controllers/admin/blog_posts_controller.rb` — pagy on index
- `app/controllers/admin/audit_log_controller.rb` — pagy(limit: 50) replaces .limit(200)
- `app/controllers/reception/appointments_controller.rb` — pagy on index
- `app/views/admin/users/index.html.erb` — empty-state row + pagy nav
- `app/views/admin/appointments/index.html.erb` — pagy nav
- `app/views/admin/blog_posts/index.html.erb` — empty-state row + pagy nav
- `app/views/admin/audit_log/index.html.erb` — pagy nav
- `app/views/reception/appointments/index.html.erb` — pagy nav
- `app/views/layouts/dashboard.html.erb` — JS auto-dismiss for notice alerts
- `app/controllers/blog_posts_controller.rb` — `@popular_tags` query added
- `app/views/blog_posts/index.html.erb` — tag cloud widget in sidebar

## Complete Feature Summary

| Phase | Feature |
|-------|---------|
| 1 | Auth (Devise), roles (6), dashboard redirects, Devise views |
| 2 | Dashboard layout, sidebar nav, Pundit policies |
| 3 | DoctorProfile, PatientProfile, admin CRUD, seeds |
| 4 | Appointments (7-status workflow), 4-namespace controllers |
| 5 | Patient records with Action Text clinical notes |
| 6 | Medicines, Prescriptions (nested items), pharmacy dispense queue |
| 7 | Invoices, InvoiceItems, Payments (cents storage, Rs forms) |
| 8 | Blog CMS — posts/categories/tags, FriendlyId, publish workflow |
| 9 | pg_search full-text + trigram search on blog |
| 10 | CMS pages, SiteSettings key/value store, home page from DB |
| 11 | Active Storage cover images on blog, profile images on doctors |
| 12 | AppointmentMailer (confirmation/cancellation/reminder), SMTP ENV |
| 13 | PaperTrail audit trail, Rack::Attack rate limiting, Devise lockable |
| 14 | Pagy pagination, flash auto-dismiss, blog tag cloud |

## Roles and Test Accounts (password: Password1!)

| Email | Role |
|-------|------|
| admin@visionclinic.com | Admin — full access |
| doctor@visionclinic.com | Doctor — appointments, records, prescriptions, blog |
| patient@visionclinic.com | Patient — view own data, book appointments |
| reception@visionclinic.com | Receptionist — manage appointments, invoices |
| pharmacy@visionclinic.com | Pharmacist — dispense prescriptions |
| content@visionclinic.com | Content Manager — blog + CMS pages |

## Production Deploy Checklist

1. Copy `.env.example` → `.env`, fill in all values (SMTP, APP_HOST, SECRET_KEY_BASE, DATABASE_URL)
2. Run `rails secret` to generate SECRET_KEY_BASE
3. Verify `config.force_ssl = true` is uncommented in `config/environments/production.rb`
4. `RAILS_ENV=production rails db:migrate db:seed`
5. `RAILS_ENV=production rails assets:precompile`
6. Configure Solid Queue (bundled with Rails 8) for `deliver_later` email jobs
7. After first production deploy, remove `config.content_security_policy_report_only = true`
   from `config/initializers/content_security_policy.rb` to enforce CSP

## What's NOT Included (by design)

- No React / no frontend framework
- No Stripe / no online payments (cash/card/bank recorded manually)
- No AI / RAG
- No automated tests (add RSpec or Minitest as a follow-up)
- No Sidekiq — uses Rails 8 Solid Queue via deliver_later (configure in production)
- No AWS — uses local Active Storage disk (switch to S3 in production via storage.yml)
- No hardcoded credentials — all SMTP via ENV vars
