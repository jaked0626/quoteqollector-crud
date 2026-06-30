-- name: GetWorkByID :one
SELECT *
FROM works
WHERE id = sqlc.arg(work_id)
LIMIT 1;