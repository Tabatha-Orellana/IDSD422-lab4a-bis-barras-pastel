
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

AZUL, ORO = "#205080", "#8a6d1f"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    ventas = pd.read_csv("data/ventas_diarias.csv")
    print("Dimensiones:", ventas.shape)

    dias_region = ventas["region"].value_counts()
    dias_sucursal = ventas["sucursal"].value_counts()

    tabla_region = pd.DataFrame({
        "dias": dias_region,
        "proporcion": dias_region / len(ventas)
    })

    tabla_sucursal = pd.DataFrame({
        "dias": dias_sucursal,
        "proporcion": dias_sucursal / len(ventas)
    })

    print("\nFrecuencia por región:\n", tabla_region.to_string())
    print("\nFrecuencia por sucursal:\n", tabla_sucursal.to_string())
    print("\nTotales región:\n", tabla_region.sum().to_string())
    print("\nTotales sucursal:\n", tabla_sucursal.sum().to_string())

    assert len(ventas) == 280
    assert tabla_region["dias"].sum() == tabla_sucursal["dias"].sum() == 280
    assert abs(tabla_region["proporcion"].sum() - 1) < 1e-10
    assert abs(tabla_sucursal["proporcion"].sum() - 1) < 1e-10

    fig, ax = plt.subplots(figsize=(7, 4))
    dias_region.sort_values(ascending=False).plot.bar(ax=ax, color=AZUL)
    ax.set(
        title="Días registrados por región",
        xlabel="Región",
        ylabel="Días registrados",
        ylim=(0, 200)
    )
    ax.tick_params(axis="x", rotation=0)
    guardar(fig, "barras_dias_region")

    fig, ax = plt.subplots(figsize=(8, 4))
    dias_sucursal.sort_values().plot.barh(ax=ax, color=AZUL)
    ax.set(
        title="Días registrados por sucursal",
        xlabel="Días registrados",
        ylabel="Sucursal",
        xlim=(0, 60)
    )
    guardar(fig, "barras_dias_sucursal")

    volumen_region = ventas.groupby("region")["ventas"].sum().sort_values(ascending=False)
    volumen_sucursal = ventas.groupby("sucursal")["ventas"].sum().sort_values()

    comparacion = ventas.groupby("region").agg(
        dias=("ventas", "size"),
        ventas_usd=("ventas", "sum")
    )

    comparacion["porcentaje_dias"] = 100 * comparacion["dias"] / len(ventas)
    comparacion["porcentaje_volumen"] = 100 * comparacion["ventas_usd"] / ventas["ventas"].sum()
    comparacion["venta_media_por_dia"] = comparacion["ventas_usd"] / comparacion["dias"]

    formato_usd = FuncFormatter(lambda x, pos: f"{x:,.0f}")

    fig, ax = plt.subplots(figsize=(7, 4))
    volumen_region.plot.bar(ax=ax, color=ORO)
    ax.set(
        title="Ventas totales por región",
        xlabel="Región",
        ylabel="Ventas (USD)"
    )
    ax.set_ylim(bottom=0)
    ax.yaxis.set_major_formatter(formato_usd)
    ax.tick_params(axis="x", rotation=0)
    guardar(fig, "barras_volumen_region")

    fig, ax = plt.subplots(figsize=(8, 4))
    volumen_sucursal.plot.barh(ax=ax, color=ORO)
    ax.set(
        title="Ventas totales por sucursal",
        xlabel="Ventas (USD)",
        ylabel="Sucursal"
    )
    ax.set_xlim(left=0)
    ax.xaxis.set_major_formatter(formato_usd)
    guardar(fig, "barras_volumen_sucursal")

    fig, ax = plt.subplots(figsize=(6, 5))
    dias_region.plot.pie(
        ax=ax,
        autopct="%.1f%%",
        startangle=90,
        colors=[AZUL, ORO],
        ylabel=""
    )
    ax.set_title("Proporción de días registrados por región")
    guardar(fig, "pastel_dias_region")

    fig, ax = plt.subplots(figsize=(7, 5))
    volumen_sucursal.sort_values(ascending=False).plot.pie(
        ax=ax,
        autopct="%.1f%%",
        startangle=90,
        ylabel=""
    )
    ax.set_title("Participación de ventas por sucursal (USD)")
    guardar(fig, "pastel_volumen_sucursal")

    print("\nVolumen por región (USD):\n", volumen_region.to_string())
    print("\nVolumen por sucursal (USD):\n", volumen_sucursal.to_string())
    print("\nComparación días vs. volumen:\n", comparacion.round(2).to_string())

    print("\nRegión con más registros:", comparacion["dias"].idxmax())
    print("Región con mayor venta media por registro:", comparacion["venta_media_por_dia"].idxmax())
    print(f"\nListo: se guardaron 6 gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()
