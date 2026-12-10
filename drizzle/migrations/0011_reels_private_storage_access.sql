CREATE POLICY "Members upload their own reels media" ON storage.objects
FOR INSERT TO authenticated
WITH CHECK (bucket_id = 'reels' AND (storage.foldername(name))[1] = (SELECT auth.uid())::text);

CREATE POLICY "Owners and public reels can read reels media" ON storage.objects
FOR SELECT TO public
USING (
  bucket_id = 'reels'
  AND (
    (storage.foldername(name))[1] = (SELECT auth.uid())::text
    OR EXISTS (
      SELECT 1
      FROM public.talent_reels AS r
      WHERE r.media_path = name
        AND r.is_public = true
    )
  )
);

CREATE POLICY "Members update their own reels media" ON storage.objects
FOR UPDATE TO authenticated
USING (bucket_id = 'reels' AND (storage.foldername(name))[1] = (SELECT auth.uid())::text)
WITH CHECK (bucket_id = 'reels' AND (storage.foldername(name))[1] = (SELECT auth.uid())::text);

CREATE POLICY "Members delete their own reels media" ON storage.objects
FOR DELETE TO authenticated
USING (bucket_id = 'reels' AND (storage.foldername(name))[1] = (SELECT auth.uid())::text);