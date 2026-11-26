# FireReady User Manual — Draft (Appendix G starter)

**Status:** Draft for developer demo only, not validated with actual users or certified for emergencies.

## Student
1. Open the public FireReady homepage.
2. Select a guide only if it is labeled verified by an authorized representative. If the site is not verified, do not use it as emergency instruction.
3. Read the written information and owner-confirmed contacts. If provided, you can print or scan its QR code.
4. If a verified point map is available, use it as a supplementary reference, **never to calculate a safe escape route**. Written and posted instructions take priority.
5. Where supported, select **Listen to guide**; if unavailable, read the text.
6. Open **Knowledge check**, answer three general awareness questions and view the anonymous result.

## Administrator
1. Create your administrator account using the command in README; choose a strong password.
2. Sign in at `/admin/login`.
3. Create a new site record; it is private/unverified by default.
4. Gather approved building instructions and authorized approval offline. Never invent routes, coordinates or contacts.
5. Enter title, text, contacts and optional verified point; tick owner consent confirmation, name verifier and publish only when properly authorized.
6. Check `/b/{code}`, QR link, dated version and the public JSON API. Unverified records must return a warning and API HTTP 409.
7. Review aggregate knowledge check attempts as demo data only, not a research outcome until genuine evaluation has been done.
8. Sign out after use.

## Troubleshooting
- Missing site: 404; check the URL.
- Unverified site: obtain owner permission and check data; do not bypass safeguards.
- Map/audio unavailable: written information remains; check external network and device capabilities.
- Sign-in failed: verify account setup; never share credentials in paper or repo.
- Documentation: README.md, schema.sql, `tests/test_app.py`.

**Add actual UI screenshots, approved local instructions, deployment steps and participant feedback after the group finishes and tests the system.**
