# FireReady online deployment – student demo instructions

This package uses the *same FireReady app code* as the tested source ZIP. It adds only
`render.yaml`, `bootstrap_admin.py`, this guide, and `.python-version`.
It is prepared for hosting, but no public URL exists until the group deploys it.

## A. Prepare GitHub (do not upload the ZIP as a single file)
1. Extract this ZIP to a new folder on your Windows PC.
2. On GitHub, create a new repository for FireReady, e.g. `fireready-ite18`.
3. Choose **Add file > Upload files**, and upload the EXTRACTED file contents,
   including the `static`, `templates`, and `tests` folders. The repo must contain
   `app.py`, `render.yaml`, `requirements.txt`, and `bootstrap_admin.py` at its top level.
4. Never commit `.env`, `fireready.sqlite3`, private research data, or credentials.

## B. Deploy using Render Blueprint
1. Go to https://dashboard.render.com/ and sign in.
2. Select **New > Blueprint** (or **New > Blueprint Instance**, if labels changed).
3. Connect GitHub, choose the FireReady repository, and confirm `render.yaml`.
4. Render should prompt you for the secret `FIREREADY_ADMIN_PASSWORD`.
   Set a NEW, UNIQUE password of 12+ characters; do not put it in GitHub or the group chat.
   Render generates the session secret separately. Use the free plan specified by the YAML.
5. Deploy. Open the URL Render assigns (typically `https://...onrender.com`).
6. Check `/health`, `/knowledge-check`, `/admin/login`; ask your groupmate to open the
   link in an incognito browser/phone. Test admin privately.

## Important limitations
- **Free Render is only a demo, not persistent production hosting.** Free services
  sleep after about 15 minutes of inactivity, and the local SQLite database resets
  when the service sleeps, restarts, or is redeployed. Quiz attempts and admin-created
  building drafts can disappear. The URL remains assigned to your service, but on
  first visit it might take up to about a minute to start.
- If you need reliable stored data, choose a paid service with a persistent disk
  (`FIREREADY_DB` should then point to its mounted path), or adapt to a persistent
  external database. The existing application uses SQLite and does NOT support
  PostgreSQL without further code changes.
- Only use **fictional, clearly labeled test boarding houses** on the public demo.
  Do not post real evacuation instructions, participants' details, contacts or
  signed consent forms without separate authorized verification and approval.
- Keep admin credentials private; don't distribute them to all students.
- The group should verify this public deployment in a browser; local pass results
  do not prove that the hosted copy is already live.
- This URL is for an educational prototype, not a certified emergency service.

## If you don't use Blueprint
Render Web Service manual configuration:
- Root directory: repository root (leave blank if files uploaded at repo root)
- Runtime: Python; Build: `pip install -r requirements.txt`
- Start: `python bootstrap_admin.py && uvicorn app:app --host 0.0.0.0 --port $PORT`
- Environment: `PYTHON_VERSION=3.12.11`, `FIREREADY_PRODUCTION=1`,
  `FIREREADY_SESSION_SECRET` as a newly generated private random secret,
  `FIREREADY_ADMIN_USERNAME=admin`, `FIREREADY_ADMIN_PASSWORD` private and 12+ chars.

Official sources:
- https://render.com/docs/deploy-fastapi
- https://render.com/docs/blueprint-spec
- https://render.com/docs/free
