# Launch checklist

Tick each item with evidence: a file, screenshot, URL or command output. Mark anything that doesn't apply `n/a` with a reason. G4 needs every line done.

## Content
- [ ] No lorem ipsum, placeholder images, "coming soon" or test data anywhere
- [ ] Every page's copy approved by the client (record who and when)
- [ ] Contact details, prices, hours and addresses checked against the brief
- [ ] Every image, font, icon and video licensed for commercial use, and listed in the asset manifest

## Function
- [ ] `site-router`'s route map is complete and current: every link, button and nav item resolves to a real page. No 404s from internal links. Old URLs (redesign) 301 instead of 404.
- [ ] Forms validate, show success and error states, and **deliver**: a test entry was received in the client's inbox or tool
- [ ] Spam protection on forms (honeypot, BotID or rate limit)
- [ ] 404 page designed. Redirects set up from the old site's URLs if this is a redesign.
- [ ] Integrations (booking, payments, CRM, newsletter) tested end to end in test mode

## Quality (playbook §11, measured on the preview)
- [ ] LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1 on mobile (record the numbers)
- [ ] No horizontal overflow at 390, 768, 1440 and 1920. Touch targets ≥ 44 px.
- [ ] Keyboard navigation, visible focus, body contrast ≥ 4.5:1, alt text, a designed reduced-motion version
- [ ] Checked in Safari (WebKit) and Chromium
- [ ] `site-critic` verdict PASS on the final round. Benchmark gap matrix done.

## SEO and sharing
- [ ] Unique title and meta description on every page, and one H1
- [ ] Open Graph image and tags, favicon, app icons
- [ ] sitemap.xml and robots.txt. Production allows indexing; previews are noindex.
- [ ] Structured data where it fits (LocalBusiness, Organization, Product)

## Security and privacy
- [ ] Security headers (CSP, HSTS, X-Content-Type-Options, frame-ancestors)
- [ ] No secrets in the repo or the client bundle. `.env` is git-ignored.
- [ ] Privacy policy if there's any form, analytics or cookie. Cookie consent if there are non-essential cookies. **The client has reviewed both.**
- [ ] Dependency audit is clean, or the exceptions are listed

## Ownership and operations (transfer happens at G5)
- [ ] Transfer steps written for each item: domain (client's name), Vercel project (to the client's team, with env vars), Neon project (to the client's org, if any), analytics, form inbox or CRM, the code repo
- [ ] After the transfer: production checked working from the client's accounts
- [ ] Uptime check and form-delivery check set up in the client's accounts, with alerts to the client. Error monitoring if there's a backend.
- [ ] Rollback plan the client can follow: promote the previous deployment
- [ ] The handover states there's no included maintenance, and later changes are a new job
