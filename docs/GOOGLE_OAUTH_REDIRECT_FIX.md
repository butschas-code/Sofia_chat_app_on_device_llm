# Fix: "Back to login before entering password" (Google redirect)

If you get to the Google sign-in page (email field) but are sent back to the app’s login screen **before** entering your password, the OAuth **redirect URI** is almost certainly wrong or missing in Google Cloud.

## What’s going wrong

1. You tap "Login with Google" → browser goes to Google.
2. You enter your email (and maybe tap Next).
3. Instead of the password screen, you’re sent straight back to the app and see the login screen again.

That usually means Google (or Firebase) is redirecting back with an error (e.g. `redirect_uri_mismatch`). The app then loads with **no signed-in user**, so it shows the login screen again.

## Fix: Redirect URI in Google Cloud Console

Firebase Auth (web) uses this **exact** redirect URI for the Google sign-in flow:

```text
https://heybotti.firebaseapp.com/__/auth/handler
```

If your Firebase project ID is different, replace `heybotti` with your project ID.

### Steps

1. Open **Google Cloud Console**: [console.cloud.google.com](https://console.cloud.google.com).
2. Select the **same project** that your Firebase project uses (e.g. "heybotti").
3. Go to **APIs & Services** → **Credentials**.
4. Under **OAuth 2.0 Client IDs**, open the client of type **Web application** that Firebase uses for the web app (often named like "Web client (auto created by Google Service)" or your app name).
5. In **Authorized redirect URIs**, ensure this line is present **exactly** (no trailing slash, correct project ID):
   - `https://heybotti.firebaseapp.com/__/auth/handler`
6. Click **Save**.

### Also check Firebase

- **Firebase Console** → **Authentication** → **Settings** → **Authorized domains**
  - Ensure your web app’s domain is listed, e.g. **`heybotti.web.app`** (and any custom domain you use).

## After changing the redirect URI

1. Wait a minute for the change to apply.
2. Clear the site’s data for `heybotti.web.app` (or use a private window).
3. Open the app again and try "Login with Google" once more. You should get to the **password** step and then back into the app, logged in.

## If the app shows an error screen

If the app shows a red error screen after you’re sent back, the message may include a code like:

- **`auth/redirect-uri-mismatch`** or **`redirect_uri_mismatch`**  
  → Add or fix the redirect URI in Google Cloud as above.
- **`auth/unauthorized-domain`**  
  → Add your domain (e.g. `heybotti.web.app`) in Firebase **Authorized domains**.

Use the exact redirect URI and domain from this doc; small differences (http vs https, slash, typo) will keep the flow broken.
