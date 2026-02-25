# 🎯 Sports Betting Libraries — Exploración y Comparativa en Python

> **Objetivo principal:** Este proyecto tiene como fin explorar, documentar y comparar las principales **librerías de Python disponibles para el análisis de apuestas deportivas**. No es un sistema de apuestas en producción, sino una guía práctica y estructurada para entender qué herramientas existen, qué problema resuelve cada una y cómo integrarlas en proyectos de análisis cuantitativo deportivo.

---

## 🧭 Motivación

El ecosistema de Python para apuestas deportivas está disperso: existen librerías para convertir cuotas, otras para hacer backtesting de estrategias, clientes para exchanges como Betfair, y herramientas matemáticas para gestión de bankroll. Sin embargo, no existe un lugar centralizado que las compare y muestre cómo usarlas de manera integral.

Este proyecto llena ese vacío con **6 notebooks progresivos** que cubren desde los fundamentos matemáticos hasta el uso de APIs de apuestas en tiempo real.

---

## 📚 Librerías cubiertas

| Librería | Instalación | Propósito | Complejidad |
|---|---|---|---|
| [`pybettor`](https://pypi.org/project/pybettor/) | `pip install pybettor` | Conversión de cuotas entre formatos y Criterio de Kelly | ⭐ Básico |
| [`sports-betting`](https://github.com/georgedouzas/sports-betting) | `pip install sports-betting` | DataLoaders de ligas, backtesting de estrategias, clasificadores ML | ⭐⭐ Intermedio |
| [`betfairlightweight`](https://betfairlightweight.readthedocs.io/) | `pip install betfairlightweight` | Cliente oficial para la API de Betfair Exchange | ⭐⭐⭐ Avanzado |
| `numpy` / `pandas` / `scipy` | `pip install numpy pandas scipy` | Implementaciones matemáticas manuales, análisis estadístico | ⭐ Básico |
| `scikit-learn` | `pip install scikit-learn` | Modelos de clasificación para predicción de resultados | ⭐⭐ Intermedio |
| `matplotlib` / `seaborn` / `plotly` | incluidas | Visualización de cuotas, bankroll, distribuciones | ⭐ Básico |

---

## 📓 Notebooks — Descripción detallada

### `01_conversion_de_cuotas.ipynb` — Formatos y Probabilidades

**Librerías:** `pybettor`, `numpy`, `pandas`

Punto de entrada del proyecto. Explica y demuestra los tres formatos de cuotas más usados en el mundo y sus conversiones matemáticas.

**Ejemplos incluidos:**

- Tabla completa Decimal → Americana → Fraccional (cuotas 1.50 a 10.00)
- Conversión inversa: Americana (+150, -200) → Decimal
- Cálculo del **Hold/Vig** (margen de la casa) sobre un partido de fútbol real
- Cálculo de **cuota justa** una vez removido el margen
- Comparación entre la implementación manual y `pybettor`
- Gráficos: curva cuota↔probabilidad, hold por tipo de mercado

**Conceptos clave:** probabilidad implícita, overround, fair odds

---

### `02_kelly_criterion.ipynb` — Gestión Óptima de Bankroll

**Librerías:** `pybettor`, `numpy`, `matplotlib`

Uno de los conceptos más importantes en apuestas cuantitativas: el **Criterio de Kelly**, que determina matemáticamente cuánto apostar para maximizar el crecimiento a largo plazo del bankroll.

**Ejemplos incluidos:**

- Implementación matemática desde cero de la fórmula Kelly
- Comparación Kelly 100%, 50% y 25% (fraccionado)
- Tabla de 6 escenarios reales (tenis, fútbol, basket, béisbol) con EV y recomendación
- **Simulación de 300 apuestas** comparando Kelly vs flat betting
- Gráfico de evolución del bankroll (escala logarítmica)
- Gráfico de Kelly% y EV% en función del nivel de probabilidad

**Conceptos clave:** Expected Value (EV), Kelly fraccionado, volatilidad de bankroll, value bet

---

### `03_sports_betting_lib.ipynb` — Backtesting con `sports-betting`

**Librerías:** `sports-betting`, `scikit-learn`, `pandas`

Exploración de la librería `sports-betting` (`sportsbet`), que ofrece una interfaz tipo scikit-learn para desarrollar, probar y evaluar estrategias de apuestas sobre datos históricos de fútbol.

**Ejemplos incluidos:**

- Exploración del `SoccerDataLoader` y sus parámetros disponibles
- Carga de datos históricos de la Premier League (2022-2023)
- Uso de `ClassifierBettor` con `RandomForestClassifier`
- Backtesting con cross-validation temporal (5-fold CV)
- Implementación manual de **detección de value bets** sobre 100 partidos
- Scatter plot: probabilidad del modelo vs probabilidad implícita del mercado

**Conceptos clave:** backtesting, train/test split temporal, clasificadores de resultados

---

### `04_betfair_api.ipynb` — Betfair Exchange con `betfairlightweight`

**Librerías:** `betfairlightweight`, `pandas`

Introducción completa a Betfair Exchange, el mayor mercado de apuestas peer-to-peer del mundo. El notebook incluye un **modo demo completo que funciona sin credenciales**.

**Ejemplos incluidos:**

- Configuración del cliente (credenciales vía variables de entorno)
- Login y manejo de sesión
- `list_events()`: listar partidos de fútbol disponibles en las próximas 24h
- `list_market_catalogue()`: obtener metadata de mercados
- `list_market_book()`: cuotas actuales (back/lay) de un mercado
- Simulación del **libro de órdenes** de un partido (modo demo)
- Tabla comparativa: Exchange vs Sportsbook tradicional
- Mapa completo de la API: `place_orders`, `cancel_orders`, `list_cleared_orders`, streaming

**Conceptos clave:** back bet, lay bet, comisión, liquidez, best available odds

> ⚠️ Para usar la API real se necesita cuenta en Betfair + certificados SSL + App Key. El notebook es completamente funcional en modo demo sin ninguna credencial.

---

### `05_arbitrage.ipynb` — Detección de Arbitraje

**Librerías:** `numpy`, `pandas`, `matplotlib`

Implementación matemática completa para detectar y calcular oportunidades de **arbitraje deportivo**: apostar en todos los resultados posibles con diferentes casas de apuestas para garantizar una ganancia sin riesgo.

**Ejemplos incluidos:**

- Ejemplo 1: Partido de tenis en 2 sportsbooks → **arbitraje detectado**
- Ejemplo 2: Partido de fútbol 1X2 en 3 sportsbooks → **arbitraje detectado**
- Ejemplo 3: Cuotas de una sola casa → sin arbitraje
- Clase `DetectorArbitraje` con cálculo de profit% y stakes óptimos por resultado
- **Escáner de 50 mercados** simulados con detección automática
- Gráficos: barras de suma de probabilidades y distribución del overround

**Conceptos clave:** suma de probabilidades implícitas, profit garantizado, stakes proporcionales

---

### `06_comparacion_resumen.ipynb` — Síntesis y Pipeline Completo

**Librerías:** todas

Notebook de cierre. Integra los conceptos de todos los notebooks anteriores en un **pipeline de análisis completo** y genera la comparativa visual entre librerías.

**Ejemplos incluidos:**

- Pipeline end-to-end: cuotas → hold → modelo predictivo → detección de value → Kelly → decisión de apuesta (ejemplo con Real Madrid vs Manchester City)
- Tabla comparativa: facilidad de uso, datos, backtesting, ML, documentación
- Verificación automática de qué librerías están instaladas
- **4 visualizaciones**: comparativa por categoría, curva de aprendizaje, distribución de EV, stack recomendado por perfil de usuario (principiante → profesional)

---

## 🧮 Conceptos matemáticos cubiertos

| Concepto | Descripción | Notebook |
|---|---|---|
| **Cuota Decimal** | Estándar europeo. `2.50` → retornas 2.50x lo apostado | 01 |
| **Cuota Americana** | Estándar USA. `+150` ganas 150 por cada 100 apostados | 01 |
| **Cuota Fraccional** | Estándar UK. `3/2` ganas 3 por cada 2 apostados | 01 |
| **Probabilidad Implícita** | `prob = 1 / cuota_decimal` | 01 |
| **Hold / Vig / Overround** | `hold = Σ(1/cuotaᵢ) - 1` (margen de la casa) | 01, 05 |
| **Fair Odds** | Cuota justa sin margen de la casa | 01 |
| **Expected Value (EV)** | `EV = p × ganancia - (1-p) × pérdida` | 02, 03 |
| **Value Bet** | Apuesta donde EV > 0 (probabilidad real > implícita) | 02, 03 |
| **Criterio de Kelly** | `f* = (b·p - q) / b` — fracción óptima del bankroll | 02 |
| **Kelly Fraccionado** | Kelly × 25-50% para reducir varianza | 02 |
| **Arbitraje** | `Σ(1/cuotaᵢ) < 1` → ganancia garantizada | 05 |
| **Back / Lay (Exchange)** | Back: apostar a que pasa. Lay: apostar a que no pasa | 04 |

---

## 🚀 Inicio rápido

### Opción 1: Setup automático (recomendado)

```bash
cd /ruta/al/proyecto/sports-betting-libs
bash setup.sh
```

Este script crea el virtualenv, instala todas las dependencias y abre JupyterLab automáticamente.

### Opción 2: Instalación manual

```bash
# Crear y activar entorno virtual
python3 -m venv .venv
source .venv/bin/activate       # macOS / Linux
# .venv\Scripts\activate        # Windows

# Instalar dependencias
pip install -r requirements.txt

# Lanzar JupyterLab
jupyter lab
```

### Orden de estudio recomendado

```
01 → 02 → 05 → 03 → 04 → 06
(fundamentos) → (bankroll) → (arbitraje) → (backtesting) → (exchange) → (resumen)
```

---

## 📋 Requisitos del sistema

- **Python**: 3.9 o superior
- **Sistema operativo**: macOS, Linux, Windows
- **Espacio en disco**: ~500 MB (dependencias incluidas)
- **Conexión a internet**: requerida solo para `sports-betting` (descarga datos históricos)
- **Cuenta Betfair**: opcional, solo para el notebook 04 en modo real

---

## ⚠️ Disclaimer

Este proyecto es puramente **educativo y de investigación**. Su objetivo es entender las herramientas disponibles en Python para el análisis cuantitativo de apuestas deportivas, no fomentar ni facilitar el juego.

Las apuestas deportivas conllevan **riesgo real de pérdida económica**. Ningún modelo, estrategia ni librería garantiza ganancias. Si decides apostar dinero real, hazlo con responsabilidad y dentro de los límites legales de tu país.

---

## 📄 Licencia

MIT License — libre para uso educativo y personal.
