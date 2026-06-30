package repository

import "context"

type QuoteRepo interface {
	GetQuoteByQuoteID(ctx context.Context, quoteID string)
}
