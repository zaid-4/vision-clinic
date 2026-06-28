# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2026_06_28_131713) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pg_trgm"
  enable_extension "unaccent"

  create_table "action_text_rich_texts", force: :cascade do |t|
    t.string "name", null: false
    t.text "body"
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["record_type", "record_id", "name"], name: "index_action_text_rich_texts_uniqueness", unique: true
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "appointments", force: :cascade do |t|
    t.bigint "patient_profile_id", null: false
    t.bigint "doctor_profile_id", null: false
    t.bigint "created_by_id", null: false
    t.datetime "scheduled_at", null: false
    t.integer "duration_minutes", default: 30
    t.integer "status", default: 0, null: false
    t.text "reason"
    t.text "notes"
    t.datetime "checked_in_at"
    t.datetime "completed_at"
    t.datetime "cancelled_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_appointments_on_created_by_id"
    t.index ["doctor_profile_id"], name: "index_appointments_on_doctor_profile_id"
    t.index ["patient_profile_id"], name: "index_appointments_on_patient_profile_id"
    t.index ["scheduled_at"], name: "index_appointments_on_scheduled_at"
    t.index ["status"], name: "index_appointments_on_status"
  end

  create_table "blog_categories", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_blog_categories_on_slug", unique: true
  end

  create_table "blog_post_tags", force: :cascade do |t|
    t.bigint "blog_post_id", null: false
    t.bigint "blog_tag_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["blog_post_id", "blog_tag_id"], name: "index_blog_post_tags_on_blog_post_id_and_blog_tag_id", unique: true
    t.index ["blog_post_id"], name: "index_blog_post_tags_on_blog_post_id"
    t.index ["blog_tag_id"], name: "index_blog_post_tags_on_blog_tag_id"
  end

  create_table "blog_posts", force: :cascade do |t|
    t.string "title", null: false
    t.string "slug", null: false
    t.bigint "author_id", null: false
    t.bigint "blog_category_id"
    t.integer "status", default: 0, null: false
    t.datetime "published_at"
    t.string "excerpt"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "cover_image_url"
    t.index ["author_id"], name: "index_blog_posts_on_author_id"
    t.index ["blog_category_id"], name: "index_blog_posts_on_blog_category_id"
    t.index ["slug"], name: "index_blog_posts_on_slug", unique: true
    t.index ["status"], name: "index_blog_posts_on_status"
  end

  create_table "blog_tags", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_blog_tags_on_slug", unique: true
  end

  create_table "doctor_profiles", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "specialization"
    t.string "qualification"
    t.text "bio"
    t.decimal "consultation_fee", precision: 10, scale: 2
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_doctor_profiles_on_active"
    t.index ["user_id"], name: "index_doctor_profiles_on_user_id"
  end

  create_table "friendly_id_slugs", force: :cascade do |t|
    t.string "slug", null: false
    t.integer "sluggable_id", null: false
    t.string "sluggable_type", limit: 50
    t.string "scope"
    t.datetime "created_at"
    t.index ["slug", "sluggable_type", "scope"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type_and_scope", unique: true
    t.index ["slug", "sluggable_type"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type"
    t.index ["sluggable_type", "sluggable_id"], name: "index_friendly_id_slugs_on_sluggable_type_and_sluggable_id"
  end

  create_table "invoice_items", force: :cascade do |t|
    t.bigint "invoice_id", null: false
    t.string "description", null: false
    t.integer "quantity", default: 1, null: false
    t.integer "unit_price_cents", default: 0, null: false
    t.integer "total_cents", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["invoice_id"], name: "index_invoice_items_on_invoice_id"
  end

  create_table "invoices", force: :cascade do |t|
    t.bigint "patient_profile_id", null: false
    t.bigint "appointment_id"
    t.integer "status", default: 0, null: false
    t.integer "subtotal_cents", default: 0, null: false
    t.integer "discount_cents", default: 0, null: false
    t.integer "total_cents", default: 0, null: false
    t.text "notes"
    t.datetime "issued_at"
    t.bigint "created_by_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["appointment_id"], name: "index_invoices_on_appointment_id"
    t.index ["created_by_id"], name: "index_invoices_on_created_by_id"
    t.index ["patient_profile_id"], name: "index_invoices_on_patient_profile_id"
  end

  create_table "medicines", force: :cascade do |t|
    t.string "name", null: false
    t.string "generic_name"
    t.string "unit", default: "tablet"
    t.string "category"
    t.integer "stock_quantity", default: 0, null: false
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "price_cents", default: 0, null: false
    t.string "image_url"
    t.index ["name"], name: "index_medicines_on_name"
  end

  create_table "pages", force: :cascade do |t|
    t.string "title", null: false
    t.string "slug", null: false
    t.boolean "published", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "cover_image_url"
    t.index ["slug"], name: "index_pages_on_slug", unique: true
  end

  create_table "patient_profiles", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "patient_number"
    t.date "date_of_birth"
    t.integer "gender"
    t.text "address"
    t.string "emergency_contact_name"
    t.string "emergency_contact_phone"
    t.string "blood_group"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["gender"], name: "index_patient_profiles_on_gender"
    t.index ["patient_number"], name: "index_patient_profiles_on_patient_number", unique: true
    t.index ["user_id"], name: "index_patient_profiles_on_user_id"
  end

  create_table "patient_records", force: :cascade do |t|
    t.bigint "patient_profile_id", null: false
    t.bigint "doctor_profile_id", null: false
    t.bigint "appointment_id"
    t.string "chief_complaint", null: false
    t.string "diagnosis", null: false
    t.text "examination_notes"
    t.string "visit_type", default: "consultation"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["appointment_id"], name: "index_patient_records_on_appointment_id"
    t.index ["doctor_profile_id"], name: "index_patient_records_on_doctor_profile_id"
    t.index ["patient_profile_id"], name: "index_patient_records_on_patient_profile_id"
  end

  create_table "payments", force: :cascade do |t|
    t.bigint "invoice_id", null: false
    t.integer "amount_cents", default: 0, null: false
    t.integer "payment_method", default: 0, null: false
    t.text "notes"
    t.datetime "paid_at", null: false
    t.bigint "recorded_by_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["invoice_id"], name: "index_payments_on_invoice_id"
    t.index ["recorded_by_id"], name: "index_payments_on_recorded_by_id"
  end

  create_table "prescription_items", force: :cascade do |t|
    t.bigint "prescription_id", null: false
    t.bigint "medicine_id", null: false
    t.string "dosage"
    t.string "frequency"
    t.string "duration"
    t.text "instructions"
    t.integer "quantity", default: 1
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["medicine_id"], name: "index_prescription_items_on_medicine_id"
    t.index ["prescription_id"], name: "index_prescription_items_on_prescription_id"
  end

  create_table "prescriptions", force: :cascade do |t|
    t.bigint "patient_profile_id"
    t.bigint "doctor_profile_id", null: false
    t.bigint "appointment_id"
    t.integer "status", default: 0, null: false
    t.text "notes"
    t.datetime "dispensed_at"
    t.bigint "dispensed_by_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "walk_in_patient_name"
    t.index ["appointment_id"], name: "index_prescriptions_on_appointment_id"
    t.index ["dispensed_by_id"], name: "index_prescriptions_on_dispensed_by_id"
    t.index ["doctor_profile_id"], name: "index_prescriptions_on_doctor_profile_id"
    t.index ["patient_profile_id"], name: "index_prescriptions_on_patient_profile_id"
  end

  create_table "services", force: :cascade do |t|
    t.string "title", null: false
    t.string "subtitle"
    t.text "description"
    t.string "icon", default: "bi-eye", null: false
    t.boolean "published", default: false, null: false
    t.integer "position", default: 0, null: false
    t.string "slug", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "image_url"
    t.index ["position"], name: "index_services_on_position"
    t.index ["published"], name: "index_services_on_published"
    t.index ["slug"], name: "index_services_on_slug", unique: true
  end

  create_table "site_settings", force: :cascade do |t|
    t.string "key", null: false
    t.text "value"
    t.string "setting_type", default: "string", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_site_settings_on_key", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "name", default: "", null: false
    t.string "phone"
    t.integer "role", default: 2, null: false
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "failed_attempts", default: 0, null: false
    t.datetime "locked_at"
    t.index ["active"], name: "index_users_on_active"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["role"], name: "index_users_on_role"
  end

  create_table "versions", force: :cascade do |t|
    t.string "whodunnit"
    t.datetime "created_at"
    t.bigint "item_id", null: false
    t.string "item_type", null: false
    t.string "event", null: false
    t.text "object"
    t.index ["item_type", "item_id"], name: "index_versions_on_item_type_and_item_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "appointments", "doctor_profiles"
  add_foreign_key "appointments", "patient_profiles"
  add_foreign_key "blog_post_tags", "blog_posts"
  add_foreign_key "blog_post_tags", "blog_tags"
  add_foreign_key "blog_posts", "blog_categories"
  add_foreign_key "doctor_profiles", "users"
  add_foreign_key "invoice_items", "invoices"
  add_foreign_key "invoices", "appointments"
  add_foreign_key "invoices", "patient_profiles"
  add_foreign_key "invoices", "users", column: "created_by_id"
  add_foreign_key "patient_profiles", "users"
  add_foreign_key "patient_records", "appointments"
  add_foreign_key "patient_records", "doctor_profiles"
  add_foreign_key "patient_records", "patient_profiles"
  add_foreign_key "payments", "invoices"
  add_foreign_key "payments", "users", column: "recorded_by_id"
  add_foreign_key "prescription_items", "medicines"
  add_foreign_key "prescription_items", "prescriptions"
  add_foreign_key "prescriptions", "appointments"
  add_foreign_key "prescriptions", "doctor_profiles"
  add_foreign_key "prescriptions", "patient_profiles"
  add_foreign_key "prescriptions", "users", column: "dispensed_by_id"
end
