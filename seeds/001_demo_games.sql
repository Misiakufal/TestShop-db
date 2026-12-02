INSERT INTO games (
    slug, title, category, description, cover_url, price_grosze, min_players,
    max_players, min_age, min_duration_minutes, max_duration_minutes, stock, catalog_position
)
VALUES
    (
        'szlak-polnocy', 'Szlak Północy', 'Strategiczne',
        'Poprowadź wyprawę przez górskie przełęcze. Wybieraj szlaki, planuj zapasy i zdecyduj, kiedy zaryzykować krótszą drogę.',
        '/covers/szlak-polnocy.jpg', 11900, 2, 4, 10, 45, 60, 8, 1
    ),
    (
        'zielnik', 'Zielnik', 'Rodzinne',
        'Zbieraj rośliny i układaj z nich własny zielnik. Każda pora roku otwiera nowe możliwości.',
        '/covers/zielnik.jpg', 7900, 1, 4, 8, 25, 35, 15, 2
    )
ON CONFLICT (slug) DO NOTHING;
