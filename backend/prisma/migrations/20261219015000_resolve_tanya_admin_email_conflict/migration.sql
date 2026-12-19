-- The requested Gmail address already belongs to Tanya's older non-admin account.
-- Swap the two account emails so the existing administrator keeps its password,
-- role, verification, and profile while gaining the requested login address.
DO $$
DECLARE
  admin_user_id UUID;
  conflicting_user_id UUID;
BEGIN
  SELECT "id" INTO admin_user_id
  FROM "users"
  WHERE LOWER("email") = 'tanya@cogocity.com'
    AND "role" = 'admin'
    AND "deleted_at" IS NULL
  LIMIT 1;

  SELECT "id" INTO conflicting_user_id
  FROM "users"
  WHERE LOWER("email") = 'tanya.lipovich@gmail.com'
    AND "id" IS DISTINCT FROM admin_user_id
  LIMIT 1;

  IF admin_user_id IS NOT NULL THEN
    IF conflicting_user_id IS NOT NULL THEN
      UPDATE "users"
      SET "email" = 'tanya.lipovich+cogocity-swap-' || conflicting_user_id::TEXT || '@gmail.invalid',
          "updated_at" = CURRENT_TIMESTAMP
      WHERE "id" = conflicting_user_id;
    END IF;

    UPDATE "users"
    SET "email" = 'tanya.lipovich@gmail.com',
        "updated_at" = CURRENT_TIMESTAMP
    WHERE "id" = admin_user_id;

    IF conflicting_user_id IS NOT NULL THEN
      UPDATE "users"
      SET "email" = 'tanya@cogocity.com',
          "updated_at" = CURRENT_TIMESTAMP
      WHERE "id" = conflicting_user_id;
    END IF;
  END IF;
END $$;
