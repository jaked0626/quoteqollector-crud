package domain

import (
	"time"

	"github.com/google/uuid"
)

type Quote struct {
	ID uuid.UUID

	// value objects
	Body        *string
	WorkTitle   *string
	AuthorNames []string
	UserName    *string

	// aggregate references
	WorkID    uuid.UUID
	AuthorIDs []uuid.UUID
	UserID    uuid.UUID

	CreatedAt *time.Time
}
