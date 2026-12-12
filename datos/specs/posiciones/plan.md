# Plan: Tabla de posiciones

**Módulo:** datos
**Spec:** `spec.md`

## Archivo de código
- `datos/liga.py` (función `posiciones` y salida en `__main__`), más la consulta `datos/sql/posiciones.sql`.

## Enfoque
- CTE que pasa cada partido jugado a dos filas (una por equipo: goles a favor y en contra).
- Lista de equipos con `UNION` de local y visitante de todos los partidos (incluye los que no se jugaron).
- `LEFT JOIN` de equipos con esas filas, `SUM`/`COUNT` con `COALESCE` a 0 y `ORDER BY` con el desempate.
- `posiciones(base)` solo llama a `consultar`.

## Estándares que aplican
- SQL en `sql/`, columnas explícitas con `AS`, comentario inicial, `ORDER BY` con desempate, ≤ 25 líneas.
- Nombres completos en español, type hints y docstring.

## Riesgos y casos borde
- Goles `NULL`: se filtran antes de sumar.
- Consulta larga: se puede pasar de las 25 líneas; si pasa, hay que compactarla.
