# Web – config.json

In **config.json** kannst du eintragen:

- **SUPABASE_ANON_KEY** – für Login (Supabase Dashboard → Settings → API → anon public).
- **CHAT_BASE_URL** – Basis-URL eures LLM-Servers (ohne `/chat`).  
  Beispiel: `https://api.heybotti.com` oder `https://eure-domain.de`  
  Der Chat sendet dann POST an `CHAT_BASE_URL/chat`.
- **CHAT_API_KEY** – API-Key für den Chat-Endpunkt (wird als Header `x-api-key` gesendet).  
  Wenn der Server 401 „invalid or missing api key“ meldet, hier den Key eintragen.

Beispiel mit eurem Server:

```json
{
  "SUPABASE_ANON_KEY": "",
  "CHAT_BASE_URL": "https://eure-llm-server-url.de",
  "CHAT_API_KEY": "dein-api-key-fuer-chat"
}
```

Nach Änderung Web-App neu laden (F5).  
Timeouts für den Chat: 15 s Verbindung, 90 s auf Antwort (LLM kann lange brauchen).
