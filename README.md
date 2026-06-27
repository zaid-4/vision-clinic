# Vision Clinic

A Ruby on Rails monolith for clinic management + public CMS.

## Tech Stack

- **Ruby** 3.4.7 / **Rails** 8.0.3
- **PostgreSQL** 17
- **ERB** views
- **Bootstrap** 5 (via cssbundling-rails)
- **Hotwire** (Turbo + Stimulus)
- **Devise** — authentication
- **Pundit** — authorization
- **Active Storage** — file uploads (local disk, S3-compatible config ready)
- **Action Text** — rich text (Trix editor)
- **Action Mailer** — email (letter_opener in dev, SMTP in prod)
- **pg_search** — full-text search
- **Pagy** — pagination
- **FriendlyId** — SEO-friendly slugs
- **PaperTrail** — audit trail

## Setup

```bash
git clone <repo>
cd vision_clinic
bundle install
rails db:create db:migrate db:seed
yarn install          # if JS deps changed
rails assets:build    # build Bootstrap CSS
```

## Running the App

```bash
bin/dev              # starts Rails + CSS watcher together (recommended)
# OR
rails server         # Rails only
```

Visit: http://localhost:3000

## Sample Accounts

All development passwords: **Password1!**

| Role            | Email                         |
|-----------------|-------------------------------|
| Admin           | admin@visionclinic.com        |
| Doctor          | doctor@visionclinic.com       |
| Patient         | patient@visionclinic.com      |
| Receptionist    | reception@visionclinic.com    |
| Pharmacist      | pharmacy@visionclinic.com     |
| Content Manager | content@visionclinic.com      |

## Database Commands

```bash
rails db:create          # create databases
rails db:migrate         # run pending migrations
rails db:seed            # load seed data
rails db:reset           # drop, create, migrate, seed
```

## Email Setup

**Development:** Uses `letter_opener` — emails open automatically in your browser.

**Production:** Set these environment variables (works with Gmail, Resend, Brevo, or any SMTP provider):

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

## File Upload / Storage

**Development:** Active Storage uses local disk (`storage/` folder).

**Production:** To enable S3-compatible storage, set these ENV vars and change `config.active_storage.service` to `:amazon` in `production.rb`:

```bash
S3_ACCESS_KEY_ID=...
S3_SECRET_ACCESS_KEY=...
S3_REGION=us-east-1
S3_BUCKET=your-bucket-name
S3_ENDPOINT=https://...      # optional, for non-AWS (Spaces, R2, etc.)
S3_FORCE_PATH_STYLE=false    # set true for MinIO
```

## Current Limitations

- No online payments (offline/manual only)
- No AI/semantic search (pg_search only)
- No React or SPA frontend
- Specific model PaperTrail auditing added in Phase 13

## Phases

See [PROJECT_STATUS.md](PROJECT_STATUS.md) for current progress.
