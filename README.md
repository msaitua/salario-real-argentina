# Salario real en Argentina (2016-2026)

¿Cómo evolucionó el poder adquisitivo de los salarios en Argentina desde
diciembre de 2016? Análisis en R con datos oficiales del INDEC.

![Salario real por sector](output/salario_real_sectores.png)

## Datos
- **IPC nacional, nivel general** (INDEC, base dic-2016 = 100).
- **Índice de salarios** (INDEC, base oct-2016 = 100): total, registrado
  privado, registrado público y privado no registrado.
- Fuente: API de series de tiempo de datos.gob.ar. Descarga del 17/12/2026.
- Período en común: diciembre de 2016 a agosto de 2026.

## Metodología
1. Ambos índices se llevan a **diciembre de 2016 = 100**.
2. Salario real = índice de salarios / IPC.

![Salarios, precios y salario real](output/salarios_vs_ipc.png)

## Hallazgos
- Según el índice total, el salario real alcanzó su **máximo en agosto de
  2017 (105)** y su **mínimo en marzo de 2024 (62,1)**: una caída de ~41%.
- Desde entonces se recuperó parcialmente: **79,0 en agosto de 2026**,
  todavía ~21% por debajo de diciembre de 2016.
- Los sectores registrados (privado y público) cayeron de forma sostenida
  hasta 2023 y tuvieron una caída fuerte entre fines de 2023 y comienzos de
  2024. El sector público se recuperó menos que el privado.
- La recuperación del índice total estuvo impulsada en buena parte por el
  **privado no registrado**, que pasó de un mínimo de **36,0 (abril de 2024)**
  a **94,8 (agosto de 2026)**, casi el nivel de diciembre de 2016. Los
  sectores registrados siguen más lejos de ese nivel.

## Limitaciones
- Son índices agregados: no miden el poder adquisitivo de una persona o un
  hogar concretos.
- El índice del sector no registrado se estima con encuestas y se publica
  con rezago; sus valores pueden revisarse y su temporalidad respecto del
  IPC debe tomarse con cautela.
- El análisis describe qué ocurrió, no por qué.

## Cómo reproducirlo
1. `R/01_descarga_datos.R` descarga las series a `data/`.
2. `R/02_analisis.R` genera los gráficos y tablas en `output/`.

Requiere R y el paquete `tidyverse`.