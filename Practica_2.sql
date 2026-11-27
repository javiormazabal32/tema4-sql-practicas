-- Ejercicio 1: Películas estrenadas cuyos ingresos no superaron el presupuesto
SELECT m.title AS nombre,
       m.revenue AS beneficios,
       m.budget AS presupuesto
FROM movies AS m
WHERE m.status = 'Released'
  AND m.budget >= m.revenue;

-- Ejercicio 2: Películas de la saga Terminator (insensible a mayúsculas)
SELECT m.title, m.release_date
FROM movies AS m
WHERE UPPER(m.title) LIKE '%TERMINATOR%';

-- Ejercicio 3: Películas con duración superior a 2 horas (120 min)
SELECT m.title, m.runtime, m.vote_average
FROM movies AS m
WHERE m.runtime > 120;

-- Ejercicio 4: Películas que todavía no se han estrenado
SELECT m.title, m.status, m.budget
FROM movies AS m
WHERE m.status NOT IN ('Released');

-- Ejercicio 5: Películas bien valoradas (>7) con "god" en el resumen
SELECT m.title, m.vote_average, m.overview
FROM movies AS m
WHERE UPPER(m.overview) LIKE '%GOD%'
  AND m.vote_average > 7;

-- Ejercicio 6: Más de 1000 votos y valoración promedio no superior a 5
SELECT m.title, m.vote_count, m.vote_average, m.release_date
FROM movies AS m
WHERE m.vote_average <= 5
  AND m.vote_count > 1000;

-- Ejercicio 7: Popularidad superior a 100 y temática de aliens en el resumen
SELECT m.title, m.popularity, m.release_date, m.vote_average
FROM movies AS m
WHERE UPPER(m.overview) LIKE '%ALIEN%'
  AND m.popularity > 100;

-- Ejercicio 8: Películas estrenadas antes del 01/01/1980
SELECT m.title, m.vote_average, m.release_date
FROM movies AS m
WHERE DATE(m.release_date) < '1980-01-01';

-- Ejercicio 9: Películas cuyo tagline supera los 100 caracteres
SELECT m.title,
       LENGTH(m.tagline) AS longitud_tagline,
       m.popularity,
       m.tagline
FROM movies AS m
WHERE m.tagline IS NOT NULL
  AND LENGTH(m.tagline) > 100;

-- Ejercicio 10: Películas de 1 hora o menos, excluyendo runtime = 0
SELECT m.title, m.release_date, m.runtime, m.vote_average
FROM movies AS m
WHERE m.runtime BETWEEN 1 AND 60;