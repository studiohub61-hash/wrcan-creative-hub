# Talent Reels and Install Update

## Scope
- Add a private `reels` storage bucket for raw MP4, MOV, and WebM uploads up to 500MB, with visible progress and signed playback links.
- Keep photo uploads, the existing Reels experience, and attendance behavior intact.
- Add a compact install control to the shared top bar, with native Android/desktop install and iOS Add to Home Screen guidance.
- Refresh the existing WRCAN install name, icons, and green-and-cream metadata while reusing the current offline worker.

## Technical details
- Use resumable, authenticated uploads and owner-folder storage policies; store object paths in the existing `talent_reels.media_path` field.
- Keep the bucket private because public buckets are blocked for this project; do not introduce a second service worker.
- Verify upload limits, access rules, install prompt states, and existing Reel display behavior.
