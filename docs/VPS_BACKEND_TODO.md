# VPS backend – todo list for the Heybotti chat

This list is for whoever runs the VPS where the LLM lives. The Flutter app will call this backend for the in-app chat.

---

## 1. Expose one HTTP endpoint for chat

- **Method:** `POST`
- **Path:** `/chat` (or tell the app team the path you use so they can change it in the app)
- **Content-Type:** `application/json`

---

## 2. Request body the app sends

The app sends JSON like this (full conversation history each time):

```json
{
  "messages": [
    { "role": "user", "content": "Hello" },
    { "role": "assistant", "content": "Hi! How can I help?" },
    { "role": "user", "content": "What's 2+2?" }
  ]
}
```

- Your backend **must** accept this body.
- You can either:
  - Use the full `messages` array for context (recommended), or
  - Ignore history and use only the last message (e.g. `messages[messages.length - 1].content`) to call the LLM.

---

## 3. Response body the app expects

Respond with JSON that contains the assistant’s reply in **one** of these fields (the app checks in this order):

- `reply`, or  
- `message`, or  
- `content`, or  
- `text`

**Example:**

```json
{
  "reply": "2+2 is 4."
}
```

or

```json
{
  "message": "2+2 is 4."
}
```

One of these keys must be present and be a string. The app will show that string in the chat.

---

## 4. Port and firewall

- Run your HTTP server on a fixed port (e.g. `3000`).
- Open that port in the VPS firewall so the internet can reach it.
- The app will call: `http://YOUR_VPS_IP:PORT/chat` (the app team will set YOUR_VPS_IP and PORT).

---

## 5. (Optional but recommended) HTTPS

- If you use **HTTPS** (e.g. with a domain and SSL), the app can call `https://your-domain.com:443/chat` (or omit `:443`).
- Then no extra “allow HTTP” settings are needed in the app.
- If you stay on **HTTP**, the app team must enable “allow HTTP” in the iOS app; HTTPS avoids that.

---

## 6. (Optional) Brotli

- The app sends `Accept-Encoding: gzip, deflate, br`.
- If your server can respond with Brotli (`br`), responses will be smaller; if not, plain JSON or gzip is fine.

---

## Checklist for you (VPS owner)

| # | Task |
|---|------|
| 1 | Implement `POST /chat` that accepts JSON with a `messages` array (see above). |
| 2 | Call your LLM with the conversation (full history or last message only). |
| 3 | Return JSON with the assistant reply in one of: `reply`, `message`, `content`, `text`. |
| 4 | Open the server port in the VPS firewall. |
| 5 | Send the app team: **(1) base URL** (e.g. `http://1.2.3.4:3000` or `https://api.example.com`) and **(2) path** if not `/chat`. |

Once that’s done, the app team will set the base URL (and path if needed) in the app and the chat will work.
