# Accounts Book

A monthly accounts app for three kinds of books:

- **Bank book**: deposits, withdrawals, cheque payments, bank charges, running bank balance
- **Creditors**: bills received, payments made, pending balance owed to each creditor
- **Local expense (petty cash)**: cash received, expenses paid, cash in hand

The home screen shows every account's brought-forward amount, money in and out, and closing or pending balance for the month you pick. Tap an account to open its ledger with date, transaction type, bill or reference number, payment details, amounts and running balance.

Other features:

- **Import Excel**: import .xlsx or .csv files. The app matches columns automatically and shows a preview before importing.
- **Export**: download everything as an Excel file, with a summary sheet and one sheet per account.
- **Install**: works on phone and laptop, and can be added to the home screen like an app.
- **Storage**: data is saved in Supabase.

## Files

| File | What it is |
| --- | --- |
| `index.html` | The app |
| `manifest.webmanifest` | App name, colours and icons, so it can be installed |
| `sw.js` | Service worker: caches the app files so it opens fast; your data always loads live from Supabase |
| `icon-192.png`, `icon-512.png` | App icons |
| `icon-maskable-512.png` | Android adaptive icon (with safe padding) |
| `apple-touch-icon.png` | iPhone / iPad home-screen icon |
| `favicon-32.png` | Browser tab icon |
| `supabase-setup.sql` | Creates the database tables (run once in Supabase) |

## Setup

1. **Database.** In Supabase, open **SQL Editor → New query**, paste the contents of `supabase-setup.sql`, and click **Run**.
2. **Connect.** Your project URL and publishable key go at the top of the script in `index.html`, in `SUPABASE_URL` and `SUPABASE_ANON_KEY`. Never put the secret / service_role key there.
3. **Upload.** Upload all the files to the top level of this repository, then commit.
4. **Publish.** Go to **Settings → Pages → Deploy from a branch**, choose **main** and **/ (root)**, and click **Save**.
5. **Open.** Open `https://<your-username>.github.io/<repo-name>/`.

## Install on your devices

- **Android (Chrome):** open the site, tap **⋮ → Install app** (or **Add to Home screen**).
- **iPhone (Safari):** open the site, tap **Share → Add to Home Screen**.
- **Laptop (Chrome / Edge):** click the install icon in the address bar.

## Updating

When you change `index.html`, open `sw.js` and change `accounts-book-v1` to `accounts-book-v2` (then v3, and so on), and upload both files. Installed apps then pick up the new version the next time they're opened.

## Security note

This version has no login. Anyone who has the web address can view and edit the books, so keep the address private. Click **Export** regularly to keep an Excel backup.
