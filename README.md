# Accounts book

A monthly bank book, creditors ledger and local expense account, with Excel import and export.
It's one page (`index.html`) hosted on GitHub Pages, and your data is saved in Supabase.

## 1. Set up Supabase (about 5 minutes)

1. Go to supabase.com, sign in and click **New project**. Pick a name, a database password and a region close to you.
2. When the project is ready, open **SQL Editor → New query**, paste everything from `supabase-setup.sql` and click **Run**. This creates the `accounts` and `txns` tables and locks them so each user can only see their own data.
3. Open **Project Settings → API** and copy two values:
   - **Project URL** (looks like `https://abcd1234.supabase.co`)
   - **anon public** key (a long string starting with `eyJ...`)
4. Open `index.html`, find these two lines near the bottom, and paste your values in:
   ```js
   const SUPABASE_URL='https://YOUR-PROJECT-ID.supabase.co';
   const SUPABASE_ANON_KEY='YOUR-ANON-PUBLIC-KEY';
   ```
   The anon key is safe to put in a public page because Row Level Security protects the data.
   **Never** paste the `service_role` key here.

## 2. Put it on GitHub Pages

1. On github.com click **New repository**, name it (for example `accounts-book`) and create it.
2. Click **Add file → Upload files**, drag in `index.html` (and this README if you like), then click **Commit changes**.
3. Go to the repository's **Settings → Pages**. Under *Build and deployment* choose **Deploy from a branch**, then branch **main**, folder **/ (root)**, and click **Save**.
4. After a minute or two your site will be live at `https://YOUR-USERNAME.github.io/accounts-book/`.

> If the repository is public, anyone can see the page's code, but not your data. Your data needs your login.

## 3. Connect the two

In Supabase, go to **Authentication → URL Configuration**:
- set **Site URL** to your GitHub Pages address
- add the same address under **Redirect URLs**

That way the confirmation email link takes you back to your site.

## 4. First use

Open your site, enter your email and a password, and click **Create account**. Confirm the email Supabase sends you, then sign in.
Sign in with the same account on your phone and laptop and you'll see the same books.

Optional: once your own account exists, you can turn off **Authentication → Providers → Email → Allow new users to sign up** so nobody else can register.

## Updating later

Edit `index.html` and upload it again (GitHub → the file → pencil icon, or Upload files). Pages redeploys automatically.
