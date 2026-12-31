CREATE TABLE IF NOT EXISTS cricket_players (
    player_id INTEGER PRIMARY KEY,
    player_name TEXT NOT NULL,
    country TEXT NOT NULL,
    player_role TEXT CHECK (
        player_role IN (
            'Batter',
            'Bowler',
            'All-Rounder',
            'Wicketkeeper'
        )
    ),
    matches INTEGER DEFAULT 0 CHECK (matches >= 0),
    runs INTEGER DEFAULT 0 CHECK (runs >= 0),
    wickets INTEGER DEFAULT 0 CHECK (wickets >= 0),
    batting_average REAL,
    bowling_average REAL
);

PRAGMA table_info(cricket_players);