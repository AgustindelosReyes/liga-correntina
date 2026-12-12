# Tabla de posiciones

**Módulo:** datos
**Estado:** implementada

## Problema
Se quiere ver la tabla de posiciones del torneo, calculada desde `data/partidos.csv`.

## Decisiones
- Puntos: ganar 3, empatar 1, perder 0.
- Columnas: `equipo, partidos_jugados, ganados, empatados, perdidos, goles_a_favor, goles_en_contra, diferencia_gol, puntos`.
- Orden: puntos, diferencia_gol, goles_a_favor (desc) y equipo (alfabético asc).
- Partidos sin jugar (goles vacíos) no suman, pero sus equipos aparecen igual (con 0 si no jugaron nada).
- Sin número de puesto: la posición es el orden de la lista.
- `python liga.py` muestra la tabla después de los goles por fecha, así: `1. boca-unidos 4 pts`.
- Supuesto: la función se llama `posiciones(base)` y devuelve una lista de tuplas.

## Historias de usuario

| ID | Como | Quiero | Para |
|---|---|---|---|
| HU-1 | organizador de la liga | ver la tabla de posiciones | saber cómo va el torneo |

## Criterios de aceptación

| ID | Historia | Dado | Cuando | Entonces |
|---|---|---|---|---|
| CA-1 | HU-1 | el CSV del repo | pido las posiciones | camba-cua tiene `(camba-cua, 2, 1, 1, 0, 4, 3, 1, 4)` |
| CA-2 | HU-1 | el CSV del repo | pido las posiciones | el orden es boca-unidos, sportivo, camba-cua, mandiyu, alvear, boca, river, curupay |
| CA-3 | HU-1 | un CSV con `a 1-0 b` jugado y `c-d` sin jugar | pido las posiciones | c y d aparecen con todo en 0; el orden es a, c, d, b (c antes que d por nombre) |

## Fuera de alcance
- Filtro por fecha, tarjetas y fair play.
