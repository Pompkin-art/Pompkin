# Pompkin — art portfolio

A responsive, plain HTML/CSS/JavaScript website. No npm install, build command, or framework needed. The artwork bundled here is illustrative placeholder art cropped from the approved concept, not your actual portfolio. Replace it and the text-only brand with your own assets. The site contains example shared listings, not real offers or verified prices. No fabricated reviews are included.

## 1. Publish on GitHub Pages

1. Extract the ZIP. Create a new GitHub repository (e.g. `pompkin`).
2. Upload **the contents** of this folder, including `index.html`, `style.css`, `app.js`, `seed.js`, `config.js`, `assets/`, `.nojekyll`, and optionally this README and setup.sql, into the repository root. Do not upload the ZIP itself. If hidden files are not included, create an empty `.nojekyll` file using GitHub's Add file button.
3. Open **Settings → Pages → Build and deployment**. Select **Deploy from a branch**, select `main` and `/ (root)`, then Save.
4. Open the website URL shown in Pages settings. The relative asset paths work for a repository site like `https://YOURNAME.github.io/pompkin/`.

GitHub Pages is static hosting; it does not run a database or a private login server. Check GitHub Pages' usage limits and terms if using the site for commercial sales. This package is a portfolio and inquiry/listing site, not a checkout/payment processor.

## 2. Connect your real admin dashboard (Supabase)

Without this step, the Admin button opens a clearly labeled local preview dashboard. It does NOT publish changes to other devices. Never treat the local preview as a protected dashboard.

1. Create a project at https://supabase.com/dashboard. In the SQL Editor, paste and run `setup.sql` (all the executable lines).
2. In **Authentication → Users**, create your admin account with your email and a strong password. Confirm the user if prompted. Disable public sign-ups under Authentication settings (no visitor sign-ups are needed).
3. Back in the SQL Editor, run the following separately, substituting your exact account email:

```sql
insert into public.pompkin_admins(user_id)
select id from auth.users where email='YOUR_EMAIL'
on conflict do nothing;
```

4. From the project's Connect dialog or API settings, copy the project URL (e.g. `https://abcxyz.supabase.co`) and the **publishable** key (or legacy `anon` key). In GitHub edit `config.js` to look like:

```js
window.POMPKIN_CONFIG = {
  url: 'https://YOUR_PROJECT_REF.supabase.co',
  key: 'YOUR_PUBLIC_PUBLISHABLE_KEY'
};
```

Never add a `service_role`, `sb_secret_...` key, database password, or admin password to GitHub. The browser key is intentionally public; access control is enforced by database Row Level Security and the admin allowlist. Use a dedicated Supabase project; don't reuse a project with broad storage or database policies.

5. Commit the change. After Pages redeploys, open the site and click Admin. Sign in with the account you created. Your first save initializes live content; then changes are persisted to Supabase and visible to everyone on refresh. A second browser can confirm publication. If the project is unavailable, the public page displays a sample-content warning; admin writes fail rather than claiming success.

## 3. Manage the website

- **Site settings**: replace your logo, hero, the three square homepage tiles, title, page text, and commission inquiry link.
- **Custom / Premade**: add works, upload or replace artwork, set optional PHP prices and links, edit or delete.
- **Shared**: upload 3:4 artwork, set DOP, current/total sharers, amount per sharer in PHP, and Ongoing or Done. Clicking artwork opens a full-image preview. Done is a manually selected status, not automatic when slots fill.
- **Terms & Conditions**: add, edit, or delete policy sections. Replace all placeholder policies before publishing real offers.
- **Reviews**: manually publish genuine client reviews, ratings, dates and optional 3:4 images; visitors scroll down the page (no carousel).
- **Socials**: add platform name, handle/description, and link.

Uploads support PNG, JPEG, WebP, GIF, up to 5 MB in live mode (1 MB per file in local preview; browser storage capacity is limited). Uploads are publicly accessible: do not upload sensitive, private or unreleased client artwork without permission. Replacing/deleting a listing does not automatically delete its uploaded file; remove unused files through Supabase Storage after confirming no listings reference them. This avoids breaking reused images. Changes are saved on explicit Save; login lasts for the current page session, and a full reload or expiration requires signing in again. Concurrent edits are checked by version. A conflict requires reloading before editing again. No automatic checkout, payments, or visitor-submitted reviews are included.

## 4. Test locally

From the project directory run `python -m http.server 8000` and visit http://localhost:8000. Admin opens local preview until configured. To reset preview, clear this site's local storage. Preview changes do not migrate to Supabase automatically; add real content after setup.

## 5. Security and deployment checklist

- Use a strong unique admin password and disable public account registration.
- Confirm a signed-out visitor can read content but cannot modify it; test a second non-allowlisted account, too.
- Publish only artwork and reviews you have permission to show. Replace placeholder dates, prices, terms, and artwork.
- Confirm all external links and test a real upload, edit, delete, and second-device refresh.
- Back up your database content and media periodically. Check Supabase and GitHub plan limits before launch.

References: https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site and https://supabase.com/docs/guides/api/securing-your-api and https://supabase.com/docs/guides/storage/security/access-control.
