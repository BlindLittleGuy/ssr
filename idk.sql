CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

create TABLE bilmerker (
    id SERIAL PRIMARY KEY,
    merke VARCHAR(100)
);

INSERT INTO bilmerker (merke) VALUES
    ('skoda'),
    ('volvo'),
    ('audi');

INSERT INTO users (name) VALUES
    ('Joe Biden'),
    ('Donald Trump'),
    ('Kamala Harris');

SELECT * FROM users;

-- Filmer og skuespillere
CREATE TABLE filmer (
    id SERIAL PRIMARY KEY,
    tittel VARCHAR(100) NOT NULL
);

CREATE TABLE skuespillere (
    id SERIAL PRIMARY KEY,
    navn VARCHAR(100) NOT NULL
);

-- koblingstabel som viser hvilke skuespillere som spiller i hvilke filmer
CREATE TABLE skuespiller_i_film (
    skuespiller_id INTEGER REFERENCES skuespillere(id),
    film_id INTEGER REFERENCES filmer(id),
    PRIMARY KEY (skuespiller_id, film_id)
);

INSERT INTO filmer (tittel) VALUES
    ('The Matrix'),
    ('The Matrix Reloaded'),
    ('The Matrix Revolutions');

INSERT INTO skuespillere (navn) VALUES
    ('Keanu Reeves'),
    ('Laurence Fishburne'),
    ('Carrie-Anne Moss');

INSERT INTO skuespiller_i_film (skuespiller_id, film_id) VALUES
    (1, 1),
    (2, 1),
    (3, 1),
    (1, 2),
    (2, 2),
    (3, 3);

-- eksempelspørring som slår sammen tabellene
SELECT s.navn AS skuespiller, f.tittel AS film
FROM skuespillere s
JOIN skuespiller_i_film sif ON s.id = sif.skuespiller_id
JOIN filmer f ON f.id = sif.film_id;
