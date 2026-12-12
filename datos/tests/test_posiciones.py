from pathlib import Path

from liga import cargar, posiciones

ENCABEZADO_CSV = "fecha,local,visitante,goles_local,goles_visitante\n"


def crear_csv(carpeta: Path, filas: str) -> Path:
    ruta = carpeta / "partidos.csv"
    ruta.write_text(ENCABEZADO_CSV + filas, encoding="utf-8")
    return ruta


def test_ca1_calcula_estadisticas_y_puntos_de_un_equipo():
    tabla = posiciones(cargar())

    assert ("camba-cua", 2, 1, 1, 0, 4, 3, 1, 4) in tabla


def test_ca2_ordena_por_puntos_diferencia_y_goles_a_favor():
    tabla = posiciones(cargar())

    assert [fila[0] for fila in tabla] == [
        "boca-unidos", "sportivo", "camba-cua", "mandiyu",
        "alvear", "boca", "river", "curupay",
    ]


def test_ca3_partidos_sin_jugar_no_suman_pero_los_equipos_aparecen(tmp_path):
    ruta = crear_csv(tmp_path, "1,a,b,1,0\n1,c,d,,\n")

    tabla = posiciones(cargar(ruta))

    assert tabla == [
        ("a", 1, 1, 0, 0, 1, 0, 1, 3),
        ("c", 0, 0, 0, 0, 0, 0, 0, 0),
        ("d", 0, 0, 0, 0, 0, 0, 0, 0),
        ("b", 1, 0, 0, 1, 0, 1, -1, 0),
    ]
