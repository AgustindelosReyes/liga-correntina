# Datos: tabla de posiciones

**Pedido:** "Quiero la tabla de posiciones del torneo."

- Datos: `data/partidos.csv` (los goles vacíos son partidos sin jugar).
- Dónde: una consulta nueva `sql/posiciones.sql` y su función en `liga.py`.
- Ejemplo a seguir: `sql/goles_por_fecha.sql` y `tests/test_liga.py`.
- E2E: en `tests/`, marcado con `@pytest.mark.e2e`.

El pedido está incompleto a propósito: descubrí qué falta decidir.

Probar a mano: `python liga.py`

## Tabla de posiciones

`posiciones(base)` (consulta `sql/posiciones.sql`) devuelve por equipo: partidos jugados, ganados,
empatados, perdidos, goles a favor y en contra, diferencia de gol y puntos (3/1/0). Ordena por puntos,
diferencia de gol, goles a favor y nombre. Los partidos sin jugar no suman.

Probar: `python liga.py` muestra la tabla debajo de los goles por fecha (`1. boca-unidos 4 pts`).
Spec: `specs/posiciones/`.
