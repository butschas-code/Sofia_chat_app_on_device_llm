# Publish Heybotti as a web app

Share the app with partners by hosting it on the web. Follow these steps.

---

## 1. Build the web app

From the project root:

```bash
flutter pub get
flutter build web
```

Output goes to **`build/web/`**. That folder contains the full static site (HTML, JS, assets).

---

## 2. Choose where to host it

### Option A: Firebase Hosting (recommended if you already use Firebase)

1. Install Firebase CLI:  
   `npm install -g firebase-tools`
2. Log in:  
   `firebase login`
3. In the project root:  
   `firebase init hosting`
   - Choose “Use an existing project” and select your Firebase project.
   - Set **public directory** to: `build/web`
   - Single-page app: **Yes**
   - Don’t overwrite `index.html` if asked.
4. After every web build, deploy:
   ```bash
   flutter build web
   firebase deploy
   ```
5. Your app will be at:  
   `https://<project-id>.web.app`  
   Share this URL with partners.

---

### Option B: Vercel (free, simple)

1. Create an account at [vercel.com](https://vercel.com).
2. Install Vercel CLI:  
   `npm i -g vercel`
3. Build and deploy from project root:
   ```bash
   flutter build web
   cd build/web
   vercel
   ```
   Follow the prompts (defaults are fine).
4. Share the URL Vercel gives you (e.g. `https://heybotti-xxx.vercel.app`).

---

### Option C: Netlify (free, simple)

1. Create an account at [netlify.com](https://netlify.com).
2. Either:
   - **Drag & drop:** run `flutter build web`, then drag the **`build/web`** folder into [app.netlify.com/drop](https://app.netlify.com/drop), or
   - **CLI:**  
     `npm i -g netlify-cli` → `cd build/web` → `netlify deploy --prod`
3. Share the generated URL.

---

### Option D: Your Contabo VPS

If your colleague can serve static files from the same server (or another one):

1. Run `flutter build web`.
2. Upload the **contents** of `build/web/` to a folder on the server (e.g. `/var/www/heybotti`).
3. Configure the web server (Nginx/Apache) so that the site is served from that folder and that **all routes** fall back to `index.html` (single-page app).
4. Use the server’s URL (e.g. `https://app.yourdomain.com`) and share it.

---

## 3. CORS: allow your web app’s domain on the VPS

The chat calls **http://vmd189964.contaboserver.net:3000/chat**. Browsers block such requests if the VPS does not allow your web app’s origin.

Your colleague must add **CORS headers** on the VPS for your web app URL, for example:

- **Allow origin:** the exact URL where the app is hosted, e.g.  
  `https://your-project.web.app`  
  or  
  `https://heybotti-xxx.vercel.app`
- Or allow any for testing:  
  `Access-Control-Allow-Origin: *`  
  (only for testing; restrict to your real URL in production.)

Without this, the chat will fail in the browser with a CORS error.

---

## 4. Share the link with partners

Send your partners the final URL (e.g. `https://your-project.web.app`). They open it in a browser; no install needed. They can use “Add to Home Screen” on mobile for an app-like shortcut.

---

## Quick checklist

| Step | Action |
|------|--------|
| 1 | Run `flutter build web`. |
| 2 | Pick a host (Firebase / Vercel / Netlify / Contabo) and deploy the `build/web` folder. |
| 3 | Ask your colleague to allow your web app URL in CORS on the VPS (e.g. `/chat` endpoint). |
| 4 | Share the published URL with partners. |

---

## Troubleshooting: “Login with Google” on iPhone (web app)

If you see a short loading spinner and then nothing:

1. **Firebase Console → Authentication → Settings → Authorized domains**  
   Add **`heybotti.web.app`** (and your custom domain if you use one). Without this, redirect back from Google can fail.

2. **Firebase Console → Authentication → Sign-in method**  
   Ensure **Google** is enabled.

3. **Redeploy** after code changes: `flutter build web` then deploy.

4. If a **red SnackBar** appears with an error after tapping login, that message is the reason (e.g. config or blocked redirect).
