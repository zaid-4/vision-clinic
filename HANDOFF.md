# Handoff

## Last Session Summary

Phases 1–9 complete. pg_search full-text search is now live on the blog using
tsearch (English dictionary + prefix) combined with trigram fallback. Category
names and tag names are included in the search index.

## Files Changed In Phase 9

- `db/migrate/20260628072603_enable_pg_trgm.rb` — pg_trgm + unaccent extensions
- `app/models/blog_post.rb` — added PgSearch::Model + pg_search_scope
- `app/controllers/blog_search_controller.rb` — replaced ILIKE with search_full_text
- `app/views/blog_posts/index.html.erb` — added search form at top

## Commands Run In Phase 9

- `rails db:migrate` (EnablePgTrgm)

## Current Working State

- `/blog/search?q=eye` now uses PostgreSQL full-text search (tsearch + trigram)
- Searches across: title (weight A), excerpt (weight B), category name, tag names
- Public blog index has a search bar that submits to /blog/search
- All prior phases remain stable

## Next Agent Should Do

**Phase 10 — Public CMS Pages:**

1. Generate migrations:
   - `rails generate migration CreatePages title:string slug:string published:boolean`
   - `rails generate migration CreateSiteSettings key:string value:text setting_type:string`

2. Models:
   - `Page`: FriendlyId on :title, has_rich_text :body, validates :title presence,
     scope :published → where(published: true)
   - `SiteSetting`: validates :key uniqueness, class method `.get(key)` returns value,
     `.set(key, value)` upserts

3. Policies:
   - `PagePolicy`: public can read published; admin/content_manager can CRUD
   - `SiteSettingPolicy`: admin/content_manager only

4. Controllers:
   - `Admin::PagesController` — full CRUD
   - `Admin::SiteSettingsController` — index (edit all as one form), update
   - Public `PagesController` — show at `/pages/:slug`

5. Routes:
   - `resources :pages, only: [:show], param: :slug` (public)
   - `resources :pages` + `resources :site_settings` inside admin namespace

6. Views:
   - Admin pages: index (table), show, new/edit with Trix body
   - Admin site settings: single-page form (key → label, value → text input)
   - Public page show: full-width content card

7. Seed default data:
   - SiteSettings: clinic_name, tagline, address, phone, email
   - Pages: "About Us", "Services", "Contact"

8. Update home page (`HomeController#index`) to load SiteSettings for display

9. Mark Phase 10 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe
- Do not add AI/RAG
- Active Storage image polish is Phase 11
- Email setup docs are Phase 12
- PaperTrail audit is Phase 13
- Pagy pagination is Phase 14
