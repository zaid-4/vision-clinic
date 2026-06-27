# Handoff

## Last Session Summary

Phases 1–7 complete. Full offline billing cycle: reception creates draft invoices
with nested line items, issues them to patients, records manual payments (cash/card/etc.).
Invoice auto-marks paid when fully covered. Patients view their own invoices/payments.

## Files Changed In Phase 7

- `db/migrate/20260627214457_create_invoices.rb`
- `db/migrate/20260627214458_create_invoice_items.rb`
- `db/migrate/20260627214459_create_payments.rb`
- `app/models/invoice.rb` — 4-status enum, nested items, auto-compute, helpers
- `app/models/invoice_item.rb` — unit_price_rupees virtual attr (×100 cents)
- `app/models/payment.rb` — 4-method enum, after_create marks invoice paid
- `app/models/patient_profile.rb` — added has_many :invoices
- `app/policies/invoice_policy.rb` — issue? guard, role-based scope
- `app/policies/payment_policy.rb`
- `app/controllers/reception/invoices_controller.rb` — full CRUD + issue
- `app/controllers/reception/payments_controller.rb` — new/create (Rs→cents)
- `app/controllers/admin/invoices_controller.rb` — index/show/destroy
- `app/controllers/admin/payments_controller.rb` — index/show
- `app/controllers/patient/invoices_controller.rb` — read-only
- `app/controllers/patient/payments_controller.rb` — read-only
- `app/views/reception/invoices/` — index, show, new, edit, _form, _invoice_item_fields
- `app/views/reception/payments/new.html.erb`
- `app/views/admin/invoices/` — index, show
- `app/views/admin/payments/` — index, show
- `app/views/patient/invoices/` — index, show
- `app/views/patient/payments/` — index, show
- `app/views/shared/_invoice_detail.html.erb`
- `config/routes.rb` — reception invoices :issue member, admin invoices restricted

## Commands Run In Phase 7

- `rails db:migrate` (CreateInvoices, CreateInvoiceItems, CreatePayments)

## Current Working State

- Reception: create draft invoices with line items → issue → record payments
- Invoice auto-sets status to paid when amount_paid >= total
- Patient: view own issued/paid invoices and payment history
- Admin: view all invoices and payments, delete drafts
- Money stored as integer cents; form uses rupees with ×100 conversion
- Shared `_invoice_detail` partial shows line items + payment history

## Known Issues Or Warnings

- No print/PDF for invoices (Phase 14 polish)
- InvoiceItem unit_price_cents label in admin shows paisa — use reception for creation
- No summary totals on admin index (add in Phase 14)

## Next Agent Should Do

**Phase 8 — Blog / CMS Posts:**

1. Generate migrations:
   - `rails generate migration CreateBlogCategories name:string slug:string`
   - `rails generate migration CreateBlogTags name:string slug:string`
   - `rails generate migration CreateBlogPosts title:string slug:string author_id:bigint blog_category_id:references status:integer published_at:datetime`
   - `rails generate migration CreateBlogPostTags blog_post_id:references blog_tag_id:references`

2. Add FriendlyId to BlogCategory, BlogTag, BlogPost (gem already in Gemfile):
   - `extend FriendlyId; friendly_id :name, use: :slugged` for category/tag
   - `friendly_id :title, use: :slugged` for post

3. Models:
   - `BlogCategory`: name, slug, has_many :blog_posts
   - `BlogTag`: name, slug, has_many :blog_post_tags → :blog_posts through
   - `BlogPost`: title, slug, author(User), blog_category, status enum (draft:0/published:1),
     published_at, `has_rich_text :body`, has_many blog_post_tags → tags through
   - `BlogPostTag`: belongs_to blog_post, belongs_to blog_tag

4. Policies:
   - `BlogPostPolicy`: author or admin can create/edit; admin can publish; public can read published

5. Controllers:
   - `BlogPostsController` (public, no auth) — index (published only), show
   - `Admin::BlogPostsController` — full CRUD + publish/unpublish actions
   - `Admin::BlogCategoriesController` — full CRUD
   - `Admin::BlogTagsController` — full CRUD
   - `Doctor::BlogPostsController` — new/create/edit (own) — status: draft only
   - Any `content_manager` role goes through admin namespace (already redirected there)

6. Public blog views: card-style index, full-width show with Trix content

7. Run `rails db:migrate`

8. Mark Phase 8 `[x]` in PROJECT_STATUS.md and update HANDOFF.md

## Do Not Do Yet

- Do not add React
- Do not add tests
- Do not add Stripe
- Do not add AI/RAG
- Do not add pg_search yet (Phase 9)
- Do not add CMS pages yet (Phase 10)
