# Handoff

## Last Session Summary

Phases 1–8 complete. Full blog CMS with FriendlyId slugs, rich-text body,
category/tag taxonomy, and a doctor → admin publish workflow. Public blog is
live with category sidebar, related posts, and basic search.

## Files Changed In Phase 8

- `db/migrate/20260628065218_create_blog_categories.rb`
- `db/migrate/20260628065219_create_blog_tags.rb`
- `db/migrate/20260628065221_create_blog_posts.rb`
- `db/migrate/20260628065222_create_blog_post_tags.rb`
- `app/models/blog_category.rb` — FriendlyId slugged
- `app/models/blog_tag.rb` — FriendlyId slugged
- `app/models/blog_post.rb` — FriendlyId, has_rich_text :body, publish!/unpublish!
- `app/models/blog_post_tag.rb` — join model
- `app/models/user.rb` — added has_many :blog_posts (author FK)
- `app/policies/blog_post_policy.rb`
- `app/policies/blog_category_policy.rb`
- `app/policies/blog_tag_policy.rb`
- `app/controllers/blog_posts_controller.rb` — public index/show, category filter
- `app/controllers/blog_search_controller.rb` — basic ILIKE search
- `app/controllers/admin/blog_posts_controller.rb` — full CRUD + publish/unpublish
- `app/controllers/admin/blog_categories_controller.rb` — full CRUD
- `app/controllers/admin/blog_tags_controller.rb` — full CRUD
- `app/controllers/doctor/blog_posts_controller.rb` — write/edit own drafts
- `app/views/blog_posts/index.html.erb` — public card-style index + category sidebar
- `app/views/blog_posts/show.html.erb` — full article with related posts
- `app/views/blog_search/index.html.erb` — search form + results
- `app/views/admin/blog_posts/` — index, show, new, edit, _form
- `app/views/admin/blog_categories/` — index, show, new, edit, _form
- `app/views/admin/blog_tags/` — index, new, edit, _form
- `app/views/doctor/blog_posts/` — index, show, new, edit, _form
- `config/routes.rb` — blog_posts :slug param, category route, admin publish routes
- `db/seeds.rb` — 3 categories, 3 tags, 1 published post

## Commands Run In Phase 8

- `rails db:migrate` (4 blog migrations)
- `rails db:seed`

## Current Working State

- Public `/blog` shows published posts with category sidebar and card layout
- `/blog/:slug` shows full article with Action Text body and related posts
- `/blog/search?q=...` searches title + excerpt with ILIKE (Phase 9 upgrades)
- `/blog/category/:slug` filters by category
- Admin: full CRUD for posts/categories/tags + one-click publish/unpublish
- Doctor: write drafts, info banner tells them admin publishes
- FriendlyId slugs on all three models — `/blog/5-tips-for-healthy-eyes` works

## Known Issues Or Warnings

- Search uses ILIKE (not full-text) — will be upgraded to pg_search in Phase 9
- Blog body content not searched (only title + excerpt) until Phase 9
- Tags index uses inline delete links — a simple table would be cleaner (Phase 14)

## Next Agent Should Do

**Phase 9 — pg_search Full-Text Blog Search:**

1. The `pg_search` gem is already in the Gemfile. Verify it's installed:
   `bundle list | grep pg_search`

2. Add to `app/models/blog_post.rb`:
   ```ruby
   include PgSearch::Model
   pg_search_scope :search_full_text,
     against: { title: 'A', excerpt: 'B' },
     associated_against: {
       blog_category: :name,
       blog_tags: :name
     },
     using: {
       tsearch: { dictionary: 'english', prefix: true },
       trigram: { threshold: 0.1 }
     }
   ```

3. Replace ILIKE search in `BlogSearchController#index` with:
   ```ruby
   BlogPost.published.search_full_text(@query).includes(:author, :blog_category)
   ```

4. Add a pg_search migration for the pg_trgm extension:
   `rails generate migration EnablePgTrgm`
   Body: `execute "CREATE EXTENSION IF NOT EXISTS pg_trgm"`

5. Add a search form to the public blog layout (in blog_posts/index.html.erb
   or a shared partial at the top of the blog section)

6. Mark Phase 9 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

**Phase 10 after Phase 9 — CMS Pages:**
- `Page` model (title, slug, body via Action Text, published boolean)
- `PageSection` model (page, section_key string, content Action Text)
- `SiteSetting` model (key, value, setting_type)
- Admin CRUD for all three
- Public pages rendered at `/:slug` routes

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe
- Do not add AI/RAG
