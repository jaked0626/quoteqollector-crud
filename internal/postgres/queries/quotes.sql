-- name: GetQuoteByID :one
SELECT *
FROM quotes
WHERE id = sqlc.arg(quote_id)
LIMIT 1;

-- name: ListRecentQuotes :many
SELECT * 
FROM quotes
ORDER BY created_at DESC
LIMIT $1
OFFSET $2;

-- name: CreateQuote :exec
INSERT INTO quotes (
  body,
  work_id,
  op_id
) VALUES (
  sqlc.arg(quote_body),
  sqlc.narg(work_id),
  sqlc.narg(user_id)
);

-- name: ListUserPostedQuotes :many
SELECT *
FROM quotes 
WHERE op_id = sqlc.arg(user_id);

-- name: ListUserSavedQuotes :many
SELECT * 
FROM quotes
WHERE
  quotes.id IN (
    SELECT user_quotes.quote_id 
    FROM user_quotes
    WHERE user_quotes.user_id = sqlc.arg(user_id)
  )
LIMIT 50;
