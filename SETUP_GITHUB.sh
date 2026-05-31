#!/bin/bash
# =============================================================
#  GUÍA: Subir el proyecto a GitHub por primera vez
#  Ejecuta estos comandos en tu terminal, en orden
# =============================================================

# ── PASO 1: Organiza los archivos en esta estructura ──────────
#
#   ecommerce-purchase-prediction/
#   ├── README.md
#   ├── .gitignore
#   ├── requirements.txt
#   ├── notebooks/
#   │   └── Proyecto.ipynb        ← limpia los outputs primero*
#   └── data/
#       └── ModelRawDataset.csv

# * Para limpiar outputs del notebook antes de subir:
#   En Jupyter: Kernel → Restart & Clear Output → guardar
#   O por terminal:
#   jupyter nbconvert --clear-output --inplace notebooks/Proyecto.ipynb


# ── PASO 2: Inicializa git en la carpeta del proyecto ─────────
cd ecommerce-purchase-prediction
git init
git branch -M main


# ── PASO 3: Agrega todos los archivos ─────────────────────────
git add .
git status   # verifica que todo esté correcto


# ── PASO 4: Primer commit ─────────────────────────────────────
git commit -m "feat: primera entrega - EDA, modelos y análisis de resultados"


# ── PASO 5: Crea el repositorio en GitHub ─────────────────────
# Ve a https://github.com/new y crea un repo llamado:
#   ecommerce-purchase-prediction
# NO inicialices con README ni .gitignore (ya los tienes localmente)


# ── PASO 6: Conecta con GitHub y sube ─────────────────────────
git remote add origin https://github.com/TU_USUARIO/ecommerce-purchase-prediction.git
git push -u origin main


# ── PASO 7 (opcional): Etiqueta la entrega ────────────────────
git tag -a v1.0 -m "Primera entrega UAO 2026-1S"
git push origin v1.0


# =============================================================
#  COMMITS FUTUROS (flujo normal)
# =============================================================
# git add .
# git commit -m "descripción del cambio"
# git push
