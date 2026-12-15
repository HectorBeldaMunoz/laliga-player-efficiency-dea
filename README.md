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


## Visualización de resultados

### Matriz de correlaciones de Spearman

Análisis de la relación entre las variables utilizadas en los modelos DEA.

![Matriz de correlaciones](figura_5_2_correlaciones.png)

### Distribución de las puntuaciones de eficiencia

Comparación de las distribuciones de eficiencia técnica obtenidas mediante los modelos CCR y BCC.

![Distribución de eficiencias](figura_5_3_distribucion_eficiencias.png)

### Comparación de los modelos CCR y BCC

Evaluación de las diferencias entre los modelos de rendimientos constantes y variables a escala.

![Comparación CCR y BCC](figura_5_4_ccr_bcc.png)

### Ranking de jugadores por supereficiencia

Aplicación del modelo de Andersen y Petersen para establecer una clasificación entre los jugadores eficientes.

![Ranking de supereficiencia](figura_5_6_supereficiencia.png)

### Eficiencia y valor de mercado

Análisis de la relación entre la supereficiencia deportiva y el valor económico de los jugadores, con posibles aplicaciones en scouting y dirección deportiva.

![Valor de mercado y supereficiencia](figura_5_10_valor_mercado.png)

*Fuente de las visualizaciones: elaboración propia mediante R y RStudio, a partir de los datos utilizados en el Trabajo de Fin de Grado.*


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


## Conclusiones

- El Análisis Envolvente de Datos (DEA) permite evaluar la eficiencia relativa de los jugadores considerando simultáneamente múltiples variables de rendimiento.

- El modelo BCC identifica a 40 jugadores eficientes, frente a los 31 obtenidos mediante el modelo CCR.

- Las diferencias entre ambos modelos son estadísticamente significativas (p < 0,001).

- Los mediapuntas presentan las mayores puntuaciones medias de eficiencia, aunque constituyen el grupo menos numeroso de la muestra.

- La incorporación de métricas avanzadas como xG y xA modifica significativamente las puntuaciones de eficiencia.

- No se encuentra una relación estadísticamente significativa entre la eficiencia media de los jugadores ofensivos y la clasificación final de sus clubes.

- El análisis de supereficiencia permite diferenciar a los jugadores eficientes e identificar posibles oportunidades de scouting.

## Limitaciones del estudio

- Análisis limitado a una única temporada deportiva.
- Evaluación centrada en el rendimiento ofensivo.
- Sensibilidad del modelo DEA a la selección de variables.
- Diferente tamaño muestral entre perfiles posicionales.
- La eficiencia relativa no implica necesariamente un mayor rendimiento futuro.

## Líneas futuras de investigación

- Ampliación del estudio a diferentes temporadas y competiciones.
- Incorporación de variables defensivas y contextuales.
- Aplicación de técnicas de bootstrap para el análisis de eficiencia.
- Desarrollo de modelos predictivos del rendimiento deportivo.
- Comparación con otras metodologías estadísticas y de Machine Learning.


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
