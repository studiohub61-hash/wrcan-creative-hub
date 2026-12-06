# Plan: large Talent Reels and installable WRCAN

## What will change

- Add a 500MB video upload path for `.mp4`, `.mov`, and `.webm`, preserving existing photo uploads. Send raw video files directly to Cloud storage, show upload progress, and save the playback URL with each reel.
- Add a `reels` storage bucket with a 500MB file limit and owner-restricted uploads/deletes. Public viewing is enabled only if the workspace allows public buckets; anonymous uploads remain disabled to prevent abuse.
- Update the existing install manifest to WRCAN branding and green/cream install colors. Reuse the app's existing offline worker, add install metadata through the TanStack root, and replace the old install notice with a compact header button plus native Android/Desktop prompt and iOS Share → Add to Home Screen instructions.

## Technical approach

- Use resumable direct-to-storage uploads so progress is visible without base64 conversion or local storage.
- Add a nullable video URL field to the existing reels records; preserve existing media paths and photo behavior.
- Use the current root route for document metadata because this TanStack project has no `index.html` or `src/main.tsx`.
- Test the 500MB limit and allowed video formats, then verify the reels page and install experience in the running app.

## Security boundary

Uploads and deletes will require sign-in and be limited to the uploader's own folder. The requested anonymous insert policy is intentionally excluded because it would allow unrestricted 500MB uploads.