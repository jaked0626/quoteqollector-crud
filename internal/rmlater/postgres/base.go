package repository

import (
	"context"
	"fmt"

	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/jaked0626/quoteqollector-crud/internal/postgres"
)

// base repository for postgres repositories. Defines how to handle transactions.
type BaseRepoPostgres struct {
	connPool *pgxpool.Pool
	q        *postgres.Queries
}

func (r *BaseRepoPostgres) execTx(ctx context.Context, fn func(*postgres.Queries) error) error {
	tx, err := r.connPool.Begin(ctx)
	if err != nil {
		return err
	}

	q := postgres.New(tx)
	err = fn(q)
	if err != nil {
		if rbErr := tx.Rollback(ctx); rbErr != nil {
			return fmt.Errorf("transaction error: %v; rollback error: %v", err, rbErr)
		}

		return err
	}

	return tx.Commit(ctx)
}

/* auxiliary conversion functions from rdb models to domain models */
