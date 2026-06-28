# Vision Clinic EHR

A full-featured Electronic Health Record (EHR) system and clinic website built with Ruby on Rails. Includes patient management, doctor workflow, prescriptions, invoices, a public CMS, and a blog.

> **Built by [Zaid Saeed](https://github.com/zaid-4)**

---

## Features

### Public Website
- Home page with services, doctors, stats, and blog posts
- Dynamic **Services** pages (admin-managed, with images and rich text)
- **CMS Pages** (About Us, Contact, etc.) with cover images
- **Blog** with categories, tags, search, and rich text editor
- Responsive design via Bootstrap 5

### Clinical Workflow
- **Appointments** — book, confirm, check-in, start, complete, cancel, no-show
- **Prescriptions** — doctor writes Rx with line items per medicine; walk-in support
- **Invoices** — line items with medicine selection, discount, status (draft → issued → paid)
- **Patient Records** — doctor-authored notes with Action Text
- **Pharmacy Queue** — pharmacist views and dispenses prescriptions
- **Payments** — recorded against invoices

### Administration
- Multi-role access: `super_admin`, `admin`, `doctor`, `receptionist`, `pharmacist`, `patient`, `content_manager`
- Admin dashboard with counts
- Manage users, doctors, patients, medicines, appointments, invoices
- Full CMS: pages, blog posts, categories, site settings
- Dynamic services management (add/edit/delete with images)
- Audit log powered by PaperTrail

---

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Ruby 3.4.7 |
| Framework | Rails 8.0.3 |
| Database | PostgreSQL 17 |
| Frontend | ERB + Bootstrap 5 + Hotwire (Turbo + Stimulus) |
| Auth | Devise (with lockable) |
| Authorization | Pundit |
| File uploads | Active Storage (disk in dev, S3-compatible in prod) |
| Rich text | Action Text (Trix) |
| Email | Action Mailer (letter_opener in dev, SMTP in prod) |
| Pagination | Pagy 9 |
| Slugs | FriendlyId |
| Audit trail | PaperTrail |
| Search | pg_search |

---

## Local Setup

```bash
# 1. Clone
git clone https://github.com/zaid-4/vision_clinic.git
cd vision_clinic

# 2. Install dependencies
bundle install

# 3. Set up database
rails db:create db:migrate db:seed

# 4. Build CSS (Bootstrap via Dart Sass)
rails assets:build

# 5. Start the server
bin/dev          # runs Rails + CSS watcher together
```

Visit: **http://localhost:3000**

---

## Default Accounts (development)

All passwords: **`Password1!`**

| Role | Email |
|---|---|
| Super Admin | superadmin@visionclinic.com |
| Admin | admin@visionclinic.com |
| Doctor | doctor@visionclinic.com |
| Receptionist | reception@visionclinic.com |
| Pharmacist | pharmacy@visionclinic.com |
| Content Manager | content@visionclinic.com |
| Patient | patient@visionclinic.com |
| Patient 2 | patient2@visionclinic.com |
| Patient 3 | patient3@visionclinic.com |

---

## Environment Variables

### Email (required in production)

```bash
SMTP_ADDRESS=smtp.gmail.com
SMTP_PORT=587
SMTP_DOMAIN=yourdomain.com
SMTP_USERNAME=your@email.com
SMTP_PASSWORD=your_app_password
SMTP_AUTHENTICATION=plain
SMTP_ENABLE_STARTTLS_AUTO=true
DEFAULT_FROM_EMAIL=noreply@yourdomain.com
APP_HOST=yourdomain.com
```

### File Storage (optional — defaults to local disk)

To use S3-compatible storage (Backblaze B2, Cloudflare R2, AWS S3, DigitalOcean Spaces):

```bash
S3_ACCESS_KEY_ID=...
S3_SECRET_ACCESS_KEY=...
S3_REGION=us-east-1
S3_BUCKET=your-bucket-name
S3_ENDPOINT=https://...        # for non-AWS providers
S3_FORCE_PATH_STYLE=false
```

Then change `config.active_storage.service` to `:amazon` in `config/environments/production.rb`.

### Rails

```bash
RAILS_MASTER_KEY=...           # from config/master.key
SECRET_KEY_BASE=...            # auto-derived if master key is set
DATABASE_URL=postgres://...    # full Postgres connection string
```

---

## Deployment (Free — Render.com)

Render is the recommended free deployment platform. It provides:
- Free web service (Ruby/Rails supported natively)
- Free PostgreSQL database (1 GB)
- Free persistent disk for Active Storage uploads
- Auto-deploy from GitHub on every push
- CLI deployment via `render` CLI

### Step 1 — Push to GitHub

```bash
git remote add origin https://github.com/zaid-4/vision_clinic.git
git push -u origin main
```

### Step 2 — Create a Render account

Go to [render.com](https://render.com) and sign up (free). Connect your GitHub account.

### Step 3 — Deploy via Render CLI

```bash
# Install Render CLI
brew install render

# Login
render login

# Deploy (reads render.yaml if present, or prompts)
render deploy
```

### Step 4 — Set environment variables on Render

In the Render dashboard → your service → **Environment**, add:

| Key | Value |
|---|---|
| `RAILS_ENV` | `production` |
| `RAILS_MASTER_KEY` | (content of `config/master.key`) |
| `DATABASE_URL` | (auto-set by Render if you link a Render Postgres) |
| `SMTP_ADDRESS` | your SMTP server |
| `SMTP_USERNAME` | your email |
| `SMTP_PASSWORD` | your app password |

### Step 5 — Run migrations

In the Render dashboard → your service → **Shell**:

```bash
rails db:migrate db:seed
```

### Alternative: Railway.app

[Railway](https://railway.app) is another free option with a similar flow — connect GitHub, add Postgres plugin, set env vars, deploy.

---

## Should the repo be public or private?

**Recommendation: Private**, at least initially.

- The repo contains `config/credentials.yml.enc`. Although it's encrypted and safe to commit, the master key (`config/master.key`) must **never** be committed (it's in `.gitignore`).
- Patient data and medical records are sensitive — even if no real data is in the repo, keeping it private is good practice.
- You can make it public later once you've audited for any hardcoded secrets.

If you make it public, verify:
```bash
git log --all --full-history -- config/master.key   # should be empty
grep -r "password\|secret\|key" config/ --include="*.rb" | grep -v "encrypted\|#"
```

---

## Database Commands

```bash
rails db:create          # create dev + test DBs
rails db:migrate         # run pending migrations
rails db:seed            # load seed data (medicines, services, pages, users)
rails db:reset           # drop → create → migrate → seed
```

---

## Project Structure

```
app/
  controllers/
    admin/          # Admin namespace (users, appointments, invoices, services, pages...)
    doctor/         # Doctor namespace (appointments, patients, prescriptions)
    patient/        # Patient namespace (appointments, records, prescriptions, invoices)
    reception/      # Reception namespace (appointments, patients, invoices)
    pharmacy/       # Pharmacy namespace (prescriptions, medicines)
  models/           # AR models (User, PatientProfile, Appointment, Prescription, Invoice...)
  views/            # ERB templates per namespace
  javascript/
    controllers/    # Stimulus controllers (select_search, invoice_item, etc.)
  policies/         # Pundit policies per model
db/
  migrate/          # All migrations
  seeds.rb          # Full seed data
```
