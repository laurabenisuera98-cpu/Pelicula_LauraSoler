"""Selección de CVs: puntua cada candidato segun los requisitos de una oferta."""

# Oferta ficticia: los requisitos son una lista de palabras clave
oferta = {
    "puesto": "Data Analyst",
    "requisitos": ["python", "sql", "power bi", "ingles"],
}

# CVs ficticios: cada candidato es un diccionario
candidatos = [
    {"nombre": "Ana Lopez", "skills": ["python", "sql", "power bi", "ingles"]},
    {"nombre": "Luis Perez", "skills": ["excel", "sql", "ingles"]},
    {"nombre": "Marta Gil", "skills": ["python", "frances"]},
]


def puntuar(candidato, requisitos):
    """Devuelve el porcentaje de requisitos que cumple y los que le faltan."""
    cumple = []
    faltan = []
    for requisito in requisitos:
        if requisito in candidato["skills"]:
            cumple.append(requisito)
        else:
            faltan.append(requisito)
    puntuacion = round(len(cumple) / len(requisitos) * 100)
    return puntuacion, faltan


def hacer_ranking(candidatos, oferta):
    """Puntua a todos los candidatos y los ordena de mayor a menor."""
    resultados = []
    for candidato in candidatos:
        puntuacion, faltan = puntuar(candidato, oferta["requisitos"])
        resultados.append(
            {"nombre": candidato["nombre"], "puntuacion": puntuacion, "faltan": faltan}
        )
    return sorted(resultados, key=lambda r: r["puntuacion"], reverse=True)


def pregunta_entrevista(faltan):
    """Genera una pregunta para que el entrevistador aclare lo que falta."""
    if len(faltan) == 0:
        return "Cumple todo: centrar la entrevista en su experiencia."
    return f"Preguntar por su experiencia en: {', '.join(faltan)}"


if __name__ == "__main__":
    print(f"Ranking para el puesto de {oferta['puesto']}")
    for r in hacer_ranking(candidatos, oferta):
        print(f"- {r['nombre']}: {r['puntuacion']}% -> {pregunta_entrevista(r['faltan'])}")