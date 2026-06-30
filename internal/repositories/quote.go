package repositories

import (
	"context"
	"github.com/google/uuid"
	"github.com/jaked0626/quoteqollector-crud/internal/models"
)

type QuoteRepository interface {
	GetQuoteByQuoteID(ctx context.Context, quoteID uuid.UUID) (*models.Quote, error)
	ListUserQuotes(ctx context.Context, userID uuid.UUID, limit int, offset int) ([]*models.Quote, error)
	ListQuotesByAuthorID(ctx context.Context, authorID uuid.UUID, limit int, offset int) ([]*models.Quote, error)
	ListQuotesByWorkID(ctx context.Context, workID uuid.UUID, limit int, offset int) ([]*models.Quote, error)
	ListUserQuotesChronologically(ctx context.Context, userID uuid.UUID, limit int, offset int) ([]*models.Quote, error)
	ListUserQuotesByAuthorID(ctx context.Context, userID uuid.UUID, authorID uuid.UUID, limit int, offset int) ([]*models.Quote, error)
	ListUserQuotesByWorkID(ctx context.Context, userID uuid.UUID, workID uuid.UUID, limit int, offset int) (*[]models.Quote, error)
}
