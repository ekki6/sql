-- try exercise at end of ch 08

CREATE TABLE albums (
    album_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    catalog_code text,
    title text NOT NULL,
    artist text NOT NULL,
    release_date date,
    genre text,
    description text,
    CONSTRAINT album_unique UNIQUE (title, artist, release_date)
);

CREATE TABLE songs (
    song_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title text NOT NULL,
    composers text,
    album_id bigint REFERENCES albums (album_id)
);
