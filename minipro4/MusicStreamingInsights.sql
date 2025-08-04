CREATE TABLE artists (
    artist_id INT PRIMARY KEY,
    artist_name VARCHAR(100)
);

CREATE TABLE songs (
    song_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    artist_id INT,
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE listeners (
    listener_id INT PRIMARY KEY,
    listener_name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE plays (
    play_id INT PRIMARY KEY,
    song_id INT,
    listener_id INT,
    play_duration INT, -- in seconds
    play_date DATE,
    FOREIGN KEY (song_id) REFERENCES songs(song_id),
    FOREIGN KEY (listener_id) REFERENCES listeners(listener_id)
);
SELECT 
    s.song_id,
    s.title,
    COUNT(p.play_id) AS total_plays
FROM songs s
LEFT JOIN plays p ON s.song_id = p.song_id
GROUP BY s.song_id, s.title;
SELECT 
    s.genre,
    AVG(p.play_duration) AS avg_play_duration
FROM songs s
JOIN plays p ON s.song_id = p.song_id
GROUP BY s.genre;
SELECT 
    a.artist_id,
    a.artist_name,
    COUNT(p.play_id) AS total_song_plays
FROM artists a
JOIN songs s ON a.artist_id = s.artist_id
JOIN plays p ON s.song_id = p.song_id
GROUP BY a.artist_id, a.artist_name
HAVING COUNT(p.play_id) > 1000;
SELECT 
    s.title,
    p.listener_id,
    p.play_duration,
    p.play_date
FROM songs s
JOIN plays p ON s.song_id = p.song_id;
SELECT 
    l.listener_name,
    p.song_id,
    p.play_date
FROM listeners l
RIGHT JOIN plays p ON l.listener_id = p.listener_id;
SELECT 
    l1.listener_name AS listener_1,
    l2.listener_name AS listener_2,
    s1.genre
FROM plays p1
JOIN songs s1 ON p1.song_id = s1.song_id
JOIN plays p2 ON s1.genre = (SELECT genre FROM songs WHERE song_id = p2.song_id)
JOIN listeners l1 ON p1.listener_id = l1.listener_id
JOIN listeners l2 ON p2.listener_id = l2.listener_id
WHERE l1.listener_id < l2.listener_id
  AND s1.genre = (SELECT genre FROM songs WHERE song_id = p2.song_id);
SELECT 
    l1.listener_name AS listener_1,
    l2.listener_name AS listener_2,
    s1.genre
FROM plays p1
JOIN songs s1 ON p1.song_id = s1.song_id
JOIN plays p2 ON p1.listener_id <> p2.listener_id
JOIN songs s2 ON p2.song_id = s2.song_id AND s1.genre = s2.genre
JOIN listeners l1 ON p1.listener_id = l1.listener_id
JOIN listeners l2 ON p2.listener_id = l2.listener_id
WHERE l1.listener_id < l2.listener_id
GROUP BY l1.listener_name, l2.listener_name, s1.genre;
