
# Eficiencia de jugadores ofensivos de LaLiga mediante DEA

**Data Science · Investigación operativa · Modelización matemática · Sports Analytics**

![R](https://img.shields.io/badge/R-276DC3?style=flat-square&logo=r&logoColor=white)
![RStudio](https://img.shields.io/badge/RStudio-4584B6?style=flat-square)
![deaR](https://img.shields.io/badge/deaR-34495E?style=flat-square)
![tidyverse](https://img.shields.io/badge/tidyverse-3776AB?style=flat-square)
![dplyr](https://img.shields.io/badge/dplyr-167B85?style=flat-square)
![ggplot2](https://img.shields.io/badge/ggplot2-276DC3?style=flat-square)

Trabajo de Fin de Grado en Estadística Empresarial — Universidad Miguel Hernández de Elche (2025/2026).

**Autor:** Héctor Belda Muñoz  
**Calificación:** 9/10 — Sobresaliente.


[![Consultar memoria completa](https://img.shields.io/badge/Consultar%20TFG-PDF-red?style=for-the-badge&logo=adobeacrobatreader&logoColor=white)](TFG_Hector_Belda_Munoz.pdf)

La memoria recoge el trabajo académico original. El código publicado en este repositorio incorpora correcciones posteriores y mejoras de reproducibilidad.

## Resumen del proyecto

Proyecto de investigación centrado en la evaluación de la eficiencia técnica de los jugadores ofensivos de LaLiga EA Sports durante la temporada 2024/2025.

Mediante la aplicación de modelos matemáticos de optimización, técnicas estadísticas no paramétricas y programación en R, se estudia el rendimiento relativo de los jugadores considerando simultáneamente múltiples variables deportivas.

El proyecto combina ciencia de datos, estadística aplicada, investigación operativa y análisis deportivo, con aplicaciones potenciales en scouting y dirección deportiva.

## Objetivos

- Evaluar la eficiencia técnica relativa de los jugadores ofensivos.
- Identificar las unidades situadas en la frontera de eficiencia.
- Comparar diferentes modelos matemáticos de eficiencia.
- Analizar las diferencias entre perfiles posicionales.
- Evaluar el impacto de las métricas avanzadas xG y xA.
- Estudiar la relación entre eficiencia deportiva y valor de mercado.

## Dataset

| Característica | Descripción |
|---|---|
| Competición | LaLiga EA Sports |
| Temporada | 2024/2025 |
| Muestra final | 73 jugadores |
| Clubes | 20 |
| Criterio de inclusión | Mínimo de 900 minutos disputados |
| Variables del modelo | 10 |
| Fuente principal | FotMob |

### Variables de entrada (inputs)

- Minutos disputados.
- Tiros.
- Toques en el área.

### Variables de salida (outputs)

- Goles.
- Goles esperados (xG).
- Asistencias.
- Asistencias esperadas (xA).
- Ocasiones creadas.
- Regates.
- Duelos aéreos ganados.

## Metodología

### Preparación y análisis de datos

- Importación, filtrado y transformación de datos.
- Selección y justificación de variables.
- Análisis exploratorio de datos (EDA).
- Estadística descriptiva.
- Matriz de correlaciones de Spearman.

### Modelización matemática y optimización

Aplicación del Análisis Envolvente de Datos (Data Envelopment Analysis, DEA), metodología no paramétrica basada en programación lineal.

- Modelo CCR-Output: rendimientos constantes a escala (CRS).
- Modelo BCC-Output: rendimientos variables a escala (VRS).
- Cálculo de la eficiencia de escala.
- Modelo de supereficiencia de Andersen y Petersen.
- Comparación de fronteras de eficiencia.

### Inferencia estadística

- Contraste de Wilcoxon para muestras emparejadas.
- Contraste U de Mann-Whitney.
- Contraste de Kruskal-Wallis.
- Correlación de rangos de Spearman.
- Formulación y contraste de hipótesis de investigación.

### Análisis de sensibilidad

Comparación de las puntuaciones obtenidas mediante modelos completos y restringidos, evaluando el impacto de la incorporación de métricas avanzadas como xG y xA.

## Resultados principales

| Indicador | Resultado |
|---|---:|
| Jugadores analizados | 73 |
| Eficiencia técnica global media (CCR) | 88,55 % |
| Eficiencia técnica pura media (BCC) | 92,39 % |
| Eficiencia de escala media | 95,71 % |
| Jugadores eficientes CCR | 31 de 73 |
| Jugadores eficientes BCC | 40 de 73 |

Los resultados corresponden a los valores reportados en la memoria del Trabajo de Fin de Grado.

El modelo BCC identifica un mayor número de jugadores eficientes al considerar rendimientos variables a escala.

Los mediapuntas presentan las mayores puntuaciones medias, aunque este perfil constituye un grupo reducido dentro de la muestra.


## Visualización de resultados

### 1. Matriz de correlaciones de Spearman

![Matriz de correlaciones](figura_5_2_correlaciones.png)

Se observan correlaciones positivas elevadas entre determinadas variables ofensivas:

- Goles y xG: 0,84.
- Asistencias y xA: 0,76.
- xA y ocasiones creadas: 0,92.

Este análisis permite estudiar las relaciones entre las variables y valorar su aportación al modelo de eficiencia.

### 2. Distribución de las puntuaciones de eficiencia

![Distribución de eficiencias](figura_5_3_distribucion_eficiencias.png)

El modelo CCR presenta una eficiencia media del 88,55 %, mientras que el modelo BCC alcanza el 92,39 %.

Se identifican 31 jugadores eficientes mediante CCR y 40 mediante BCC.

### 3. Comparación de los modelos CCR y BCC

![Comparación CCR y BCC](figura_5_4_ccr_bcc.png)

Las puntuaciones de eficiencia del modelo BCC son iguales o superiores a las obtenidas mediante CCR.

El contraste de Wilcoxon reportado en el TFG muestra diferencias estadísticamente significativas entre ambos modelos (p < 0,001).

### 4. Eficiencia por perfil posicional

![Eficiencia por posición](figura_5_7_boxplots_por_posicion.png)

Los mediapuntas presentan las mayores puntuaciones de eficiencia, aunque debe considerarse el reducido tamaño muestral de este grupo (6 jugadores).

### 5. Ranking de jugadores por supereficiencia

![Ranking de supereficiencia](figura_5_6_supereficiencia.png)

La metodología de Andersen y Petersen permite establecer una clasificación entre los jugadores situados en la frontera eficiente del modelo CCR.

Los tres jugadores con mayores puntuaciones son:

| Jugador | Supereficiencia |
|---|---:|
| Álex Baena | 1,852 |
| Bertug Yildirim | 1,599 |
| Alexander Sørloth | 1,588 |

### 6. Análisis de sensibilidad del modelo

![Análisis de sensibilidad](figura_5_9_modelo_completo_vs_restringido.png)

La comparación entre el modelo completo y el modelo restringido sin xG y xA presenta una correlación de Spearman de 0,855 (p < 0,001).

Este resultado refleja una elevada concordancia entre las puntuaciones de ambos modelos, aunque la selección de variables influye en la evaluación de la eficiencia.

### 7. Eficiencia y valor de mercado

![Valor de mercado y supereficiencia](figura_5_10_valor_mercado.png)

Entre los jugadores eficientes, la correlación de Spearman entre valor de mercado y supereficiencia es de -0,233 (p = 0,208).

No se encuentra una relación estadísticamente significativa entre ambas variables.

Este análisis permite explorar posibles oportunidades de scouting, sin interpretar la eficiencia ofensiva como una estimación directa del valor económico de un jugador.

*Fuente: elaboración propia. Visualizaciones generadas mediante R y RStudio. Los cinco indicadores principales de eficiencia han sido reproducidos y comprobados mediante la ejecución del código local.*


## Conclusiones

- El Análisis Envolvente de Datos permite evaluar la eficiencia relativa considerando simultáneamente múltiples variables.
- La elección del supuesto de rendimientos a escala influye en las puntuaciones de eficiencia.
- Los perfiles posicionales presentan diferencias en su eficiencia ofensiva.
- La incorporación de métricas avanzadas modifica significativamente las puntuaciones de eficiencia.
- La eficiencia individual no se traduce necesariamente en un mayor rendimiento colectivo.
- La supereficiencia permite diferenciar a los jugadores eficientes e identificar referencias de rendimiento.
- Los modelos DEA pueden servir como herramienta de apoyo en la toma de decisiones deportivas.

## Competencias aplicadas

| Área | Técnicas y conocimientos |
|---|---|
| Data Science | Preparación, exploración e interpretación de datos |
| Modelización matemática | Modelos DEA, CCR y BCC |
| Investigación operativa | Programación lineal y optimización |
| Estadística aplicada | Estadística descriptiva e inferencial |
| Análisis multivariante | Correlaciones y evaluación conjunta de variables |
| Validación y sensibilidad | Comparación de especificaciones y contrastes estadísticos |
| Programación | R y RStudio |
| Visualización | ggplot2 y corrplot |
| Sports Analytics | Evaluación del rendimiento deportivo |
| Análisis económico | Relación entre eficiencia y valor de mercado |

## Tecnologías y librerías

- **R y RStudio:** entorno de programación estadística.
- **deaR:** modelización y análisis de eficiencia.
- **tidyverse y dplyr:** manipulación y transformación de datos.
- **readxl:** importación de datos desde Excel.
- **ggplot2:** visualización estadística.
- **corrplot:** matrices de correlación.
- **ggpubr:** herramientas de visualización.
- **ggrepel:** etiquetado de gráficos.
- **patchwork:** composición de visualizaciones.
- **scales:** personalización de escalas gráficas.

## Limitaciones del estudio

- Análisis limitado a una única temporada deportiva.
- Evaluación centrada exclusivamente en el rendimiento ofensivo.
- Sensibilidad del DEA a la selección de variables.
- Diferente tamaño muestral entre perfiles posicionales.
- Ausencia de tratamiento explícito del error aleatorio en los modelos DEA básicos.
- La eficiencia obtenida es relativa a la muestra analizada.
- Los resultados no constituyen una predicción del rendimiento futuro.

## Líneas futuras de investigación

- Ampliación del estudio a diferentes temporadas y competiciones.
- Incorporación de variables defensivas y contextuales.
- Aplicación de técnicas de bootstrap.
- Desarrollo de modelos predictivos del rendimiento deportivo.
- Comparación con otras metodologías estadísticas y de Machine Learning.
- Análisis longitudinal de la evolución de la eficiencia.

## Estructura del repositorio

| Archivo o carpeta | Contenido |
|---|---|
| `README.md` | Documentación del proyecto |
| `src/analisis_dea.R` | Código fuente en R |
| `data/` | Documentación del dataset |
| `results/` | Directorio de resultados |
| Archivos `.png` | Visualizaciones del proyecto |
| `.gitignore` | Configuración de archivos excluidos |


## Reproducibilidad

El código ha sido desarrollado y ejecutado correctamente en R 4.3.2 mediante RStudio.

### Instrucciones de ejecución

1. Clonar o descargar el repositorio.
2. Colocar una copia autorizada del archivo `Plantilla_TFG_Hector.xlsx` en la carpeta `data/`.
3. Abrir una terminal en la raíz del repositorio.
4. Ejecutar:

```bash
Rscript src/analisis_dea.R
```

El script instala las dependencias necesarias y genera automáticamente los diez gráficos y el archivo CSV de resultados en la carpeta `results/`.

### Validación de resultados

| Indicador | TFG original | Resultado reproducido |
|---|---:|---:|
| Eficiencia media CCR | 0,8855 | 0,8855490 |
| Eficiencia media BCC | 0,9239 | 0,9238938 |
| Eficiencia de escala | 0,9571 | 0,9571325 |
| Jugadores eficientes CCR | 31 | 31 |
| Jugadores eficientes BCC | 40 | 40 |

Los cinco indicadores principales coinciden con los resultados originales al aplicar el mismo redondeo.

### Actualizaciones respecto al trabajo original

- Adaptación de las rutas para facilitar la ejecución en otros equipos.
- Eliminación de dependencias innecesarias.
- Generación automática de archivos de resultados.
- Corrección de los datos de clasificación de los clubes.
- Verificación de los resultados principales.

Tras actualizar los puntos de los clubes, la correlación de Spearman entre eficiencia BCC media y puntos obtenidos es de 0,2886 (p = 0,2172), manteniéndose la ausencia de significación estadística.

Se ha identificado una discrepancia entre el mínimo CCR indicado en la memoria original y el resultado reproducido (0,5779). Los resultados publicados utilizan el cálculo reproducido.

### Consideraciones estadísticas

Durante la ejecución se generan advertencias relacionadas con valores cero en las variables DEA y empates en los contrastes no paramétricos. Estas advertencias no impiden completar el análisis, pero deben considerarse en la interpretación de los resultados.


## Memoria académica

**Título original:** Análisis del rendimiento de los jugadores ofensivos de LaLiga EA Sports 2024/2025 mediante el Análisis Envolvente de Datos.

**Universidad:** Universidad Miguel Hernández de Elche.

**Titulación:** Grado en Estadística Empresarial.

**Fecha:** Junio de 2026.

**Calificación:** 9/10 — Sobresaliente.


[Consultar memoria académica completa (PDF)](TFG_Hector_Belda_Munoz.pdf)

El archivo Excel original no se distribuye por separado. Su disponibilidad está condicionada a los derechos de reutilización de los datos.

## Fuentes y referencias

- [FotMob](https://www.fotmob.com/) — Estadísticas de jugadores.
- Charnes, Cooper y Rhodes (1978) — Modelo CCR.
- Banker, Charnes y Cooper (1984) — Modelo BCC.
- Andersen y Petersen (1993) — Modelo de supereficiencia.

## Autor y contacto

**Héctor Belda Muñoz**

Graduado en Estadística Empresarial por la Universidad Miguel Hernández y estudiante del Máster Universitario en Big Data y Ciencia de Datos en la Universidad Internacional de Valencia.

Áreas de interés: Data Science, estadística aplicada, modelización matemática, análisis predictivo e investigación operativa.

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/hector-belda-mu%C3%B1oz-84308930a)

[GitHub Portfolio](https://github.com/HectorBeldaMunoz)
