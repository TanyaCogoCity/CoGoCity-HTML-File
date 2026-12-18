-- Move Tanya's existing administrator login to her requested email address.
-- The password hash, role, status, and verification fields are intentionally unchanged.
UPDATE "users" AS target_user
SET "email" = 'tanya.lipovich@gmail.com',
    "updated_at" = CURRENT_TIMESTAMP
WHERE LOWER(target_user."email") = 'tanya@cogocity.com'
  AND target_user."role" = 'admin'
  AND target_user."deleted_at" IS NULL
  AND NOT EXISTS (
    SELECT 1
    FROM "users" AS existing_user
    WHERE LOWER(existing_user."email") = 'tanya.lipovich@gmail.com'
      AND existing_user."id" <> target_user."id"
  );
