# MAVENIA Social Website — Quick Deploy Guide (Free Hosting)

This package contains your complete **MAVENIA Social Website** using your exact approved MAVENIA logo, Dual Theme (**Premium Dark** & **Premium Light**), and direct **Production Supabase** connection (`qlmdlvwkzpnebsohwkui.supabase.co`).

## Step 1 — Run the SQL Migration in Supabase (1 minute)
1. Open your **Supabase Dashboard** → **SQL Editor** → **New query**.
2. Open `supabase_social_migration.sql`, copy all of it, paste into the editor, and click **Run**.
   - This safely adds `social_posts`, `social_post_likes`, `social_post_comments`, and `social_stories` with Row-Level Security.
   - It does **not** touch or alter any existing Android MAVENIA tables.

## Step 2 — Host Online for Free (Choose Either Option)

### Option A: Netlify Drop (Fastest — 10 seconds, no coding needed)
1. Unzip `MAVENIA-Web-Deploy.zip` on your laptop/phone.
2. Go to **https://app.netlify.com/drop**
3. Drag & drop the unzipped folder onto the page.
4. You immediately get a live HTTPS URL (e.g. `https://mavenia-social.netlify.app`) that you can share with friends!

### Option B: Vercel (Free custom subdomain `mavenia.vercel.app`)
1. Go to **https://vercel.com** → **Add New Project** (or drag/import via GitHub).
2. Upload the unzipped folder and click **Deploy**.

## Step 3 — Allow Your New Website URL in Supabase Auth
1. In **Supabase Dashboard** → **Authentication** → **URL Configuration**:
2. Add your new live URL (e.g. `https://your-site.netlify.app/**`) under **Redirect URLs**.
3. Now open your website, click **Sign in with Email OTP**, enter the same email you use in the MAVENIA Android app, and start posting!
