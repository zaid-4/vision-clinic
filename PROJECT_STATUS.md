# Project Status

## Current Phase

Phase 4 - Appointments workflow (next up)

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
- [ ] Phase 4 - Appointments workflow
- [ ] Phase 5 - Patient records
- [ ] Phase 6 - Prescriptions, medicines, pharmacy workflow
- [ ] Phase 7 - Offline invoices and payments
- [ ] Phase 8 - Blogs, categories, tags, publishing workflow
- [ ] Phase 9 - Blog search with pg_search
- [ ] Phase 10 - Public CMS pages/sections/settings
- [ ] Phase 11 - Active Storage uploads and Action Text polish
- [ ] Phase 12 - Email setup and documentation
- [ ] Phase 13 - Audit logging and security hardening
- [ ] Phase 14 - UI polish and manual QA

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

## Next Recommended Task

**Phase 4 — Appointments:**
Create `Appointment` model with status enum (requested/confirmed/checked_in/
in_consultation/completed/cancelled/no_show). Wire up:
- `Patient::AppointmentsController` (request, view, cancel own)
- `Reception::AppointmentsController` (create, confirm, check-in, no-show, cancel)
- `Doctor::AppointmentsController` (view own, move to in_consultation/completed)
- `Admin::AppointmentsController` (manage all)
- `AppointmentPolicy`
- Bootstrap table/form views per namespace
- Status transition buttons (Turbo-driven where easy)
