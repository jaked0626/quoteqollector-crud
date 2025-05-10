CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE "quotes" (
  "id" uuid PRIMARY KEY NOT NULL DEFAULT (uuid_generate_v4()),
  "body" text,
  "work_id" uuid,
  "op_id" uuid,
  "created_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "authors" (
  "id" uuid PRIMARY KEY NOT NULL DEFAULT (uuid_generate_v4()),
  "name" varchar NOT NULL,
  "birth" date,
  "death" date,
  "description" varchar,
  "profile_uri" varchar,
  "created_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "quote_authors" (
  "id" uuid PRIMARY KEY NOT NULL DEFAULT (uuid_generate_v4()),
  "author_id" uuid,
  "quote_id" uuid,
  "created_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "works" (
  "id" uuid PRIMARY KEY NOT NULL DEFAULT (uuid_generate_v4()),
  "title" varchar NOT NULL,
  "published" date,
  "description" varchar,
  "cover_uri" varchar,
  "created_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "author_works" (
  "id" uuid PRIMARY KEY NOT NULL DEFAULT (uuid_generate_v4()),
  "work_id" uuid,
  "author_id" uuid,
  "created_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "users" (
  "id" uuid PRIMARY KEY NOT NULL DEFAULT (uuid_generate_v4()),
  "name" varchar NOT NULL,
  "birth" date,
  "description" varchar,
  "profile_uri" varchar,
  "author_id" uuid DEFAULT null,
  "created_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "user_quotes" (
  "id" uuid PRIMARY KEY NOT NULL DEFAULT (uuid_generate_v4()),
  "score" int NOT NULL DEFAULT 0,
  "quote_id" uuid,
  "user_id" uuid,
  "created_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "writings" (
  "id" uuid PRIMARY KEY NOT NULL DEFAULT (uuid_generate_v4()),
  "body" text,
  "op_id" uuid,
  "created_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "quote_writings" (
  "id" uuid PRIMARY KEY NOT NULL DEFAULT (uuid_generate_v4()),
  "quote_id" uuid,
  "writing_id" uuid,
  "created_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "user_writings" (
  "id" uuid PRIMARY KEY NOT NULL DEFAULT (uuid_generate_v4()),
  "score" int NOT NULL DEFAULT 0,
  "user_id" uuid,
  "writing_id" uuid,
  "created_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

COMMENT ON COLUMN "user_quotes"."score" IS 'add score to represent ordinality of preference for quotes.';

COMMENT ON COLUMN "user_writings"."score" IS 'add score to represent ordinality of preference for writings';

ALTER TABLE "quotes" ADD FOREIGN KEY ("work_id") REFERENCES "works" ("id");

ALTER TABLE "quotes" ADD FOREIGN KEY ("op_id") REFERENCES "users" ("id");

ALTER TABLE "quote_authors" ADD FOREIGN KEY ("author_id") REFERENCES "authors" ("id");

ALTER TABLE "quote_authors" ADD FOREIGN KEY ("quote_id") REFERENCES "quotes" ("id");

ALTER TABLE "author_works" ADD FOREIGN KEY ("work_id") REFERENCES "works" ("id");

ALTER TABLE "author_works" ADD FOREIGN KEY ("author_id") REFERENCES "authors" ("id");

ALTER TABLE "users" ADD FOREIGN KEY ("author_id") REFERENCES "authors" ("id");

ALTER TABLE "user_quotes" ADD FOREIGN KEY ("quote_id") REFERENCES "quotes" ("id");

ALTER TABLE "user_quotes" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "writings" ADD FOREIGN KEY ("op_id") REFERENCES "users" ("id");

ALTER TABLE "quote_writings" ADD FOREIGN KEY ("quote_id") REFERENCES "quotes" ("id");

ALTER TABLE "quote_writings" ADD FOREIGN KEY ("writing_id") REFERENCES "writings" ("id");

ALTER TABLE "user_writings" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id");

ALTER TABLE "user_writings" ADD FOREIGN KEY ("writing_id") REFERENCES "writings" ("id");
