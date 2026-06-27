# Handoff

## Last Session Summary

Phases 1, 2, and 3 complete. All Devise views restyled with Bootstrap, all
dashboard controllers created, DoctorProfile and PatientProfile models built
with full admin CRUD. Seeds create sample doctor and patient profiles.

## Files Changed

- `app/controllers/application_controller.rb` — fixed after_sign_in_path_for
- `app/controllers/admin/base_controller.rb` — layout + admin guard
- `app/controllers/admin/dashboards_controller.rb` — real counts
- `app/controllers/admin/doctor_profiles_controller.rb` — full CRUD
- `app/controllers/admin/patient_profiles_controller.rb` — full CRUD
- `app/controllers/admin/users_controller.rb` — index + edit
- `app/controllers/doctor/base_controller.rb` — layout + role guard
- `app/controllers/doctor/dashboards_controller.rb` — loads @profile
- `app/controllers/patient/base_controller.rb` — layout + role guard
- `app/controllers/patient/dashboards_controller.rb` — loads @profile
- `app/controllers/reception/base_controller.rb` — layout + role guard
- `app/controllers/pharmacy/base_controller.rb` — layout + role guard
- `app/controllers/blog_posts_controller.rb` — stub
- `app/controllers/blog_search_controller.rb` — stub
- `app/models/user.rb` — has_one associations, after_create callback
- `app/models/doctor_profile.rb` — new model
- `app/models/patient_profile.rb` — new model with auto patient_number
- `app/policies/doctor_profile_policy.rb` — new
- `app/policies/patient_profile_policy.rb` — new
- `app/views/admin/doctor_profiles/` — index, show, new, edit, _form
- `app/views/admin/patient_profiles/` — index, show, new, edit, _form
- `app/views/admin/users/index.html.erb` — new
- `app/views/admin/dashboards/show.html.erb` — real counts
- `app/views/doctor/dashboards/show.html.erb` — profile card
- `app/views/patient/dashboards/show.html.erb` — patient number + blood group
- `app/views/layouts/dashboard.html.erb` — dark sidebar layout
- `app/views/layouts/_sidebar_nav.html.erb` — role-aware sidebar
- `app/views/devise/` — all views restyled with Bootstrap
- `db/migrate/20260627205157_create_doctor_profiles.rb`
- `db/migrate/20260627205158_create_patient_profiles.rb`
- `db/seeds.rb` — added doctor profile + patient profile seeds

## Commands Run

- `rails db:migrate` (CreateDoctorProfiles, CreatePatientProfiles)
- `rails db:seed`

## Current Working State

- All 6 users can sign in and land on their correct dashboards
- Admin dashboard shows real user/doctor/patient counts
- Admin can CRUD doctor profiles and patient profiles
- Doctor dashboard shows specialization, qualification, fee
- Patient dashboard shows patient number and blood group
- Auto-creates PatientProfile when patient registers via Devise
- Bootstrap sidebar + layout working across all dashboards
- Seeds: 1 DoctorProfile (Ophthalmology), 1 PatientProfile (P00001)

## Known Issues Or Warnings

- Admin sidebar links to appointments/invoices/medicines still 404 (Phase 4+)
- No image displayed yet on doctor profile cards (file upload works, no variant yet)
- Many admin/* sub-controllers are stubs (Phase 4–7 will flesh them out)

## Next Agent Should Do

**Phase 4 — Appointments:**

1. `rails generate migration CreateAppointments patient_profile_id:references doctor_profile_id:references created_by_id:bigint scheduled_at:datetime duration_minutes:integer status:integer reason:text notes:text checked_in_at:datetime completed_at:datetime cancelled_at:datetime`
2. Create `app/models/appointment.rb` with:
   - belongs_to :patient_profile, :doctor_profile
   - belongs_to :created_by, class_name: "User"
   - enum :status (requested/confirmed/checked_in/in_consultation/completed/cancelled/no_show)
   - scopes: today, upcoming, for_doctor, for_patient
3. Create `AppointmentPolicy`
4. Create controllers: `Patient::AppointmentsController`, `Reception::AppointmentsController`,
   `Doctor::AppointmentsController`, `Admin::AppointmentsController`
5. Views: Bootstrap tables, booking form for patients, status-change buttons for reception/doctor
6. Update dashboard stat cards with real appointment counts
7. Mark Phase 4 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe
- Do not add AI/RAG
- Do not add blog models yet (Phase 8)
- Do not add CMS models yet (Phase 10)
