from main import puntuar, hacer_ranking, oferta, candidatos


def test_candidato_perfecto():
    ana = {"nombre": "Ana", "skills": ["python", "sql"]}
    assert puntuar(ana, ["python", "sql"]) == (100, [])


def test_candidato_parcial():
    luis = {"nombre": "Luis", "skills": ["sql"]}
    assert puntuar(luis, ["python", "sql"]) == (50, ["python"])


def test_ranking_ordenado():
    ranking = hacer_ranking(candidatos, oferta)
    assert ranking[0]["nombre"] == "Ana Lopez"