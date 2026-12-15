-- Raise the community image limit only. The shared bucket and file limit are 20 MiB.
alter table public.community_assets
  drop constraint community_assets_check1,
  add constraint community_assets_media_check check (
    (kind='image' and media_type in ('image/jpeg','image/png','image/webp') and size_bytes<=13631488 and object_path ~ '\.(jpg|jpeg|png|webp)$')
    or (kind='file' and media_type in ('application/pdf','application/vnd.openxmlformats-officedocument.wordprocessingml.document','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet','application/vnd.openxmlformats-officedocument.presentationml.presentation','text/plain','application/zip') and object_path ~ '\.(pdf|docx|xlsx|pptx|txt|zip)$')
  );
