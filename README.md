# Yeat 2026: vot

Vot pentru cea mai bună piesă lansată și cel mai bun leak și outfit din 2026. Site static, fără linkuri către fișiere.

## Voturi comune (Supabase, plan gratuit)
1. Creează un proiect pe supabase.com.
2. SQL Editor: rulează `supabase.sql`.
3. Authentication → Sign In / Providers: activează **Anonymous sign-ins**.
4. Project Settings → API: pune URL-ul și cheia `publishable` (`sb_publishable_...`) în `CFG` din `index.html`.
   Nu pune niciodată cheia `secret` (`sb_secret_...`) sau `service_role`.

Fără acești pași, site-ul merge în mod demo (voturi doar pe dispozitivul tău).

## GitHub Pages
Settings → Pages → Deploy from a branch → `main`, `/ (root)`.

## Limită
Cine șterge datele browserului sau folosește alt dispozitiv poate vota din nou.

Pozele albumelor sunt în `covers/`: `adl.jpg`, `cocoon.jpg`, `luh.jpg`, `fit.jpg`, `fit-white.jpg`.
