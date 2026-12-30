-- Seed data for every preview of this app (strategy 2: the initdb hook).
--
-- postgres's official image runs every *.sql file in
-- /docker-entrypoint-initdb.d exactly once, on first boot with an empty
-- data directory. Each preview has its own fresh volume, so each preview
-- runs this once — seeded, isolated, no coordination needed.

CREATE TABLE products (
    id    serial PRIMARY KEY,
    name  text        NOT NULL,
    price numeric(10, 2) NOT NULL
);

-- A few recognizable rows (what a tester actually looks at)…
INSERT INTO products (name, price) VALUES
    ('Preview Widget',   19.99),
    ('Port Adapter',      9.50),
    ('Compose Manual',   42.00);

-- …and bulk rows so lists/pagination behave like production
-- (generate_series: Postgres's built-in "give me N rows" faucet).
INSERT INTO products (name, price)
SELECT 'Catalog item ' || n, (n % 90) + 10
FROM generate_series(1, 1000) AS n;
