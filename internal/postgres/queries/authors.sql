-- name: GetAuthorByID :one
SELECT * 
FROM authors
WHERE id = sqlc.arg(author_id)
LIMIT 1;

-- name: ListAuthorsByIDs :many
SELECT *
FROM authors
WHERE id = ANY(sqlc.arg(author_ids)::uuid[]);


