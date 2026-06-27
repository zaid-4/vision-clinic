# Project Status

## Current Phase

Phase 1 - Auth, Users, Roles (next up)

## Setup Commands Used

- `rails new . --database=postgresql --css=bootstrap --skip-test --force`
- `bundle install` (devise, pundit, pg_search, pagy, friendly_id, image_processing, paper_trail, letter_opener)
- `rails generate devise:install`
- `rails generate pundit:install`
- `rails generate friendly_id`
- `rails generate paper_trail:install`
- `rails active_storage:install`
- `rails action_text:install`
- `rails generate devise User name:string phone:string role:integer active:boolean`
- `rails db:create db:migrate db:seed`

## Checklist

- [x] Phase 0 - Repo/bootstrap/setup docs
- [ ] Phase 1 - Auth, users, roles, dashboard redirects
- [ ] Phase 2 - Base layout, navigation, authorization policies
- [ ] Phase 3 - Doctor/patient/reception/pharmacy profiles and dashboards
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

## Completed In Last Session (Phase 0)

- Created Rails 8.0.3 app with PostgreSQL, Bootstrap (cssbundling), Hotwire/Turbo/Stimulus
- Added all required gems: devise, pundit, pg_search, pagy, friendly_id, image_processing, paper_trail, letter_opener
- Installed and migrated: Active Storage, Action Text, FriendlyId slugs table, PaperTrail versions table
- Generated Devise User model with name, phone, role enum (admin/doctor/patient/receptionist/pharmacist/content_manager), active boolean
- Default registration role set to :patient (role default 2)
- Updated ApplicationController with Pundit, after_sign_in_path_for redirect, configure_permitted_parameters
- Created ApplicationHelper#dashboard_path_for for role-based redirects
- Set up all routes: root, devise, blog_posts, blog_search, and all namespaced dashboards (admin/doctor/patient/reception/pharmacy)
- Updated application layout with Bootstrap navbar, flash messages, footer
- Created HomeController and home/index view
- ApplicationPolicy base class updated with admin-first defaults
- Configured letter_opener for development mail
- Configured production SMTP via ENV vars
- Configured S3-compatible storage config (commented, ready to enable)
- Created seeds: 6 users (admin, doctor, patient, receptionist, pharmacist, content_manager), all with Password1!
- All migrations run successfully, seeds loaded successfully

## Known Issues

- Dashboard controllers (admin/dashboards, doctor/dashboards, etc.) do not exist yet — Phase 1 will create them
- Blog controllers (blog_posts, blog_search) do not exist yet
- Devise views not customized yet (using defaults)
- Bootstrap CSS needs `rails assets:build` or `bin/dev` to compile

## Next Recommended Task

**Phase 1 — Auth, Users, Roles:**
Create placeholder dashboard controllers and views for admin, doctor, patient, reception, pharmacy, and content_manager roles. Customize Devise registration view to include name field. Add `authenticate_user!` to base dashboard controllers. Add role-based access guards. Verify login -> role-based redirect works end to end. Run `bin/dev` and test all 6 user logins.
