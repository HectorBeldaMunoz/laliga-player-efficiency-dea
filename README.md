# Eficiencia de jugadores ofensivos de LaLiga mediante DEA

**Data Science · Investigación operativa · Modelización matemática · Sports Analytics**

![R](https://img.shields.io/badge/R-276DC3?style=flat-square&logo=r&logoColor=white) ![deaR](https://img.shields.io/badge/deaR-34495E?style=flat-square) ![tidyverse](https://img.shields.io/badge/tidyverse-3776AB?style=flat-square) ![ggplot2](https://img.shields.io/badge/ggplot2-276DC3?style=flat-square)

Trabajo de Fin de Grado en Estadística Empresarial — Universidad Miguel Hernández de Elche (2025/2026).

**Autor:** Héctor Belda Muñoz · **Calificación:** 9/10 (Sobresaliente).

## Objetivo

Evaluar la eficiencia técnica relativa de los jugadores ofensivos de LaLiga EA Sports 2024/2025 mediante Análisis Envolvente de Datos (DEA), una metodología no paramétrica basada en programación lineal que permite comparar unidades con múltiples entradas y salidas.

## Datos y metodología

- Muestra final: 73 jugadores de 20 clubes, con al menos 900 minutos disputados.
- Entradas: minutos, tiros y toques en el área.
- Salidas: goles, xG, asistencias, xA, ocasiones, regates y duelos aéreos ganados.
- Modelos CCR (rendimientos constantes) y BCC (rendimientos variables), ambos orientados a outputs.
- Eficiencia de escala y supereficiencia de Andersen y Petersen.
- Análisis descriptivo, correlaciones de Spearman, contrastes de Wilcoxon, Mann-Whitney y Kruskal-Wallis.
- Comparación de especificaciones con y sin xG y xA, y análisis complementario del valor de mercado.

## Resultados principales

| Indicador | Resultado |
|---|---:|
| Eficiencia media CCR | 0,8855 |
| Eficiencia media BCC | 0,9239 |
| Eficiencia de escala media | 0,9571 |
| Jugadores eficientes CCR | 31 de 73 |
| Jugadores eficientes BCC | 40 de 73 |

Los indicadores agregados anteriores coinciden con los resultados de una comprobación independiente de los modelos DEA mediante programación lineal.

Los mediapuntas presentaron las mayores puntuaciones medias, aunque este grupo contiene solo seis jugadores. El TFG también encontró diferencias entre perfiles posicionales y cambios en las puntuaciones al incorporar xG y xA.

## Aplicación y limitaciones

El modelo permite identificar referencias de eficiencia ofensiva y apoyar el scouting y la toma de decisiones deportivas. Las puntuaciones son relativas a la muestra y a las variables seleccionadas: no constituyen una predicción de rendimiento futuro. El estudio se limita a una temporada y no contempla toda la contribución defensiva de los jugadores.

## Reproducibilidad

El código está escrito en R. Requiere los paquetes `deaR`, `readxl`, `tidyverse`, `corrplot`, `ggpubr`, `ggrepel`, `patchwork` y `scales`. El script instala los paquetes que falten.

1. Clonar o descargar el repositorio.
2. Colocar una copia autorizada de `Plantilla_TFG_Hector.xlsx` en `data/` (véase [documentación de datos](data/README.md)).
3. Abrir una terminal en la raíz del repositorio y ejecutar:

```bash
Rscript src/analisis_dea.R
```

Las figuras y el CSV se guardan en `results/`. El script conserva la metodología original, con rutas adaptadas al repositorio. La ejecución completa en R no se ha verificado tras esta adaptación; la clasificación y los puntos de los clubes incluidos manualmente en el bloque H3 requieren contraste con la fuente oficial antes de interpretar ese bloque.

## Fuentes y referencias

- [FotMob](https://www.fotmob.com/) — estadísticas de jugadores.
- Charnes, Cooper y Rhodes (1978) — modelo CCR.
- Banker, Charnes y Cooper (1984) — modelo BCC.
- Andersen y Petersen (1993) — supereficiencia.

La memoria y los datos originales no se redistribuyen en esta versión hasta revisar sus condiciones de publicación.

## Contacto

[LinkedIn — Héctor Belda Muñoz](https://www.linkedin.com/in/hector-belda-mu%C3%B1oz-84308930a)
