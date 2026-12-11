
library(ggplot2)
library(dplyr)
library(scales)

AZUL <- "#205080"
ORO <- "#8a6d1f"

dir.create("figuras", showWarnings = FALSE)

guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(
    file.path("figuras", paste0(nombre, ".png")),
    p, width = width, height = height, dpi = 150, bg = "white"
  )
}

ventas <- read.csv("data/ventas_diarias.csv")
cat("Dimensiones:", nrow(ventas), ncol(ventas), "\n")

dias_region <- ventas |>
  count(region) |>
  mutate(prop = n / sum(n))

dias_sucursal <- ventas |>
  count(sucursal) |>
  mutate(prop = n / sum(n))

cat("\nFrecuencia por región:\n")
print(dias_region)

cat("\nFrecuencia por sucursal:\n")
print(dias_sucursal)

stopifnot(
  nrow(ventas) == 280,
  sum(dias_region$n) == 280,
  sum(dias_sucursal$n) == 280,
  isTRUE(all.equal(sum(dias_region$prop), 1)),
  isTRUE(all.equal(sum(dias_sucursal$prop), 1))
)

p <- ggplot(dias_region, aes(x = reorder(region, -n), y = n)) +
  geom_col(fill = AZUL) +
  scale_y_continuous(limits = c(0, 200)) +
  labs(
    title = "Días registrados por región",
    x = "Región",
    y = "Días registrados"
  ) +
  theme_minimal()

guardar(p, "barras_dias_region")

p <- ggplot(dias_sucursal, aes(x = n, y = reorder(sucursal, n))) +
  geom_col(fill = AZUL) +
  scale_x_continuous(limits = c(0, 60)) +
  labs(
    title = "Días registrados por sucursal",
    x = "Días registrados",
    y = "Sucursal"
  ) +
  theme_minimal()

guardar(p, "barras_dias_sucursal", 8, 4)

volumen_region <- ventas |>
  group_by(region) |>
  summarise(ventas_usd = sum(ventas), .groups = "drop") |>
  arrange(desc(ventas_usd))

volumen_sucursal <- ventas |>
  group_by(sucursal) |>
  summarise(ventas_usd = sum(ventas), .groups = "drop") |>
  arrange(desc(ventas_usd))

comparacion <- ventas |>
  group_by(region) |>
  summarise(
    dias = n(),
    ventas_usd = sum(ventas),
    .groups = "drop"
  ) |>
  mutate(
    porcentaje_dias = 100 * dias / sum(dias),
    porcentaje_volumen = 100 * ventas_usd / sum(ventas_usd),
    venta_media_por_dia = ventas_usd / dias
  )

p <- ggplot(
  volumen_region,
  aes(x = reorder(region, -ventas_usd), y = ventas_usd)
) +
  geom_col(fill = ORO) +
  scale_y_continuous(
    labels = label_comma(),
    expand = expansion(mult = c(0, 0.05))
  ) +
  labs(
    title = "Ventas totales por región",
    x = "Región",
    y = "Ventas (USD)"
  ) +
  theme_minimal()

guardar(p, "barras_volumen_region")

p <- ggplot(
  volumen_sucursal,
  aes(x = ventas_usd, y = reorder(sucursal, ventas_usd))
) +
  geom_col(fill = ORO) +
  scale_x_continuous(
    labels = label_comma(),
    expand = expansion(mult = c(0, 0.05))
  ) +
  labs(
    title = "Ventas totales por sucursal",
    x = "Ventas (USD)",
    y = "Sucursal"
  ) +
  theme_minimal()

guardar(p, "barras_volumen_sucursal", 8, 4)

p <- ggplot(dias_region, aes(x = "", y = n, fill = region)) +
  geom_col(width = 1) +
  geom_text(
    aes(label = percent(prop, accuracy = 0.1)),
    position = position_stack(vjust = 0.5)
  ) +
  coord_polar(theta = "y") +
  scale_fill_manual(values = c(AZUL, ORO)) +
  labs(
    title = "Proporción de días registrados por región",
    fill = "Región"
  ) +
  theme_void() +
  theme(
    plot.title = element_text(hjust = 0.5)
  )

guardar(p, "pastel_dias_region", 6, 5)

volumen_sucursal <- volumen_sucursal |>
  mutate(prop = ventas_usd / sum(ventas_usd))

p <- ggplot(
  volumen_sucursal,
  aes(x = "", y = ventas_usd, fill = sucursal)
) +
  geom_col(width = 1) +
  geom_text(
    aes(label = percent(prop, accuracy = 0.1)),
    position = position_stack(vjust = 0.5),
    size = 3
  ) +
  coord_polar(theta = "y") +
  labs(
    title = "Participación de ventas por sucursal (USD)",
    fill = "Sucursal"
  ) +
  theme_void() +
  theme(
    plot.title = element_text(hjust = 0.5)
  )

guardar(p, "pastel_volumen_sucursal", 7, 5)

cat("\nVolumen por región (USD):\n")
print(volumen_region)

cat("\nVolumen por sucursal (USD):\n")
print(volumen_sucursal)

cat("\nComparación días vs. volumen:\n")
print(comparacion)

cat(
  "\nRegión con más registros:",
  comparacion$region[which.max(comparacion$dias)]
)

cat(
  "\nRegión con mayor venta media por registro:",
  comparacion$region[which.max(comparacion$venta_media_por_dia)],
  "\n"
)

cat("\nListo: se guardaron 6 gráficos en figuras/\n")

 