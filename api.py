"""API del proyecto: expone el ranking de candidatos con FastAPI."""
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel

from main import candidatos, hacer_ranking, oferta, pregunta_entrevista

app = FastAPI(title="Preseleccion de candidatos", version="1.0")


class Candidato(BaseModel):
    nombre: str
    skills: list[str]


@app.get("/oferta")
def ver_oferta():
    """Devuelve la oferta de trabajo."""
    return oferta


@app.get("/candidatos")
def listar_candidatos():
    """Lista todos los candidatos."""
    return candidatos


@app.post("/candidatos", status_code=201)
def crear_candidato(candidato: Candidato):
    """Anade un candidato nuevo."""
    candidatos.append(candidato.model_dump())
    return candidato


@app.get("/ranking")
def ver_ranking(minimo: int = 0):
    """Ranking de candidatos. Con ?minimo=50 solo salen los que llegan a 50 puntos."""
    resultado = [r for r in hacer_ranking(candidatos, oferta) if r["puntuacion"] >= minimo]
    for r in resultado:
        r["pregunta"] = pregunta_entrevista(r["faltan"])
    return resultado


@app.get("/ranking/{nombre}")
def ver_candidato(nombre: str):
    """Resultado de un candidato concreto."""
    for r in hacer_ranking(candidatos, oferta):
        if r["nombre"].lower() == nombre.lower():
            r["pregunta"] = pregunta_entrevista(r["faltan"])
            return r
    raise HTTPException(status_code=404, detail="Candidato no encontrado")
