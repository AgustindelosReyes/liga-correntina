# Revisión: Tabla de posiciones (`datos/`)

**Veredicto:** aprueba con observaciones

Revisé el código leyéndolo. No corrí los tests. Calculé a mano los valores de CA-1, CA-2 y CA-3 con `data/partidos.csv` y coinciden con lo que devuelve la consulta.

## Cumplimiento

| ID | Test | Estado |
|---|---|---|
| HU-1 | `tests/test_e2e.py:18` `test_hu1_muestra_la_tabla_de_posiciones` | Cumple |
| CA-1 | `tests/test_posiciones.py:14` `test_ca1_...` | Cumple |
| CA-2 | `tests/test_posiciones.py:20` `test_ca2_...` | Cumple |
| CA-3 | `tests/test_posiciones.py:29` `test_ca3_...` | Cumple |

- **Tareas:** T1 a T5 están marcadas y coinciden con lo hecho: el README está actualizado y la spec dice `implementada`. No se puede saber si T3 se marcó antes de escribir los E2E, porque todo está sin commitear.
- **Alcance:** los cambios se limitan a `liga.py` y `posiciones.sql`, como dice el plan, más los tests y el README. No hay cambios fuera de la spec.
- **Código solo para tests:** no encontré.

## Hallazgos

1. **Media**: `datos/sql/posiciones.sql:3` y `:5`. `SELECT ... FROM ... WHERE` están en una sola línea, y el estándar pide una cláusula por línea. Si se separan, la consulta pasa de 25 líneas (es el riesgo que anticipaba el plan). Sugerencia: preguntarle a la persona si se sube el límite o si se acepta la excepción. No conviene compactar a costa de esta regla.
2. **Baja**: `datos/sql/posiciones.sql:3` y `:5`. Para descartar los partidos sin jugar solo se mira `goles_local IS NOT NULL`. Si una fila tuviera solo `goles_visitante` en NULL, se contaría como jugada pero sus goles no sumarían. Sugerencia: filtrar también `AND goles_visitante IS NOT NULL`. Este caso no tiene test.
3. **Baja**: `datos/sql/posiciones.sql:20`. Los puntos por partido (3 por ganar, 1 por empatar) están escritos como números sueltos. Sugerencia: llevarlos a una CTE `puntaje` con `3 AS puntos_victoria` y `1 AS puntos_empate`, o dejar un comentario que remita a la spec.
4. **Baja**: `datos/sql/posiciones.sql:12-22`. Los alias `e` y `r` son de una letra y el estándar pide nombres completos. Sugerencia: usar `equipos AS eq` o directamente los nombres de las CTE.
5. **Baja**: `datos/tests/test_posiciones.py:23`. El test tiene una comprensión de lista (`for fila in tabla`), y el estándar no permite `for` dentro de un test. Sugerencia: comparar contra la lista completa de tuplas o armar la lista de nombres en un helper fuera del test. Esto se consulta con la persona, porque la regla dice que los tests no se cambian sin preguntar.
6. **Baja**: `datos/liga.py:50`. Se leen las columnas por posición (`fila[0]`, `fila[-1]`), lo que es frágil si cambia el orden de las columnas. Sugerencia: desempaquetar con nombres, por ejemplo `equipo, *_, puntos = fila`.

## Decisiones sobre la revisión

**Hallazgo 1 (SQL en una línea vs. máximo 25 líneas):** Prefiero subir el límite y separar las cláusulas porque me importa más que se lea fácil. Lo dejo para la próxima iteración.

**Hallazgo 5 (`for` dentro del test CA-2):** Lo dejo así. El test funciona y es fácil de leer.

**Hallazgos 2, 3, 4 y 6:** Son detalles que no cambian el resultado. Los dejo para otra vez.

## Comentarios para la clase

Me parecieron útiles las herramientas para la IA que compartieron el profe y los alumnos.