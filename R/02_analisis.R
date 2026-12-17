# 02_analisis.R ---------------------------------------------------
# Salario real en Argentina (dic-2016 = 100): índice de salarios del
# INDEC deflactado por el IPC nacional. Requiere correr antes
# 01_descarga_datos.R.

library(tidyverse)

# 1. Datos -------------------------------------------------------
ipc      <- read_csv("data/ipc_nacional.csv")
salarios <- read_csv("data/indice_salarios.csv")

mes_base <- as.Date("2016-12-01")

# Lleva una serie a mes_base = 100 y la deflacta por el IPC
rebase_real <- function(x, ipc, fecha, base) {
  (x / x[fecha == base]) / (ipc / ipc[fecha == base]) * 100
}

# 2. Salario real total ------------------------------------------
datos <- salarios |>
  select(indice_tiempo, indice_salarios) |>
  inner_join(ipc, by = "indice_tiempo") |>
  filter(indice_tiempo >= mes_base) |>
  mutate(
    sal_100      = indice_salarios / indice_salarios[indice_tiempo == mes_base] * 100,
    ipc_100      = ipc_ng_nacional / ipc_ng_nacional[indice_tiempo == mes_base] * 100,
    salario_real = sal_100 / ipc_100 * 100
  )

# Control: el mes base debe valer 100 en las tres series
stopifnot(all.equal(datos$salario_real[1], 100))

# 3. Resumen anual -----------------------------------------------
resumen_anual <- datos |>
  mutate(anio = year(indice_tiempo)) |>
  filter(anio > 2016) |>
  group_by(anio) |>
  summarise(salario_real_prom = round(mean(salario_real), 1),
            meses = n())

write_csv(resumen_anual, "output/resumen_anual.csv")

# 4. Gráfico 1: salarios, precios y salario real ------------------
datos_largo <- datos |>
  select(indice_tiempo, Salarios = sal_100, Precios = ipc_100,
         `Salario real` = salario_real) |>
  pivot_longer(-indice_tiempo, names_to = "serie", values_to = "valor")

g1 <- ggplot(datos_largo, aes(indice_tiempo, valor, color = serie)) +
  geom_line(linewidth = 1) +
  scale_y_log10() +
  labs(title = "Salarios, precios y salario real",
       subtitle = "Argentina, diciembre 2016 = 100 (escala logarítmica)",
       x = NULL, y = "Índice", color = NULL,
       caption = "Fuente: INDEC, vía datos.gob.ar") +
  theme_minimal()

ggsave("output/salarios_vs_ipc.png", g1, width = 9, height = 5, dpi = 150)

# 5. Gráfico 2: salario real por sector ---------------------------
sectores <- salarios |>
  select(indice_tiempo,
         `Total (INDEC)`         = indice_salarios,
         `Privado registrado`    = indice_salarios_registrado_sector_privado,
         `Público registrado`    = indice_salarios_registrado_sector_publico,
         `Privado no registrado` = indice_salarios_no_registrado_sector_privado) |>
  inner_join(ipc, by = "indice_tiempo") |>
  filter(indice_tiempo >= mes_base) |>
  mutate(across(-c(indice_tiempo, ipc_ng_nacional),
                ~ rebase_real(.x, ipc_ng_nacional, indice_tiempo, mes_base))) |>
  select(-ipc_ng_nacional) |>
  pivot_longer(-indice_tiempo, names_to = "sector", values_to = "salario_real")

g2 <- ggplot(sectores, aes(indice_tiempo, salario_real, color = sector)) +
  geom_line(linewidth = 1) +
  labs(title = "Salario real por sector",
       subtitle = "Diciembre 2016 = 100",
       x = NULL, y = "Salario real", color = NULL,
       caption = "Fuente: INDEC, vía datos.gob.ar") +
  theme_minimal()

ggsave("output/salario_real_sectores.png", g2, width = 9, height = 5, dpi = 150)

