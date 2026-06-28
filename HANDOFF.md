# Handoff

## Last Session Summary

Phases 1–11 complete. Active Storage uploads are wired end-to-end: blog posts
have an optional cover image (shown on index cards and post show pages); doctor
profile images display on the dashboard and admin profile pages. All doctor
dashboard stats are now real counts (appointments today, pending prescriptions,
blog post count — no more "—" placeholders).

## Files Changed In Phase 11

- `app/models/blog_post.rb` — added `has_one_attached :cover_image`
- `app/controllers/admin/blog_posts_controller.rb` — added `:cover_image` to permitted params
- `app/views/admin/blog_posts/_form.html.erb` — cover image file field + current-image preview
- `app/views/admin/blog_posts/show.html.erb` — cover image thumbnail in sidebar card
- `app/views/blog_posts/index.html.erb` — cover image as `card-img-top`
- `app/views/blog_posts/show.html.erb` — cover image as full-width hero
- `app/controllers/doctor/dashboards_controller.rb` — added `@pending_rx`, `@blog_post_count`
- `app/views/doctor/dashboards/show.html.erb` — profile image fallback logic; real stat counts

## Commands Run In Phase 11

None (no new migrations needed — Active Storage tables were created in Phase 0).

## Current Working State

- Upload a cover image when creating/editing a blog post in `/admin/blog_posts`
- Image appears on the public blog index card and full post show
- Doctor profile images: upload via `/admin/doctor_profiles/:id/edit`, displays on
  admin show page and doctor dashboard
- Doctor dashboard: all 3 stat cards show real DB counts
- All Action Text (`trix-content`) render sites verified correct

## Next Agent Should Do

**Phase 12 — Email Setup & Documentation:**

1. **SMTP config — production** (`config/environments/production.rb`):
   ```ruby
   config.action_mailer.delivery_method = :smtp
   config.action_mailer.smtp_settings = {
     address:              ENV["SMTP_HOST"],
     port:                 ENV.fetch("SMTP_PORT", 587).to_i,
     domain:               ENV["SMTP_DOMAIN"],
     user_name:            ENV["SMTP_USERNAME"],
     password:             ENV["SMTP_PASSWORD"],
     authentication:       :plain,
     enable_starttls_auto: true
   }
   config.action_mailer.default_url_options = { host: ENV.fetch("APP_HOST", "visionclinic.com") }
   ```

2. **SMTP config — development** (`config/environments/development.rb`):
   ```ruby
   config.action_mailer.delivery_method = :letter_opener
   config.action_mailer.perform_deliveries = true
   config.action_mailer.default_url_options = { host: "localhost", port: 3000 }
   ```
   Add `gem "letter_opener"` to Gemfile (development group).

3. **`.env.example`** — create in project root with SMTP keys (no values):
   ```
   SMTP_HOST=
   SMTP_PORT=587
   SMTP_DOMAIN=
   SMTP_USERNAME=
   SMTP_PASSWORD=
   APP_HOST=
   ```

4. **`AppointmentMailer`**:
   - `app/mailers/appointment_mailer.rb` with `#confirmation(appointment)` and
     `#cancellation(appointment)` methods
   - `app/views/appointment_mailer/confirmation.html.erb` — appointment details
   - `app/views/appointment_mailer/cancellation.html.erb`

5. **Wire up deliveries:**
   - `Reception::AppointmentsController#create` → `AppointmentMailer.confirmation(@appointment).deliver_later`
   - `Reception::AppointmentsController#cancel_appointment` (or equivalent) →
     `AppointmentMailer.cancellation(@appointment).deliver_later`
   - `Patient::AppointmentsController#create` → same confirmation mailer

6. Mark Phase 12 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe
- Do not add AI/RAG
- Do not hardcode Gmail credentials — use SMTP ENV vars only
- PaperTrail audit is Phase 13
- Pagy pagination is Phase 14
