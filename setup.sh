#!/bin/bash
# =============================================================
# Setup: Proyecto Librerías de Apuestas Deportivas
# =============================================================
set -e

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
VENV_DIR="$PROJECT_DIR/.venv"
PYTHON=python3

echo ""
echo "🎯  Sports Betting Libraries - Setup"
echo "======================================"

# 1. Crear virtualenv si no existe
if [ ! -d "$VENV_DIR" ]; then
    echo "📦  Creando entorno virtual..."
    $PYTHON -m venv "$VENV_DIR"
fi

# 2. Activar virtualenv
source "$VENV_DIR/bin/activate"
echo "✅  Entorno virtual activado: $VENV_DIR"

# 3. Actualizar pip
echo "⬆️   Actualizando pip..."
pip install --upgrade pip --quiet

# 4. Instalar dependencias
echo "📚  Instalando dependencias (esto puede tardar unos minutos)..."
pip install -r "$PROJECT_DIR/requirements.txt" --quiet

echo ""
echo "✅  Instalación completada!"
echo ""
echo "📓  Iniciando JupyterLab..."
echo "     URL: http://localhost:8888"
echo "     Para salir: Ctrl+C"
echo ""

# 5. Lanzar JupyterLab
cd "$PROJECT_DIR"
jupyter lab --no-browser --port=8888 2>/dev/null || \
jupyter notebook --no-browser --port=8888
