# 01_descarga_datos.R ---------------------------------------------
# Descarga las series de INDEC desde la API de series de tiempo
# de datos.gob.ar y guarda una copia local en data/.
# Última descarga: 17/12/2026

library(tidyverse)

dir.create("data", showWarnings = FALSE)
dir.create("output", showWarnings = FALSE)

api <- "https://apis.datos.gob.ar/series/api/series/"

# IPC nacional, nivel general (INDEC, base dic-2016 = 100)
url_ipc <- paste0(api, "?ids=145.3_INGNACNAL_DICI_M_15&format=csv&limit=1000")
read_csv(url_ipc) |> write_csv("data/ipc_nacional.csv")

# Índice de salarios (INDEC, base oct-2016 = 100): total, registrado,
# registrado privado, registrado público y no registrado privado
url_sal <- paste0(
  api,
  "?ids=149.1_TL_INDIIOS_OCTU_0_21,149.1_TL_REGIADO_OCTU_0_16,",
  "149.1_SOR_PRIADO_OCTU_0_25,149.1_SOR_PUBICO_OCTU_0_14,",
  "149.1_SOR_PRIADO_OCTU_0_28",
  "&format=csv&limit=1000"
)
read_csv(url_sal) |> write_csv("data/indice_salarios.csv")

message("Descarga completa. Archivos en data/")
