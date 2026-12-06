"""Analisis de los candidatos con pandas y matplotlib."""
import pandas as pd
import matplotlib
matplotlib.use("Agg")  # permite guardar el grafico sin abrir ventana
import matplotlib.pyplot as plt

from main import candidatos, oferta, puntuar

# 1. Pasar los candidatos a una tabla (DataFrame)
df = pd.DataFrame(candidatos)

# 2. Calcular la puntuacion y lo que falta de cada candidato
df["puntuacion"] = df["skills"].apply(lambda s: puntuar({"skills": s}, oferta["requisitos"])[0])
df["faltan"] = df["skills"].apply(lambda s: ", ".join(puntuar({"skills": s}, oferta["requisitos"])[1]))

# 3. Ranking: ordenar de mayor a menor
ranking = df[["nombre", "puntuacion", "faltan"]].sort_values("puntuacion", ascending=False)
print(ranking.to_string(index=False))

# 4. Preseleccionados: 50 puntos o mas (filtro)
preseleccionados = ranking[ranking["puntuacion"] >= 50]
print(f"\nPreseleccionados: {len(preseleccionados)} de {len(df)}")
print(f"Puntuacion media: {df['puntuacion'].mean():.0f}")

# 5. Grafico de barras horizontales, ordenado, con titulo que concluye
fig, ax = plt.subplots(figsize=(7, 3))
orden = ranking.sort_values("puntuacion")
ax.barh(orden["nombre"], orden["puntuacion"], color="#2a6fdb")
ax.axvline(50, color="gray", linestyle="--")
ax.set_xlim(0, 100)
ax.set_xlabel("Puntuacion de encaje (%)")
ax.set_title(f"{len(preseleccionados)} de {len(df)} candidatos alcanzan el 50% para {oferta['puesto']}")
plt.tight_layout()
fig.savefig("ranking.png", dpi=150)
print("\nGrafico guardado en ranking.png")

# 6. Guardar el ranking en un CSV
ranking.to_csv("ranking.csv", index=False)
