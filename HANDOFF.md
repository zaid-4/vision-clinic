# Handoff

## Last Session Summary

Phases 1–5 complete. Patient records (clinical notes, diagnosis, examination)
are now fully wired across admin, doctor, and patient namespaces with Action Text
rich text support.

## Files Changed In Phase 5

- `db/migrate/20260627212458_create_patient_records.rb` — patient_records table
- `app/models/patient_record.rb` — new model, has_rich_text :clinical_notes
- `app/models/patient_profile.rb` — added has_many :patient_records
- `app/models/doctor_profile.rb` — added has_many :patient_records
- `app/policies/patient_record_policy.rb` — per-role authorization
- `app/controllers/admin/patient_records_controller.rb` — full CRUD
- `app/controllers/doctor/patient_records_controller.rb` — create/edit/view
- `app/controllers/patient/patient_records_controller.rb` — read-only
- `app/views/admin/patient_records/` — index, show, new, edit, _form
- `app/views/doctor/patient_records/` — index, show, new, edit, _form
- `app/views/patient/patient_records/` — index, show
- `app/views/doctor/appointments/show.html.erb` — added Patient Records card
- `app/views/admin/patient_profiles/show.html.erb` — added records/appointments links
- `config/routes.rb` — nested patient_records under patient_profiles (admin + doctor)

## Commands Run In Phase 5

- `rails db:migrate` (CreatePatientRecords)

## Current Working State

- Admin: CRUD patient records per patient profile (nested route)
- Doctor: create/edit records from patient profile or via appointment show page
- Patient: read-only access to own records
- Action Text (Trix editor) enabled for clinical_notes field
- Doctor appointment show links directly to "Add Record" for that appointment
- Admin patient profile show shows record + appointment counts

## Known Issues Or Warnings

- No pagination (Pagy, Phase 14)
- Admin patient_records index also accessible standalone via old route —
  now requires patient_profile nesting (this is intentional)

## Next Agent Should Do

**Phase 6 — Prescriptions, Medicines, Pharmacy:**

1. Create medicines table:
   `rails generate migration CreateMedicines name:string generic_name:string unit:string category:string stock_quantity:integer active:boolean`

2. Create prescriptions table:
   `rails generate migration CreatePrescriptions patient_profile_id:references doctor_profile_id:references appointment_id:references status:integer notes:text dispensed_at:datetime`

3. Create prescription_items table:
   `rails generate migration CreatePrescriptionItems prescription_id:references medicine_id:references dosage:string frequency:string duration:string instructions:text quantity:integer`

4. Models:
   - `Medicine`: validates name presence, default active: true, scope :active
   - `Prescription`: enum status (pending:0, dispensed:1, cancelled:2),
     has_many :prescription_items, belongs_to :appointment (optional)
   - `PrescriptionItem`: belongs_to :prescription, :medicine

5. Policies:
   - `MedicinePolicy`: doctor/admin can view; admin can CRUD
   - `PrescriptionPolicy`: patient read-own, doctor write, pharmacist can dispense, admin all

6. Controllers:
   - `Admin::MedicinesController` — full CRUD
   - `Admin::PrescriptionsController` — index/show only
   - `Doctor::PrescriptionsController` — new/create nested under patient (or standalone)
   - `Patient::PrescriptionsController` — index/show (own)
   - `Pharmacy::PrescriptionsController` — index, show, dispense (patch :dispense)

7. Views: prescription form (dynamic medicine items with Stimulus or simple multi-field),
   pharmacy queue (pending prescriptions), patient view

8. Add route `patch :dispense` member to pharmacy prescriptions
9. Mark Phase 6 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe
- Do not add AI/RAG
- Do not add blog models yet (Phase 8)
- Do not add CMS models yet (Phase 10)
- Do not add invoices yet (Phase 7)
