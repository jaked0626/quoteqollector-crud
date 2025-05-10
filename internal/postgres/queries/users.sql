-- name: GetUserByID :one
SELECT *
FROM users
WHERE id = sqlc.arg(user_id)
LIMIT 1;

-- name: CreateUser :exec
INSERT INTO users (
  name,
  birth,
  description,
  profile_uri,
  author_id
) VALUES (
  sqlc.arg(name),
  sqlc.narg(birth_date),
  sqlc.narg(description),
  sqlc.narg(profile_image_uri),
  sqlc.narg(author_id)
);

-- name: UpdateUser :exec
UPDATE users
SET
  name = COALESCE(sqlc.narg(name), name),
  birth = COALESCE(sqlc.narg(birth_date), birth),
  description = COALESCE(sqlc.narg(description), description),
  profile_uri = COALESCE(sqlc.narg(profile_image_uri), profile_uri),
  author_id = COALESCE(sqlc.narg(author_id), author_id)
WHERE id = sqlc.arg(user_id);
