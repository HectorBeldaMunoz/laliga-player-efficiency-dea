# ============================================================
# TRABAJO FIN DE GRADO
# Análisis del rendimiento de los jugadores ofensivos de LaLiga
# EA Sports 2024/2025 mediante el Análisis Envolvente de Datos
#
# Autor: Héctor Belda Muñoz
# Universidad Miguel Hernández de Elche
# Grado en Estadística Empresarial
# Curso 2025/2026
#
# Adaptación para el portfolio de GitHub del script original del TFG.
# Conserva los modelos y contrastes originales. Se corrige la tabla de
# puntos de los clubes (H3) y se usan rutas portables.
# ============================================================

# ---- 0. ENTORNO LIMPIO ----
# Se parte de una sesión limpia para evitar que objetos de ejecuciones
# anteriores (p.ej. un .RData restaurado al abrir RStudio) interfieran
# con este análisis.
rm(list = ls())

# ---- 1. CARGA DE PAQUETES ----
# Instalación automática de los paquetes necesarios si no están ya
# disponibles, para que el script funcione "de fábrica" en cualquier
# equipo sin pasos manuales previos.
paquetes_necesarios <- c("deaR", "readxl", "tidyverse", "corrplot",
                         "ggrepel", "patchwork", "scales")
paquetes_faltantes <- paquetes_necesarios[!paquetes_necesarios %in% installed.packages()[, "Package"]]
if (length(paquetes_faltantes) > 0) {
  install.packages(paquetes_faltantes, repos = "https://cloud.r-project.org")
}

library(deaR)
library(readxl)
library(tidyverse)
library(corrplot)
library(ggrepel)
library(patchwork)
library(scales)

# ---- 2. LECTURA Y PREPARACIÓN DE DATOS ----
# Nota: la primera fila del Excel es la categoría (IDENTIFICACIÓN, INPUT, etc.),
# la segunda fila es la cabecera con nombres de columna.
#
# Ejecutar desde la raíz del repositorio:
# Rscript src/analisis_dea.R
# También se admite una ruta al Excel como primer argumento.
# En RStudio, si no se encuentra el Excel, se puede seleccionar manualmente.
archivo_excel <- "Plantilla_TFG_Hector.xlsx"
raiz_trabajo <- getwd()
args <- commandArgs(trailingOnly = TRUE)

if (!interactive() && length(args) > 0) {
  ruta_datos <- args[1]
} else if (file.exists(file.path("data", archivo_excel))) {
  ruta_datos <- file.path("data", archivo_excel)
} else if (file.exists(archivo_excel)) {
  ruta_datos <- archivo_excel
} else if (interactive()) {
  ruta_datos <- file.choose()
} else {
  stop("No se encuentra el Excel. Colócalo en data/ o indica su ruta como argumento.")
}
if (!file.exists(ruta_datos)) stop("No existe el archivo: ", ruta_datos)
ruta_datos <- normalizePath(ruta_datos, winslash = "/", mustWork = TRUE)

# En el repositorio, los resultados se guardan en results/.
# En una ejecución local fuera del repositorio, junto al Excel, en results/.
if (file.exists(file.path(raiz_trabajo, "src", "analisis_dea.R"))) {
  raiz_resultados <- raiz_trabajo
} else if (basename(dirname(ruta_datos)) == "data") {
  raiz_resultados <- dirname(dirname(ruta_datos))
} else {
  raiz_resultados <- dirname(ruta_datos)
}
dir_resultados <- file.path(raiz_resultados, "results")
dir.create(dir_resultados, recursive = TRUE, showWarnings = FALSE)
if (!dir.exists(dir_resultados)) stop("No se pudo crear results/.")

datos <- read_excel(ruta_datos, sheet = "Datos", skip = 1)

# Filtro >= 900 minutos jugados
datos <- datos %>% filter(Minutos >= 900)

DEA_VARS <- c("Minutos","Tiros","Toques_Area","Goles","xG","Asistencias",
              "xA","Ocasiones","Regates","Aereos")

# Aseguramos que las variables del modelo DEA son numéricas (evita el
# error "argumento no-numérico para operador binario" si alguna columna
# se ha importado como texto, p.ej. por decimales con coma).
datos <- datos %>%
  mutate(across(all_of(DEA_VARS), ~ as.numeric(gsub(",", ".", as.character(.)))))

# Lo mismo para el valor de mercado (usado en el análisis complementario
# del apartado 5.7 / Figura 5.10), que presenta el mismo problema de
# decimales con coma al importarse desde Excel.
datos <- datos %>%
  mutate(Valor_Mercado = as.numeric(gsub(",", ".", as.character(Valor_Mercado))))

cat("Muestra final:", nrow(datos), "jugadores\n")
cat("Distribución posicional:\n")
print(table(datos$Posicion))

# Paleta de colores común para los cuatro perfiles posicionales,
# reutilizada en todas las figuras para mantener coherencia visual.
pal_posicion <- c(DC = "#d62728", ED = "#1f77b4", EI = "#2ca02c", MP = "#9467bd")

n_por_pos <- datos %>% count(Posicion)
lab_vec <- setNames(paste0(n_por_pos$Posicion, " (n=", n_por_pos$n, ")"),
                     n_por_pos$Posicion)

# ---- 3. ANÁLISIS DESCRIPTIVO ----
descriptivo <- datos %>%
  select(all_of(DEA_VARS)) %>%
  summarise_all(list(
    N = ~sum(!is.na(.)),
    Media = mean,
    Desv_Est = sd,
    Min = min,
    Q1 = ~quantile(., 0.25),
    Mediana = median,
    Q3 = ~quantile(., 0.75),
    Max = max
  ))
print(descriptivo)

# Descriptivo por posición
descr_pos <- datos %>%
  group_by(Posicion) %>%
  summarise_at(vars(DEA_VARS), mean, na.rm = TRUE)
print(descr_pos)

# ---- FIGURA 5.1. Distribución de inputs y outputs por perfil posicional ----
datos_long <- datos %>%
  select(Posicion, all_of(DEA_VARS)) %>%
  pivot_longer(cols = all_of(DEA_VARS), names_to = "Variable", values_to = "Valor_var") %>%
  mutate(Variable = factor(Variable, levels = DEA_VARS))

fig_5_1 <- ggplot(datos_long, aes(x = Posicion, y = Valor_var, fill = Posicion)) +
  geom_boxplot(outlier.size = 1) +
  facet_wrap(~ Variable, scales = "free_y", nrow = 2) +
  scale_fill_manual(values = pal_posicion) +
  labs(title = "Distribución de inputs y outputs del modelo DEA por perfil posicional",
       x = NULL, y = NULL) +
  theme_minimal() +
  theme(legend.position = "none")
print(fig_5_1)
ggsave(file.path(dir_resultados, "Figura_5_1_distribucion_inputs_outputs.png"), fig_5_1, width = 12, height = 6, dpi = 300)

# ---- FIGURA 5.2. Matriz de correlaciones de Spearman ----
cor_matrix <- cor(datos[, DEA_VARS], method = "spearman")
print(round(cor_matrix, 3))

png(file.path(dir_resultados, "Figura_5_2_matriz_correlaciones.png"), width = 2400, height = 2000, res = 300)
corrplot(cor_matrix, method = "color", type = "upper",
         addCoef.col = "black", tl.col = "black",
         number.cex = 0.7)
dev.off()

corrplot(cor_matrix, method = "color", type = "upper",
         addCoef.col = "black", tl.col = "black",
         number.cex = 0.7)

# ---- 4. PREPARACIÓN DEL DATASET DEA ----
# make_deadata() sustituye a read_data() (deprecada en versiones recientes
# de deaR, lo que generaba warnings). Asume que, tras la columna de DMUs,
# las siguientes 'ni' columnas son inputs y las 'no' columnas siguientes
# son outputs, en el orden del select().
dea_datos <- datos %>%
  select(Nombre, Minutos, Tiros, Toques_Area,
         Goles, xG, Asistencias, xA, Ocasiones, Regates, Aereos)

datos_dea <- make_deadata(
  datadea = dea_datos,
  dmus = 1,
  ni = 3,
  no = 7
)

# ---- 5. MODELO CCR-OUTPUT ----
modelo_ccr <- model_basic(datos_dea, orientation = "oo", rts = "crs")
eff_ccr <- efficiencies(modelo_ccr)
eff_ccr_normalizada <- 1 / eff_ccr

cat("CCR-Output: media =", round(mean(eff_ccr_normalizada), 4), "\n")
cat("N eficientes (CCR) =", sum(eff_ccr_normalizada >= 0.9999), "\n")

# ---- 6. MODELO BCC-OUTPUT ----
modelo_bcc <- model_basic(datos_dea, orientation = "oo", rts = "vrs")
eff_bcc <- efficiencies(modelo_bcc)
eff_bcc_normalizada <- 1 / eff_bcc

cat("BCC-Output: media =", round(mean(eff_bcc_normalizada), 4), "\n")
cat("N eficientes (BCC) =", sum(eff_bcc_normalizada >= 0.9999), "\n")

datos$Eff_CCR <- eff_ccr_normalizada
datos$Eff_BCC <- eff_bcc_normalizada

# ---- FIGURA 5.3. Distribución de puntuaciones CCR-Output y BCC-Output ----
dist_eff <- bind_rows(
  tibble(Eficiencia = eff_ccr_normalizada,
         Modelo = paste0("CCR-Output (N eficientes = ", sum(eff_ccr_normalizada >= 0.9999), ")")),
  tibble(Eficiencia = eff_bcc_normalizada,
         Modelo = paste0("BCC-Output (N eficientes = ", sum(eff_bcc_normalizada >= 0.9999), ")"))
)
medias_eff <- dist_eff %>% group_by(Modelo) %>% summarise(Media = mean(Eficiencia))

fig_5_3 <- ggplot(dist_eff, aes(x = Eficiencia)) +
  geom_histogram(binwidth = 0.05, boundary = 0, fill = "steelblue", color = "white") +
  geom_vline(data = medias_eff, aes(xintercept = Media), linetype = "dashed") +
  facet_wrap(~ Modelo, scales = "free_x") +
  labs(title = "Distribución de puntuaciones de eficiencia CCR-Output y BCC-Output",
       x = "Puntuación de eficiencia", y = "Frecuencia") +
  theme_minimal()
print(fig_5_3)
ggsave(file.path(dir_resultados, "Figura_5_3_distribucion_eficiencias.png"), fig_5_3, width = 10, height = 5, dpi = 300)

# ---- FIGURA 5.4. Comparación CCR-Output vs BCC-Output por perfil posicional ----
fig_5_4 <- ggplot(datos, aes(x = Eff_CCR, y = Eff_BCC, color = Posicion)) +
  geom_point(size = 2, alpha = 0.85) +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed", color = "grey50") +
  scale_color_manual(values = pal_posicion, labels = lab_vec) +
  labs(title = "Comparación de puntuaciones CCR-Output y BCC-Output por perfil posicional",
       x = "Eficiencia CCR-Output (global)", y = "Eficiencia BCC-Output (técnica pura)",
       color = "Perfil") +
  theme_minimal()
print(fig_5_4)
ggsave(file.path(dir_resultados, "Figura_5_4_CCR_vs_BCC.png"), fig_5_4, width = 8, height = 6, dpi = 300)

# ---- 7. EFICIENCIA DE ESCALA ----
eff_escala <- eff_ccr_normalizada / eff_bcc_normalizada
cat("Eficiencia de escala media:", round(mean(eff_escala), 4), "\n")

rts_result <- rts(modelo_bcc)

# ---- FIGURA 5.5. Relación entre eficiencia BCC-Output y minutos jugados ----
cor_min_bcc <- cor.test(datos$Minutos, datos$Eff_BCC, method = "spearman")

fig_5_5 <- ggplot(datos, aes(x = Minutos, y = Eff_BCC, color = Posicion)) +
  geom_point(size = 2, alpha = 0.85) +
  scale_color_manual(values = pal_posicion, labels = lab_vec) +
  annotate("label", x = min(datos$Minutos), y = min(datos$Eff_BCC),
           hjust = 0, vjust = 0,
           label = sprintf("\u03c1 Spearman = %.3f (p = %.3f)",
                            cor_min_bcc$estimate, cor_min_bcc$p.value)) +
  labs(title = "Relación entre eficiencia BCC-Output y minutos jugados por perfil posicional",
       x = "Minutos jugados", y = "Eficiencia BCC-Output", color = "Perfil") +
  theme_minimal()
print(fig_5_5)
ggsave(file.path(dir_resultados, "Figura_5_5_eficiencia_vs_minutos.png"), fig_5_5, width = 8, height = 6, dpi = 300)

# ---- 8. SUPEREFICIENCIA CCR-OUTPUT (Andersen y Petersen, 1993) ----
modelo_super <- model_supereff(datos_dea, orientation = "oo", rts = "crs")
super_eff <- efficiencies(modelo_super)
super_eff_normalizada <- 1 / super_eff

eficientes <- which(eff_ccr_normalizada >= 0.9999)
ranking_super <- data.frame(
  Nombre = datos$Nombre[eficientes],
  Club = datos$Club[eficientes],
  Posicion = datos$Posicion[eficientes],
  SuperEff = super_eff_normalizada[eficientes]
) %>% arrange(desc(SuperEff))
print(ranking_super)

# ---- FIGURA 5.6. Top 15 de jugadores por supereficiencia CCR-Output ----
top15_super <- ranking_super %>%
  slice_head(n = 15) %>%
  mutate(Etiqueta = paste0(Nombre, " (", Club, ")"),
         Etiqueta = fct_reorder(Etiqueta, SuperEff))

fig_5_6 <- ggplot(top15_super, aes(x = Etiqueta, y = SuperEff, fill = Posicion)) +
  geom_col() +
  geom_text(aes(label = round(SuperEff, 3)), hjust = -0.1, size = 3) +
  geom_hline(yintercept = 1, linetype = "dashed", color = "grey40") +
  coord_flip(clip = "off") +
  scale_fill_manual(values = pal_posicion) +
  labs(title = "Top 15 jugadores ofensivos por supereficiencia (Andersen y Petersen, 1993)",
       x = NULL, y = "Supereficiencia CCR-Output", fill = "Perfil") +
  theme_minimal() +
  theme(plot.margin = margin(5, 30, 5, 5))
print(fig_5_6)
ggsave(file.path(dir_resultados, "Figura_5_6_top15_supereficiencia.png"), fig_5_6, width = 9, height = 7, dpi = 300)

# ---- 9. CONTRASTE H1: BCC >= CCR ----
h1_test <- wilcox.test(eff_bcc_normalizada, eff_ccr_normalizada,
                        paired = TRUE, alternative = "greater")
print(h1_test)

# ---- 10. CONTRASTE H2: DIFERENCIAS POR POSICIÓN ----
kw_ccr <- kruskal.test(Eff_CCR ~ Posicion, data = datos)
kw_bcc <- kruskal.test(Eff_BCC ~ Posicion, data = datos)
print(kw_ccr)
print(kw_bcc)

posiciones <- c("DC","ED","EI","MP")
for (i in 1:(length(posiciones)-1)) {
  for (j in (i+1):length(posiciones)) {
    g1 <- datos$Eff_BCC[datos$Posicion == posiciones[i]]
    g2 <- datos$Eff_BCC[datos$Posicion == posiciones[j]]
    test <- wilcox.test(g1, g2)
    cat(posiciones[i], "vs", posiciones[j], ": p =",
        round(test$p.value, 4), "\n")
  }
}

# ---- FIGURA 5.7. Distribución de eficiencias CCR y BCC por perfil posicional ----
fig_5_7a <- ggplot(datos, aes(x = Posicion, y = Eff_CCR, fill = Posicion)) +
  geom_boxplot() +
  scale_fill_manual(values = pal_posicion) +
  labs(title = "Eficiencia CCR-Output por posición",
       x = "Perfil posicional", y = "Eficiencia CCR") +
  theme_minimal() + theme(legend.position = "none")

fig_5_7b <- ggplot(datos, aes(x = Posicion, y = Eff_BCC, fill = Posicion)) +
  geom_boxplot() +
  scale_fill_manual(values = pal_posicion) +
  labs(title = "Eficiencia BCC-Output por posición",
       x = "Perfil posicional", y = "Eficiencia BCC") +
  theme_minimal() + theme(legend.position = "none")

fig_5_7 <- fig_5_7a + fig_5_7b
print(fig_5_7)
ggsave(file.path(dir_resultados, "Figura_5_7_boxplots_por_posicion.png"), fig_5_7, width = 10, height = 5, dpi = 300)

# ---- 11. CONTRASTE H3: RELACIÓN CON EL CLUB ----
# Corrección para el portfolio: clasificación final y puntos tras 38 jornadas.
# Fuente: https://en.as.com/resultados/futbol/primera/2024_2025/clasificacion/
# Los resultados de H3 pueden diferir de los reportados en la memoria original.
clasif_liga <- data.frame(
  Club = c("Barcelona","Real Madrid","Atlético Madrid","Athletic Club","Villarreal",
           "Real Betis","Celta Vigo","Rayo Vallecano","Osasuna","Mallorca",
           "Real Sociedad","Valencia","Getafe","Espanyol","Alavés",
           "Girona","Sevilla","Leganes","Las Palmas","Valladolid"),
  Posicion_Liga = 1:20,
  Puntos_Liga = c(88,84,76,70,70,60,55,52,52,48,46,46,42,42,42,41,41,40,32,16)
)

por_club <- datos %>%
  group_by(Club) %>%
  summarise(N = n(),
            Media_CCR = mean(Eff_CCR),
            Media_BCC = mean(Eff_BCC)) %>%
  left_join(clasif_liga, by = "Club")

if (anyNA(por_club$Posicion_Liga) || anyNA(por_club$Puntos_Liga)) {
  stop("Hay clubes sin correspondencia en la clasificación: ",
       paste(por_club$Club[is.na(por_club$Puntos_Liga)], collapse = ", "))
}

# Correlación de Spearman - eficiencia CCR
cor_pos <- cor.test(por_club$Media_CCR, por_club$Posicion_Liga, method = "spearman")
cor_pts <- cor.test(por_club$Media_CCR, por_club$Puntos_Liga, method = "spearman")
print(cor_pos)
print(cor_pts)

# Correlación de Spearman - eficiencia BCC
cor_pos_bcc <- cor.test(por_club$Media_BCC, por_club$Posicion_Liga, method = "spearman")
cor_pts_bcc <- cor.test(por_club$Media_BCC, por_club$Puntos_Liga, method = "spearman")
print(cor_pos_bcc)
print(cor_pts_bcc)

# Zonas alta/media/baja
por_club <- por_club %>%
  mutate(Zona = case_when(
    Posicion_Liga <= 7  ~ "Alta",
    Posicion_Liga <= 13 ~ "Media",
    TRUE ~ "Baja"
  ))

datos <- datos %>%
  left_join(por_club[, c("Club","Zona")], by = "Club")

kw_zona <- kruskal.test(Eff_CCR ~ Zona, data = datos)
print(kw_zona)

# ---- FIGURA 5.8. Relación entre eficiencia BCC media del club y puntos ----
fig_5_8 <- ggplot(por_club, aes(x = Puntos_Liga, y = Media_BCC)) +
  geom_point(color = "steelblue", size = 3) +
  geom_smooth(method = "lm", se = FALSE, linetype = "dashed", color = "tomato") +
  geom_text_repel(aes(label = Club), size = 3, max.overlaps = 20) +
  annotate("label", x = min(por_club$Puntos_Liga), y = max(por_club$Media_BCC),
           hjust = 0, vjust = 1,
           label = sprintf("\u03c1 Spearman = %.3f (p = %.3f)",
                            cor_pts_bcc$estimate, cor_pts_bcc$p.value)) +
  labs(title = "Relación entre eficiencia BCC media del club y puntos obtenidos en LaLiga 2024/2025",
       x = "Puntos en LaLiga 2024/2025", y = "Eficiencia BCC media del club") +
  theme_minimal()
print(fig_5_8)
ggsave(file.path(dir_resultados, "Figura_5_8_eficiencia_club_vs_puntos.png"), fig_5_8, width = 9, height = 6, dpi = 300)

# ---- 12. CONTRASTE H5: MODELO RESTRINGIDO SIN xG Y sin xA ----
dea_datos_restr <- datos %>%
  select(Nombre, Minutos, Tiros, Toques_Area,
         Goles, Asistencias, Ocasiones, Regates, Aereos)

datos_dea_restr <- make_deadata(
  datadea = dea_datos_restr,
  dmus = 1,
  ni = 3,
  no = 5
)

modelo_ccr_r <- model_basic(datos_dea_restr, orientation = "oo", rts = "crs")
modelo_bcc_r <- model_basic(datos_dea_restr, orientation = "oo", rts = "vrs")

eff_ccr_r <- 1 / efficiencies(modelo_ccr_r)
eff_bcc_r <- 1 / efficiencies(modelo_bcc_r)

h5_ccr <- wilcox.test(datos$Eff_CCR, eff_ccr_r, paired = TRUE)
h5_bcc <- wilcox.test(datos$Eff_BCC, eff_bcc_r, paired = TRUE)
print(h5_ccr); print(h5_bcc)

cor_h5_ccr <- cor(datos$Eff_CCR, eff_ccr_r, method = "spearman")
cor_h5_bcc <- cor(datos$Eff_BCC, eff_bcc_r, method = "spearman")
cat("Spearman CCR completo vs restringido:", round(cor_h5_ccr, 4), "\n")
cat("Spearman BCC completo vs restringido:", round(cor_h5_bcc, 4), "\n")

# ---- FIGURA 5.9. Comparación entre modelo completo y modelo restringido ----
cor_h5_ccr_test <- cor.test(eff_ccr_r, datos$Eff_CCR, method = "spearman")

comparacion_h5 <- tibble(
  CCR_restringido = eff_ccr_r,
  CCR_completo = datos$Eff_CCR
)

fig_5_9 <- ggplot(comparacion_h5, aes(x = CCR_restringido, y = CCR_completo)) +
  geom_point(color = "firebrick", size = 2, alpha = 0.85) +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed", color = "grey50") +
  annotate("label", x = min(comparacion_h5$CCR_restringido), y = max(comparacion_h5$CCR_completo),
           hjust = 0, vjust = 1,
           label = sprintf("\u03c1 Spearman = %.3f (p = %.3f)",
                            cor_h5_ccr_test$estimate, cor_h5_ccr_test$p.value)) +
  labs(title = "Comparación de eficiencias entre el modelo completo y el modelo restringido sin xG y xA",
       x = "Eficiencia CCR con modelo restringido (sin xG y sin xA)",
       y = "Eficiencia CCR con modelo completo (con xG y xA)") +
  theme_minimal()
print(fig_5_9)
ggsave(file.path(dir_resultados, "Figura_5_9_modelo_completo_vs_restringido.png"), fig_5_9, width = 8, height = 6, dpi = 300)

# ---- 13. ANÁLISIS COMPLEMENTARIO: EFICIENCIA Y VALOR DE MERCADO ----
# La columna de valor de mercado (en M€) en el Excel se llama "Valor_Mercado".
if (!"Valor_Mercado" %in% names(datos)) {
  stop("La columna 'Valor_Mercado' (valor de mercado en M€) no existe en 'datos'. ",
       "Revisa el nombre real de la columna con names(datos) y ajusta el ",
       "código en este bloque antes de continuar.")
}

datos_efic <- datos[eficientes, ] %>%
  mutate(SuperEff = super_eff_normalizada[eficientes])

cor_valor_eff <- cor.test(datos$Valor_Mercado, datos$Eff_CCR, method = "spearman")
cor_valor_super <- cor.test(datos_efic$Valor_Mercado, datos_efic$SuperEff, method = "spearman")
print(cor_valor_eff)
print(cor_valor_super)

# ---- FIGURA 5.10. Valor de mercado frente a supereficiencia (jugadores eficientes) ----
fig_5_10 <- ggplot(datos_efic, aes(x = Valor_Mercado, y = SuperEff, color = Posicion)) +
  geom_point(size = 2.5, alpha = 0.85) +
  geom_text_repel(aes(label = Nombre), size = 2.8, max.overlaps = 15) +
  scale_x_log10(labels = label_number()) +
  scale_color_manual(values = pal_posicion) +
  annotate("label", x = min(datos_efic$Valor_Mercado), y = max(datos_efic$SuperEff),
           hjust = 0, vjust = 1,
           label = sprintf("\u03c1 Spearman = %.3f (p = %.3f)",
                            cor_valor_super$estimate, cor_valor_super$p.value)) +
  labs(title = "Valor de mercado (inicios 2024) frente a supereficiencia CCR-Output\npara los jugadores clasificados como eficientes",
       x = "Valor de mercado (M€, inicios 2024, escala log)",
       y = "Supereficiencia CCR-Output", color = "Perfil") +
  theme_minimal()
print(fig_5_10)
ggsave(file.path(dir_resultados, "Figura_5_10_valor_mercado_vs_supereficiencia.png"), fig_5_10, width = 9, height = 7, dpi = 300)

# ---- 14. EXPORTACIÓN DE RESULTADOS ----
resultados <- data.frame(
  Nombre = datos$Nombre,
  Club = datos$Club,
  Posicion = datos$Posicion,
  Minutos = datos$Minutos,
  Eff_CCR = round(datos$Eff_CCR, 4),
  Eff_BCC = round(datos$Eff_BCC, 4),
  Eff_Escala = round(eff_escala, 4),
  SuperEff_CCR = round(super_eff_normalizada, 4)
) %>% arrange(desc(Eff_CCR))

write.csv(resultados, file.path(dir_resultados, "resultados_dea.csv"), row.names = FALSE)
cat("\nResultados exportados a resultados_dea.csv\n")
cat("Todas las figuras (5.1 a 5.10) se han guardado en:\n", dir_resultados, "\n")
cat("CCR mínimo:", min(eff_ccr_normalizada), "\n")
cat("BCC mínimo:", min(eff_bcc_normalizada), "\n")
cat("CCR media:", mean(eff_ccr_normalizada), "\n")
cat("BCC media:", mean(eff_bcc_normalizada), "\n")
cat("Eficiencia de escala:", mean(eff_escala), "\n")
cat("Eficientes CCR:", sum(eff_ccr_normalizada >= 0.9999), "\n")
cat("Eficientes BCC:", sum(eff_bcc_normalizada >= 0.9999), "\n")
cat("H3 - Spearman BCC y puntos:", unname(cor_pts_bcc$estimate),
    "p =", cor_pts_bcc$p.value, "\n")

# ============================================================
# FIN DEL SCRIPT
# ============================================================
