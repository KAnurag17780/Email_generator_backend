# AI Email Reply Generator

**Live demo:** [Open the Email Reply Generator](https://email-generator-frontend-xi.vercel.app/)

An AI-assisted email drafting app. The React and Vite frontend sends email text and a selected tone to a Spring Boot API. The backend asks Google Gemini to draft a reply and returns the generated text to the frontend.

## Features

- Generate a reply from pasted email text.
- Choose Professional, Casual, Friendly, or None for the tone.
- Try sample emails, edit the draft, regenerate it, and copy it.
- Use the same generation feature through a REST API.

## Repositories and architecture

- **Backend:** [Email_generator_backend](https://github.com/KAnurag17780/Email_generator_backend) — Java 21 and Spring Boot REST API.
- **Frontend:** [Email_generator_frontend](https://github.com/KAnurag17780/Email_generator_frontend) — React and Vite single-page app.
- **Live frontend:** [email-generator-frontend-xi.vercel.app](https://email-generator-frontend-xi.vercel.app/)

```text
Browser (React + Vite)
        │ POST /api/email/generate
        ▼
Spring Boot API ── request ──► Gemini API
        ▲                         │
        └──── generated reply ────┘
```

The browser calls the Spring Boot backend. The Gemini API key stays on the backend and must not be added to frontend configuration.

## Tech stack

- **Backend:** Java 21, Spring Boot 3.5, Spring Web, Spring WebFlux `WebClient`, Jackson, Lombok, Maven
- **Frontend:** React 18, Vite 7, JavaScript, Axios, CSS
- **AI:** Google Gemini API; the backend defaults to `gemini-3.5-flash-lite`
- **Hosting:** Vercel frontend and Vercel Container Runtime backend

## Run locally

### Backend

From the backend repository root, set the Gemini configuration in PowerShell and start Spring Boot:

```powershell
$env:GEMINI_API_URL = "https://generativelanguage.googleapis.com"
$env:GEMINI_API_KEY = "your-gemini-api-key"
$env:GEMINI_API_MODEL = "gemini-3.5-flash-lite"
.\mvnw.cmd spring-boot:run
```

The API listens on `http://localhost:8080` by default.

### Frontend

In a second terminal, open the frontend repository and run:

```powershell
cd path\to\EmailGenerator\email_generator
npm ci
$env:VITE_API_BASE_URL = "http://localhost:8080"
npm run dev
```

Open the Vite URL shown in the terminal, usually `http://localhost:5173`.

## API

### Generate a reply

```http
POST /api/email/generate
Content-Type: application/json
```

Request body:

```json
{
  "emailContent": "Can we schedule a meeting tomorrow?",
  "tone": "professional"
}
```

The response body is the generated reply as plain text, for example:

```text
Thank you for reaching out. I would be happy to schedule a meeting tomorrow. Please let me know what time works best for you.
```

The deployed backend endpoint is:

```text
https://emailgeneratorbackend.vercel.app/api/email/generate
```

The backend root URL has no page, so a 404 at `/` is expected.

## Deployment

The frontend and backend are separate Vercel projects.

### Frontend

- Connect the frontend repository and deploy the `deploy/render-setup` branch.
- Use the Vite preset, build command `npm run build`, and output directory `dist`.
- Set `VITE_API_BASE_URL` to `https://emailgeneratorbackend.vercel.app` for Production and Preview. This URL is public browser configuration, so store it as **Config**, not Secret.
- Redeploy after changing this variable; Vite embeds it at build time.

### Backend

- Deploy the `vercel-container` branch of the backend repository, which contains the root Dockerfile.
- Set `GEMINI_API_KEY` as a backend Secret.
- Set `CORS_ALLOWED_ORIGINS` to `https://email-generator-frontend-xi.vercel.app`.
- The Docker image listens on port 80 by default and supports a runtime `PORT` value.

See [ProjectSummary.md](ProjectSummary.md) for the fuller component and deployment summary.

## Scope note

The supplied project description also mentions a Chrome Extension for Gmail. No extension manifest or extension source was present in the backend or frontend directories checked for these docs, so Gmail integration is not listed as an implemented feature here.
