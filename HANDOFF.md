# Handoff

## Last Session Summary

Phases 1–4 complete. Appointment workflow fully implemented across all 4 role
namespaces (admin, reception, doctor, patient) with a 7-status enum, policy
guards, and status-transition member routes.

## Files Changed In Phase 4

- `config/routes.rb` — appointment member routes (confirm, check_in, start,
  complete, cancel, no_show) per namespace
- `db/migrate/20260627210740_create_appointments.rb` — appointments table
- `app/models/appointment.rb` — status enum, scopes, helper methods
- `app/policies/appointment_policy.rb` — per-role scopes + transition guards
- `app/controllers/admin/appointments_controller.rb` — full CRUD + 6 transitions
- `app/controllers/reception/appointments_controller.rb` — create/confirm/check_in/cancel/no_show
- `app/controllers/doctor/appointments_controller.rb` — index/show/start/complete
- `app/controllers/patient/appointments_controller.rb` — index/show/new/create/cancel
- `app/controllers/doctor/dashboards_controller.rb` — @today_count, @upcoming_count
- `app/views/shared/_appointment_status.html.erb` — status badge partial
- `app/views/shared/_appointment_actions.html.erb` — role-aware action buttons
- `app/views/admin/appointments/` — index, show, new, edit, _form
- `app/views/reception/appointments/` — index, show, new, _form
- `app/views/doctor/appointments/` — index, show
- `app/views/patient/appointments/` — index, show, new
- `app/views/doctor/dashboards/show.html.erb` — real @today_count
- `db/seeds.rb` — sample confirmed appointment (tomorrow 10am)

## Commands Run In Phase 4

- `rails db:migrate` (CreateAppointments)
- `rails db:seed`

## Current Working State

- All 6 seed users can sign in to their correct dashboards
- Admin: full appointment CRUD, can move through any status
- Reception: create appointments (auto-confirmed), check_in, cancel, no_show
- Doctor: sees own appointments only, can start/complete consultations
- Patient: can request appointments and cancel pending ones
- Doctor dashboard shows live today/upcoming counts
- Shared status badge and action button partials across all namespaces
- Seeds: 1 DoctorProfile (Ophthalmology), 1 PatientProfile (P00001),
  1 Appointment (confirmed, tomorrow 10am)

## Known Issues Or Warnings

- Appointment new/edit forms need doctor and patient select dropdowns populated
  (currently free-form ID fields — usable for dev, polish in Phase 14)
- No pagination on appointment index tables (Pagy, Phase 14)
- Admin sidebar links to invoices/medicines/blog still 404 (Phase 6–8)

## Next Agent Should Do

**Phase 5 — Patient Records:**

1. Generate migration:
   `rails generate migration CreatePatientRecords patient_profile_id:references doctor_profile_id:references appointment_id:references chief_complaint:string diagnosis:string examination_notes:text`
2. Add `has_rich_text :clinical_notes` to the model (Action Text already installed)
3. Create `app/models/patient_record.rb`:
   - belongs_to :patient_profile, :doctor_profile
   - belongs_to :appointment, optional: true
   - validates :chief_complaint, :diagnosis, presence: true
4. Create `PatientRecordPolicy`:
   - patient scope: own records only (read)
   - doctor scope: records they created (write)
   - admin scope: all
5. Create controllers:
   - `Admin::PatientRecordsController` (index, show, new/create, edit/update)
   - `Doctor::PatientRecordsController` (index, new/create, show)
   - `Patient::PatientRecordsController` (index, show — read only)
6. Views: list per patient, detail view with rich text notes
7. Link from `doctor/appointments/show` → new patient record button
8. Mark Phase 5 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe
- Do not add AI/RAG
- Do not add blog models yet (Phase 8)
- Do not add CMS models yet (Phase 10)
- Do not add prescriptions yet (Phase 6)
