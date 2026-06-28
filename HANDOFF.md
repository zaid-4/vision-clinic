# Handoff

## Last Session Summary

Phases 1–10 complete. CMS pages and site settings are live. The public home
page now loads real clinic settings from SiteSetting, shows recent blog posts,
and links to published CMS pages. Seeds produce 8 settings + 3 pages.

## Files Changed In Phase 10

- `db/migrate/*_create_pages.rb` + `*_create_site_settings.rb`
- `app/models/page.rb` — FriendlyId, Action Text body, published scope
- `app/models/site_setting.rb` — key/value store, DEFAULTS, class helpers
- `app/policies/page_policy.rb` / `app/policies/site_setting_policy.rb`
- `app/controllers/pages_controller.rb` — public show with slug
- `app/controllers/admin/pages_controller.rb` — full CRUD
- `app/controllers/admin/site_settings_controller.rb` — single-resource show/update
- `app/views/admin/pages/` — index, show, new, edit, _form
- `app/views/admin/site_settings/show.html.erb`
- `app/views/pages/show.html.erb`
- `app/controllers/home_controller.rb` — loads @settings, @recent_posts, @pages
- `app/views/home/index.html.erb` — hero, info bar, page cards, blog teasers
- `db/seeds.rb` — site settings + 3 CMS pages appended
- `config/routes.rb` — public pages route + admin resource :site_settings

## Commands Run In Phase 10

- `rails db:migrate` (CreatePages, CreateSiteSettings)
- `rails db:seed` (8 settings + 3 pages created)

## Current Working State

- `/pages/about-us`, `/pages/services`, `/pages/contact` render via FriendlyId
- Admin at `/admin/pages` — full CRUD with Trix body editor
- Admin at `/admin/site_settings` — grouped settings form, saved with PATCH
- Home page uses SiteSettings for clinic name, tagline, contact strip
- Blog search, prescriptions, invoices, patient records all remain stable

## Next Agent Should Do

**Phase 11 — Active Storage Uploads & Action Text Polish:**

1. **Blog post cover image:**
   - Add `has_one_attached :cover_image` to `BlogPost`
   - Add `cover_image` to `Admin::BlogPostsController#blog_post_params`
   - Show cover image in `app/views/blog_posts/index.html.erb` (card top)
   - Show cover image in `app/views/blog_posts/show.html.erb` (hero)
   - Add file input to `app/views/admin/blog_posts/_form.html.erb`

2. **Doctor profile image UI:**
   - Model already has `has_one_attached :profile_image` (Phase 3)
   - Verify admin `DoctorProfile` form has `<%= f.file_field :profile_image %>`
   - Show image in `app/views/admin/doctor_profiles/show.html.erb` and doctor dashboard

3. **Action Text polish:**
   - Ensure `trix-content` CSS is applied everywhere rich text is rendered
   - Check blog post body displays embedded images correctly (Action Text default)

4. Mark Phase 11 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe
- Do not add AI/RAG
- Email setup docs are Phase 12
- PaperTrail audit is Phase 13
- Pagy pagination is Phase 14
