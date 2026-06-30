package postgres

import (
	"context"

	"github.com/google/uuid"
	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/jaked0626/quoteqollector-crud/internal/domain"
)

type QuoteRepository struct {
	*BaseRepository
}

func NewQuoteRepository(connPool *pgxpool.Pool) *QuoteRepository {
	return &QuoteRepository{
		&BaseRepository{
			connPool: connPool,
			q:        New(connPool),
		},
	}
}

func (r QuoteRepository) GetQuoteByQuoteID(ctx context.Context, quoteID uuid.UUID) (*domain.Quote, error) {
	var domainQuote *domain.Quote
	err := r.execTx(ctx, func(q *Queries) error {
		pgQuote, err := r.q.GetQuoteByID(ctx, quoteID)
		if err != nil {
			return err
		}

		domainQuote, err = r.getDomainQuote(ctx, pgQuote)
		if err != nil {
			return err
		}

		return nil
	})

	return domainQuote, err
}
