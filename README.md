# KAVENZO CO. — Storefront + Admin

Premium responsive Next.js storefront with category filtering, search, sorting, product quick view, customisation fields, design-file selection and WhatsApp click-to-chat ordering. Admin dashboard supports Supabase email/password login, product CRUD, multi-image upload, stock, sizes, colours, featured/new flags and database order status management.

## Run locally
1. Install Node.js 20+.
2. `npm install`
3. Copy `.env.example` to `.env.local` and fill in the Supabase project URL and anon key.
4. In Supabase SQL Editor, run `supabase/schema.sql`.
5. In Supabase Authentication, create the admin user manually. Do not enable public signups.
6. `npm run dev` and open http://localhost:3000.

## Important production setup
- Keep `SUPABASE_SERVICE_ROLE_KEY` server-side only; never prefix it with `NEXT_PUBLIC_`. This starter does not expose it to the browser.
- Add only trusted admin accounts in Supabase Auth. The included authenticated RLS policies are a starter baseline; for a multi-admin production store, replace broad authenticated policies with an `admin_users` allowlist and policies that check membership.
- Set `NEXT_PUBLIC_WHATSAPP_NUMBER=917878970943` (international digits, no + or spaces).
- Replace demo product images and demo products with your real catalogue from `/admin`.
- WhatsApp click-to-chat pre-fills order information. Browsers cannot silently attach a selected local file; customer must attach the selected design manually in WhatsApp. WhatsApp-only orders are not automatically saved to the database. Admin order management displays only rows inserted into `orders`; connect a secure server-side order endpoint/webhook if you need automatic order capture.
- Configure a real Instagram profile URL and business email.
- Replace sample privacy/terms pages and add your real return, shipping, cancellation and custom-print policies before public launch.
- Deploy to Vercel or another Node.js host; add the same environment variables in hosting settings.
- Add rate limiting, CAPTCHA/abuse controls, image validation/size limits and a stricter admin allowlist before production use.

## Product data
Products are loaded from Supabase when configured and at least one active product exists. Otherwise the storefront shows sample products so the design can be previewed immediately.
