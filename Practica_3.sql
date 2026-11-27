-- Ejercicio 1: Películas más populares producidas en Estados Unidos
SELECT m.id,
       m.title,
       m.popularity,
       m.vote_average,
       m.release_date,
       m.production_countries
FROM movies AS m
WHERE m.production_countries LIKE '%United States%'
ORDER BY 3 DESC;

-- Ejercicio 2: Películas de EE. UU. con valoración <= 5, ordenadas por votos
SELECT m.id,
       m.title,
       m.popularity,
       m.vote_average,
       m.vote_count,
       m.production_countries
FROM movies AS m
WHERE m.vote_average <= 5
  AND m.production_countries LIKE '%United States%'
ORDER BY 5 DESC;

-- Ejercicio 3: Películas de Japón estrenadas en horario nocturno (22:00 a 05:00)
SELECT m.id,
       m.title,
       m.popularity,
       m.vote_average,
       DATE(m.release_date) AS fecha,
       TIME(m.release_date) AS hora,
       m.production_countries
FROM movies AS m
WHERE m.production_countries LIKE '%Japan%'
  AND (
      strftime('%H:%M', m.release_date) >= '22:00'
      OR strftime('%H:%M', m.release_date) <= '05:00'
  );

-- Ejercicio 4: Películas de Japón, China, India o Corea ordenadas por país y fecha
SELECT m.id,
       m.title,
       m.release_date,
       m.vote_average,
       m.popularity,
       m.production_countries
FROM movies AS m
WHERE m.production_countries LIKE '%Korea%'
   OR m.production_countries LIKE '%India%'
   OR m.production_countries LIKE '%China%'
   OR m.production_countries LIKE '%Japan%'
ORDER BY 6 ASC, 3 ASC;

-- Ejercicio 5: Título final con COALESCE priorizando original_title y title
SELECT m.production_countries,
       m.original_language,
       m.title,
       COALESCE(
           NULLIF(TRIM(m.original_title), ''),
           NULLIF(TRIM(m.title), ''),
           'Sin título'
       ) AS NombreFinal
FROM movies AS m
ORDER BY m.production_countries ASC;

-- Ejercicio 6: Películas con país o productora relacionados con España
SELECT m.title,
       m.production_countries,
       m.original_language,
       m.homepage,
       m.vote_average
FROM movies AS m
WHERE UPPER(m.production_countries) LIKE '%SPAIN%'
   OR UPPER(m.production_countries) LIKE '%ESPAÑA%'
   OR UPPER(m.production_companies) LIKE '%SPAIN%'
   OR UPPER(m.production_companies) LIKE '%ESPAÑA%';