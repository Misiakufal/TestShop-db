CREATE TABLE IF NOT EXISTS orders (
    request_id uuid PRIMARY KEY,
    order_number bigint GENERATED ALWAYS AS IDENTITY UNIQUE,
    request_fingerprint text NOT NULL,
    email text NOT NULL,
    recipient text NOT NULL,
    street text NOT NULL,
    postal_code text NOT NULL CHECK (postal_code ~ '^[0-9]{2}-[0-9]{3}$'),
    city text NOT NULL,
    items_grosze bigint NOT NULL CHECK (items_grosze >= 0),
    shipping_grosze integer NOT NULL CHECK (shipping_grosze >= 0),
    total_grosze bigint NOT NULL CHECK (total_grosze = items_grosze + shipping_grosze),
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS order_lines (
    request_id uuid NOT NULL REFERENCES orders (request_id),
    game_slug text NOT NULL REFERENCES games (slug),
    title text NOT NULL,
    quantity integer NOT NULL CHECK (quantity >= 1),
    unit_price_grosze integer NOT NULL CHECK (unit_price_grosze >= 0),
    PRIMARY KEY (request_id, game_slug)
);
