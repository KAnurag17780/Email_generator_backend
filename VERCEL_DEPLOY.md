# Deploy this Spring Boot API to Vercel

This branch packages the Spring Boot service as a Docker image for Vercel's Container Runtime.

1. Push the `vercel-container` branch to GitHub.
2. Import the repository in Vercel and select the `vercel-container` branch.
3. In the backend Vercel project, add these environment variables for Production (and Preview if needed), then redeploy:
   - `GEMINI_API_KEY`: a newly created Gemini API key. Do not commit it in `application.properties`.
   - `CORS_ALLOWED_ORIGINS`: `https://email-generator-frontend-xi.vercel.app`. Use only the origin, with no path or trailing slash. For more than one origin, separate the origins with commas. For local Vite development, use `http://localhost:5173`.
   - `GEMINI_API_MODEL` is optional; the default is `gemini-3.5-flash-lite`.
4. Set the backend root directory to the repository root. `vercel.json` explicitly selects the Container preset, and Vercel builds the root `Dockerfile` and routes requests to the container on port 80.
5. In the already-deployed Vite frontend project, set `VITE_API_BASE_URL` to the backend deployment origin, for example `https://your-backend.vercel.app` (no trailing slash), then redeploy the frontend. It calls `${VITE_API_BASE_URL}/api/email/generate`.
6. Set the backend project's `CORS_ALLOWED_ORIGINS` to `https://email-generator-frontend-xi.vercel.app` and redeploy the backend. If you use preview deployments, add their exact origin too, or use a carefully scoped Vercel preview domain pattern.
7. Call `POST https://<your-backend-domain>/api/email/generate` with JSON such as:

   ```json
   {
     "emailContent": "Hi, could you send the project update?",
     "tone": "friendly"
   }
   ```

For a local image build, run `docker build -t email-writer .` from this directory. The container listens on port 80 by default; set `PORT` if you need a different port.
