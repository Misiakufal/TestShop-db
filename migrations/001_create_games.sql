CREATE TABLE IF NOT EXISTS games (
    slug text PRIMARY KEY CHECK (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
    title text NOT NULL CHECK (btrim(title) <> ''),
    category text NOT NULL CHECK (btrim(category) <> ''),
    description text NOT NULL,
    cover_url text NOT NULL,
    price_grosze integer NOT NULL CHECK (price_grosze >= 0),
    min_players integer NOT NULL CHECK (min_players >= 1),
    max_players integer NOT NULL CHECK (max_players >= min_players),
    min_age integer NOT NULL CHECK (min_age >= 0),
    min_duration_minutes integer NOT NULL CHECK (min_duration_minutes >= 1),
    max_duration_minutes integer NOT NULL CHECK (max_duration_minutes >= min_duration_minutes),
    stock integer NOT NULL CHECK (stock >= 0),
    catalog_position integer NOT NULL CHECK (catalog_position >= 1)
);
