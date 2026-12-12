-- Tabla de posiciones: estadísticas y puntos por equipo, ordenada con desempate.
WITH resultados AS (
    SELECT local AS equipo, goles_local AS a_favor, goles_visitante AS en_contra FROM partidos WHERE goles_local IS NOT NULL
    UNION ALL
    SELECT visitante AS equipo, goles_visitante AS a_favor, goles_local AS en_contra FROM partidos WHERE goles_local IS NOT NULL
),
equipos AS (
    SELECT local AS equipo FROM partidos
    UNION
    SELECT visitante AS equipo FROM partidos
)
SELECT e.equipo AS equipo,
    COUNT(r.equipo) AS partidos_jugados,
    COALESCE(SUM(r.a_favor > r.en_contra), 0) AS ganados,
    COALESCE(SUM(r.a_favor = r.en_contra), 0) AS empatados,
    COALESCE(SUM(r.a_favor < r.en_contra), 0) AS perdidos,
    COALESCE(SUM(r.a_favor), 0) AS goles_a_favor,
    COALESCE(SUM(r.en_contra), 0) AS goles_en_contra,
    COALESCE(SUM(r.a_favor - r.en_contra), 0) AS diferencia_gol,
    COALESCE(SUM(3 * (r.a_favor > r.en_contra) + (r.a_favor = r.en_contra)), 0) AS puntos
FROM equipos AS e
LEFT JOIN resultados AS r ON r.equipo = e.equipo
GROUP BY e.equipo
ORDER BY puntos DESC, diferencia_gol DESC, goles_a_favor DESC, equipo ASC;
