package postgres

import (
	"context"
	"fmt"

	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/jaked0626/quoteqollector-crud/internal/domain"
)

// base repository for postgres repositories. Defines how to handle transactions.
type BaseRepository struct {
	connPool *pgxpool.Pool
	q        *Queries
}

func (r *BaseRepository) execTx(ctx context.Context, fn func(*Queries) error) error {
	tx, err := r.connPool.Begin(ctx)
	if err != nil {
		return err
	}

	q := New(tx)
	err = fn(q)
	if err != nil {
		if rbErr := tx.Rollback(ctx); rbErr != nil {
			return fmt.Errorf("transaction error: %v; rollback error: %v", err, rbErr)
		}

		return err
	}

	return tx.Commit(ctx)
}

/* auxiliary conversion functions from rdb models to domain models. Define here because we reuse these across repositories */

func (r QuoteRepository) getDomainQuote(ctx context.Context, pgQuote Quote) (*domain.Quote, error) {
	var domainQuote *domain.Quote

	err := r.execTx(ctx, func(q *Queries) error {
		authors, err := r.q.GetAuthorsByIDs(ctx, authorID)
		if err != nil {
			return err
		}

		domainQuote, err = r.getDomainQuote(ctx, pgQuote)
		if err != nil {
			return err
		}

		return nil
	})

}

func (r BaseRepoPostgres) getDomainPostDetail(ctx context.Context, rdbPost postgres.Post) (*domain.PostDetail, error) {
	domainPlace, err := r.getDomainPlace(ctx, rdbPost)
	if err != nil {
		return nil, err
	}

	domainPostImages, err := r.getDomainPostImages(ctx, rdbPost)
	if err != nil {
		return nil, err
	}

	domainPostLikes, err := r.getDomainPostLikes(ctx, rdbPost)
	if err != nil {
		return nil, err
	}

	domainPostDetail := &domain.PostDetail{
		ID:         rdbPost.ID.String(),
		UserID:     rdbPost.UserID.UUID.String(),
		Place:      *domainPlace,
		Text:       utils.DerefOrEmpty(rdbPost.Text),
		LikesCount: int(utils.DerefOrEmpty(rdbPost.LikeCount)),
		PostImages: domainPostImages,
		Likes:      domainPostLikes,
		CreatedAt:  rdbPost.CreatedAt,
		UpdatedAt:  rdbPost.UpdatedAt,
	}

	return domainPostDetail, err
}
