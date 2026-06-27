# Handoff

## Last Session Summary

Phases 1–6 complete. Prescriptions, medicines, and pharmacy workflow are now
live. Doctors can write multi-item prescriptions; pharmacists have a tabbed
dispense queue; patients can view their own prescriptions.

## Files Changed In Phase 6

- `db/migrate/20260627213830_create_medicines.rb`
- `db/migrate/20260627213831_create_prescriptions.rb`
- `db/migrate/20260627213833_create_prescription_items.rb`
- `app/models/medicine.rb` — new, with UNITS/CATEGORIES constants, low_stock?
- `app/models/prescription.rb` — 3-status enum, nested items, dispensed_by
- `app/models/prescription_item.rb` — FREQUENCIES constant
- `app/models/patient_profile.rb` — added has_many :prescriptions
- `app/models/doctor_profile.rb` — added has_many :prescriptions
- `app/policies/medicine_policy.rb` — new
- `app/policies/prescription_policy.rb` — new, dispense? action
- `app/controllers/admin/medicines_controller.rb` — full CRUD
- `app/controllers/admin/prescriptions_controller.rb` — index/show/destroy
- `app/controllers/doctor/prescriptions_controller.rb` — full CRUD + nested items
- `app/controllers/patient/prescriptions_controller.rb` — read-only
- `app/controllers/pharmacy/prescriptions_controller.rb` — tabbed queue + dispense
- `app/controllers/pharmacy/medicines_controller.rb` — read-only catalogue
- `app/controllers/pharmacy/dashboards_controller.rb` — live counts
- `app/views/admin/medicines/` — index, show, new, edit, _form
- `app/views/admin/prescriptions/` — index, show
- `app/views/doctor/prescriptions/` — index, show, new, edit, _form, _prescription_item_fields
- `app/views/patient/prescriptions/` — index, show
- `app/views/pharmacy/prescriptions/` — index (tabbed), show (with dispense button)
- `app/views/pharmacy/medicines/` — index, show
- `app/views/pharmacy/dashboards/show.html.erb` — real counts
- `app/views/shared/_prescription_detail.html.erb` — shared detail partial
- `app/views/doctor/appointments/show.html.erb` — "Write Prescription" quick link
- `config/routes.rb` — pharmacy prescriptions dispense member route
- `db/seeds.rb` — 8 medicines seeded

## Commands Run In Phase 6

- `rails db:migrate` (CreateMedicines, CreatePrescriptions, CreatePrescriptionItems)
- `rails db:seed` (8 medicines)

## Current Working State

- Admin: CRUD medicines, view/delete all prescriptions
- Doctor: write prescriptions with dynamic medicine line items (JS add/remove rows)
- Pharmacist: tabbed queue (pending/dispensed/all), one-click dispense
- Patient: read-only prescription list and detail
- Pharmacy dashboard: live pending count, medicine count, low-stock alert
- Shared `_prescription_detail` partial across admin/doctor/patient/pharmacy

## Known Issues Or Warnings

- Prescription JS uses vanilla JS (no Stimulus); works but add/remove is basic
- No stock decrement on dispense (would need a separate stock management Phase)
- Doctor prescription form patient select is all patients — will need search/filter in Phase 14

## Next Agent Should Do

**Phase 7 — Offline Invoices & Payments:**

1. Generate migrations:
   - `rails generate migration CreateInvoices patient_profile_id:references appointment_id:references status:integer subtotal_cents:integer discount_cents:integer total_cents:integer notes:text issued_at:datetime`
   - `rails generate migration CreateInvoiceItems invoice_id:references description:string quantity:integer unit_price_cents:integer total_cents:integer`
   - `rails generate migration CreatePayments invoice_id:references amount_cents:integer payment_method:integer recorded_by_id:bigint notes:text paid_at:datetime`

2. Fix the `_id` reference bug (generator adds extra `_id`) in prescriptions + payments

3. Models:
   - `Invoice`: enum status (draft/issued/paid/cancelled), belongs_to patient_profile + appointment(optional), has_many invoice_items + payments; before_save compute_totals; store money as integer cents, use helpers for display
   - `InvoiceItem`: belongs_to invoice; compute total_cents = quantity * unit_price_cents
   - `Payment`: belongs_to invoice + recorded_by(User); enum payment_method (cash/card/bank_transfer/cheque)

4. Policies:
   - `InvoicePolicy`: reception/admin create; patient read-own; admin all
   - `PaymentPolicy`: reception/admin create; patient read-own

5. Controllers:
   - `Admin::InvoicesController` — index/show
   - `Reception::InvoicesController` — full CRUD (draft → issue)
   - `Reception::PaymentsController` — create (record payment against invoice)
   - `Patient::InvoicesController` — index/show (own)
   - `Patient::PaymentsController` — index/show (own)

6. Views: invoice form with nested line items (like prescriptions), payment recording form, printable invoice show

7. Mark Phase 7 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe (all payments are offline/manual)
- Do not add AI/RAG
- Do not add blog models yet (Phase 8)
- Do not add CMS models yet (Phase 10)
