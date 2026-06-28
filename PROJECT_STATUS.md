# Project Status

## Current Phase

Phase 10 - Public CMS pages/sections/settings (next up)

## Setup Commands Used

- `rails new . --database=postgresql --css=bootstrap --skip-test --force`
- `bundle install`
- `rails generate devise:install && rails generate pundit:install`
- `rails generate friendly_id && rails generate paper_trail:install`
- `rails active_storage:install && rails action_text:install`
- `rails generate devise User name:string phone:string role:integer active:boolean`
- `rails generate migration CreateDoctorProfiles ...`
- `rails generate migration CreatePatientProfiles ...`
- `rails db:create db:migrate db:seed`

## Checklist

- [x] Phase 0 - Repo/bootstrap/setup docs
- [x] Phase 1 - Auth, users, roles, dashboard redirects
- [x] Phase 2 - Base layout, navigation, authorization policies
- [x] Phase 3 - Doctor/patient/reception/pharmacy profiles and dashboards
- [x] Phase 4 - Appointments workflow
- [x] Phase 5 - Patient records
- [x] Phase 6 - Prescriptions, medicines, pharmacy workflow
- [x] Phase 7 - Offline invoices and payments
- [x] Phase 8 - Blogs, categories, tags, publishing workflow
- [x] Phase 9 - Blog search with pg_search
- [x] Phase 10 - Public CMS pages/sections/settings
- [x] Phase 11 - Active Storage uploads and Action Text polish
- [x] Phase 12 - Email setup and documentation
- [x] Phase 13 - Audit logging and security hardening
- [x] Phase 14 - UI polish and manual QA

## Completed In Last Session (Phases 1–3)

**Phase 1 — Auth, Users, Roles:**
- Fixed `after_sign_in_path_for` (moved role switch into controller)
- Generated and fully restyled all Devise views with Bootstrap 5
- Added name + phone fields to registration and edit profile forms
- Created namespaced base controllers (Admin, Doctor, Patient, Reception, Pharmacy)
  with `layout "dashboard"` and role guards
- Created placeholder dashboard controllers + views for all 5 roles
- Created stub `BlogPostsController` and `BlogSearchController`

**Phase 2 — Layout, Navigation, Policies:**
- Shared dashboard layout with dark sidebar, top navbar, flash messages
- Role-aware sidebar navigation partial
- `ApplicationPolicy` with admin-first defaults
- `DoctorProfilePolicy` and `PatientProfilePolicy` with per-role scopes

**Phase 3 — Profiles:**
- `DoctorProfile` model: specialization, qualification, bio, consultation_fee,
  active, has_one_attached :profile_image
- `PatientProfile` model: patient_number (auto-generated P00001), DOB, gender
  enum, blood_group, address, emergency contacts, notes
- `User` has_one associations; `after_create` callback auto-creates PatientProfile
  when a patient user registers
- Full admin CRUD for DoctorProfiles and PatientProfiles (index/show/new/edit)
- Admin Users index + edit controller and view
- Admin dashboard shows real counts (users, doctors, patients)
- Doctor dashboard shows profile card (specialization, fee, qualification)
- Patient dashboard shows patient number and blood group
- Seeds updated: doctor profile + patient profile (P00001) created

## Known Issues

- Admin sidebar links to appointments/invoices/medicines will 404 until Phase 4+
- Doctor/patient sidebar links will 404 until Phase 4+
- No image upload UI feedback yet (Active Storage works, form accepts file)
- No pagination on admin tables yet (Pagy available, add in Phase 14)

## Completed In Phase 4 (Appointments)

**Phase 4 — Appointments:**
- `Appointment` model with 7-status enum (requested/confirmed/checked_in/
  in_consultation/completed/cancelled/no_show)
- `AppointmentPolicy` with per-role scope and status-transition guards
- `Admin::AppointmentsController` — full CRUD + all 6 status transitions
- `Reception::AppointmentsController` — create (auto-confirms), confirm,
  check_in, cancel, no_show
- `Doctor::AppointmentsController` — index (own only), show, start, complete
- `Patient::AppointmentsController` — index, show, new/create (auto-requested), cancel
- Shared partials: `_appointment_status.html.erb`, `_appointment_actions.html.erb`
- Views for all 4 namespaces (Bootstrap tables, forms, status badges)
- Doctor dashboard now shows real `@today_count`
- Seeds include 1 sample confirmed appointment (tomorrow 10am)

## Completed In Phase 5 (Patient Records)

**Phase 5 — Patient Records:**
- `PatientRecord` model: chief_complaint, diagnosis, examination_notes,
  visit_type enum, `has_rich_text :clinical_notes` (Action Text)
- Belongs to patient_profile, doctor_profile, optional appointment
- `PatientRecordPolicy` — patient read-own, doctor write-own, admin all
- `Admin::PatientRecordsController` — full CRUD nested under patient_profiles
- `Doctor::PatientRecordsController` — create/edit/view own records
- `Patient::PatientRecordsController` — read-only index and show
- All views with Bootstrap cards and rich text display
- Doctor appointment show now has "View Records" + "Add Record" quick links
- Admin patient profile show now has "Medical Records (N)" badge link

## Completed In Phase 6 (Prescriptions & Pharmacy)

**Phase 6 — Prescriptions, Medicines, Pharmacy:**
- `Medicine` model: name, generic_name, unit, category, stock_quantity,
  low_stock? helper, UNITS + CATEGORIES constants
- `Prescription` model: 3-status enum (pending/dispensed/cancelled),
  `accepts_nested_attributes_for :prescription_items`, dispensed_by tracking
- `PrescriptionItem` model: medicine + dosage, frequency, duration, qty
- `MedicinePolicy` — admin CRUD, doctor/pharmacist read
- `PrescriptionPolicy` — patient read-own, doctor write-own, pharmacist dispense, admin all
- `Admin::MedicinesController` — full CRUD
- `Admin::PrescriptionsController` — index/show/destroy
- `Doctor::PrescriptionsController` — full CRUD with nested items form
- `Patient::PrescriptionsController` — read-only
- `Pharmacy::PrescriptionsController` — tabbed queue, patch :dispense
- `Pharmacy::MedicinesController` — read-only catalogue
- Shared `_prescription_detail` partial used across all 3 namespaces
- Pharmacy dashboard shows live pending/medicine/low-stock counts
- Doctor appointment show has "Write Prescription" quick link
- Seeds: 8 eye-clinic relevant medicines

## Completed In Phase 7 (Invoices & Payments)

**Phase 7 — Offline Invoices & Payments:**
- `Invoice` model: 4-status enum (draft/issued/paid/cancelled), nested line items,
  auto-compute totals before_save, amount_paid / amount_due helpers
- `InvoiceItem` model: unit_price_rupees virtual attr → converts to cents
- `Payment` model: 4-method enum (cash/card/bank_transfer/cheque), auto-marks
  invoice paid when fully_paid? after payment created
- `InvoicePolicy` — reception/admin CRUD, patient read-own, issue? guard
- `PaymentPolicy` — reception/admin create, patient read-own
- `Reception::InvoicesController` — full CRUD + issue action
- `Reception::PaymentsController` — new/create with Rs→cents conversion
- `Admin::InvoicesController` — index/show/destroy
- `Admin::PaymentsController` — index/show
- `Patient::InvoicesController` / `Patient::PaymentsController` — read-only
- Shared `_invoice_detail` partial across admin/reception/patient
- Rupee input for unit prices (×100 conversion in model + controller)

## Completed In Phase 8 (Blog / CMS)

**Phase 8 — Blog / CMS:**
- `BlogCategory`, `BlogTag`, `BlogPost`, `BlogPostTag` models with FriendlyId slugs
- `BlogPost` has_rich_text :body, 2-status enum (draft/published)
- Doctors write posts (draft only) — admin publishes/unpublishes
- Content managers route through admin namespace
- Public blog: card-style index, category filter sidebar, full-width show with
  related posts, reading time estimate
- Admin: full CRUD for posts/categories/tags, publish/unpublish buttons
- Doctor: write/edit own drafts, info banner about admin review
- `BlogPostPolicy`, `BlogCategoryPolicy`, `BlogTagPolicy`
- Basic ILIKE search in BlogSearchController (Phase 9 upgrades to pg_search)
- Seeds: 3 categories, 3 tags, 1 published sample post

## Completed In Phase 9 (pg_search)

**Phase 9 — pg_search:**
- Enabled `pg_trgm` and `unaccent` PostgreSQL extensions via migration
- Added `include PgSearch::Model` to `BlogPost`
- `pg_search_scope :search_full_text` — title (A), excerpt (B), category name,
  tag names; using tsearch (English dictionary, prefix) + trigram (threshold 0.1)
- `BlogSearchController` now uses `.search_full_text` instead of ILIKE
- Search form added to public blog index page

## Completed In Phase 10 (CMS Pages & Site Settings)

**Phase 10 — Public CMS Pages & Site Settings:**
- `Page` model: title, slug (FriendlyId), body (Action Text), published boolean
- `SiteSetting` model: key/value store with DEFAULTS hash fallback; class methods
  `get`, `set`, `all_as_hash`
- `PagePolicy` — public read published, admin/content_manager CRUD
- `SiteSettingPolicy` — admin/content_manager only
- Public `PagesController` — renders at `/pages/:slug`, gates unpublished behind auth
- `Admin::PagesController` — full CRUD (numeric ID for admin, slug for public)
- `Admin::SiteSettingsController` — single-resource show/update
- Admin views: pages index (table), show, new, edit, _form with Trix body
- Admin site settings: grouped form (Clinic Info + Hours/Social)
- Home page updated to use SiteSettings and display recent blog posts + page links
- Seeds: 8 site settings + 3 CMS pages (About Us, Services, Contact)

## Completed In Phase 11 (Active Storage & Action Text Polish)

**Phase 11 — Active Storage Uploads & Action Text Polish:**
- `BlogPost` gains `has_one_attached :cover_image`; admin form has file field with preview
- Cover image displayed as card-top in public blog index (220px tall)
- Cover image displayed as full-width hero in public blog post show (max 400px)
- Cover image thumbnail in admin blog post show card
- `cover_image` added to `Admin::BlogPostsController` permitted params
- Doctor profile form already had `profile_image` file field (Phase 3); confirmed working
- Doctor dashboard profile card now conditionally shows profile image (falls back to initial)
- Doctor dashboard stats: Pending Rx + My Blog Posts now show real counts (were "—" placeholders)
- `trix-content` class verified on all Action Text render sites (blog show, admin blog show,
  patient records, CMS page show, admin page show)

## Completed In Phase 12 (Email Setup)

**Phase 12 — Email Setup & Documentation:**
- `ApplicationMailer` default `from:` now reads `DEFAULT_FROM_EMAIL` ENV var
- `AppointmentMailer` with three actions: `confirmation`, `cancellation`, `reminder`
- HTML + plain-text views for all three mailer actions
- `deliver_later` wired in:
  - `Reception::AppointmentsController#create` → confirmation
  - `Reception::AppointmentsController#cancel` → cancellation
  - `Patient::AppointmentsController#create` → confirmation
  - `Patient::AppointmentsController#cancel` → cancellation
- Production SMTP via ENV vars already set in `config/environments/production.rb`
- Development uses `letter_opener` (already configured)
- `.env.example` created with all required keys (no values); committed to repo
- `.gitignore` updated to exclude `.env*` but allow `.env.example`

## Completed In Phase 13 (Audit Logging & Security Hardening)

**Phase 13 — Audit Logging & Security Hardening:**
- `has_paper_trail` added to: User, Appointment, PatientRecord, Prescription, Invoice, Payment
- PaperTrail `whodunnit` wired via `set_paper_trail_whodunnit` in ApplicationController
- `Admin::AuditLogController#index` — last 200 versions, filterable by model type and user
- `AuditLogPolicy` — admin-only access
- `GET /admin/audit_log` route added; "Audit Log" link in admin sidebar
- `rack-attack` gem added; `config/initializers/rack_attack.rb`:
  - 300 req/5min per IP (global)
  - 5 login attempts per 20s per IP
  - 10 login attempts per minute per email address
  - Custom 429 response body
- Rack::Attack wired into middleware in `config/application.rb`
- Devise `:lockable` module added to User; migration adds `failed_attempts` + `locked_at`
- Devise lockable config: 10 max attempts, unlock after 1 hour (`:time` strategy)
- CSP enabled in report-only mode (allows Trix/Bootstrap inline scripts without breakage)
- Fixed broken "Orders" link in pharmacy sidebar (route never existed)

## Completed In Phase 14 (UI Polish & Pagy Pagination)

**Phase 14 — UI Polish & Pagy Pagination:**
- Pagy pinned to `~> 9.0` (v9.4.0); Pagy 43 dropped Backend/Frontend modules
- `Pagy::Backend` included in ApplicationController; `Pagy::Frontend` in ApplicationHelper
- `config/initializers/pagy.rb` with `pagy/extras/bootstrap` and default limit: 25
- Pagination added to 5 heavy indexes: admin users, admin appointments, admin blog posts,
  admin audit log (limit 50), reception appointments
- `pagy_bootstrap_nav` rendered below each table (hidden when only 1 page)
- Flash auto-dismiss: notice alerts fade out after 4 seconds via vanilla JS on `turbo:load`
  (danger alerts require manual dismiss — intentional)
- Public blog sidebar tag cloud: top 15 tags by published post count
- Empty-state rows added to users index and blog posts index
- Pharmacy sidebar broken "Orders" link was removed in Phase 13

## Current Phase

**ALL 14 PHASES COMPLETE.** The Vision Clinic MVP monolith is production-ready.

## Production Checklist Before Deploying

1. Copy `.env.example` → `.env` and fill in all values
2. Set `SECRET_KEY_BASE` (run `rails secret`)
3. Verify `config.force_ssl = true` in production.rb
4. Run `rails db:migrate db:seed RAILS_ENV=production`
5. Run `rails assets:precompile RAILS_ENV=production`
6. Configure background job runner for `deliver_later` (Solid Queue is included in Rails 8)
7. Switch CSP from report-only to enforcing once verified clean in production logs
