# Predicción de Compra en E-commerce

**Aprendizaje Automático · Maestría en IA y Ciencia de Datos · UAO 2026-1S**

> Modelo de clasificación binaria para predecir si un usuario de e-commerce realizará una compra después de sus primeras dos sesiones en el sitio web.

---

## 👥 Integrantes

- Diego Fernando Teuta Henao
- John Deivi Riascos Portilla
- Luis Santiago Osorio Ortiz

---

## Descripción del Problema

En e-commerce, la gran mayoría de los usuarios no convierte en su primera visita. Este proyecto busca identificar tempranamente qué usuarios tienen alta probabilidad de comprar en visitas futuras, utilizando únicamente el comportamiento observado durante sus primeras dos sesiones.

**Variable objetivo:** `target_compra`
- `1` → El usuario realizó al menos una compra después de sus primeras dos sesiones
- `0` → El usuario no compró

**Aplicaciones directas:**
- Personalizar ofertas en tiempo real (descuentos, pop-ups, recomendaciones)
- Optimizar presupuesto publicitario con retargeting focalizado
- Reducir el abandono de carrito con intervenciones oportunas

---

## 📊 Dataset

**Fuente:** [Google Analytics 4 Public Dataset — BigQuery](https://console.cloud.google.com/marketplace/product/obfuscated-ga4-data-demo/obfuscated-ga4-data-demo)
`bigquery-public-data.ga4_obfuscated_sample_ecommerce`

- **18,001 usuarios** con más de 2 sesiones registradas (periodo 2020–2021)
- **12 variables** construidas mediante pipeline SQL en BigQuery

### Variables del dataset

| Variable | Tipo | Descripción |
|---|---|---|
| `total_engagement_segs` | Numérico | Tiempo total de engagement en segundos |
| `avg_duracion_sesion` | Numérico | Duración promedio de sesión en segundos |
| `sesion_engaged` | Binario | Si al menos una sesión fue engaged (1/0) |
| `total_view_item` | Entero | Número de veces que vio productos |
| `total_add_to_cart` | Entero | Número de veces que agregó al carrito |
| `compro_en_primeras_k` | Binario | Si compró dentro de las primeras 2 sesiones |
| `latest_ecommerce_progress` | Entero (1–4) | Paso más avanzado del funnel de conversión |
| `total_pageviews` | Entero | Total de páginas vistas |
| `last_device` | Categórico | Último dispositivo usado (mobile/desktop/tablet) |
| `first_source` | Categórico | Canal de origen de la primera visita |
| `target_compra` | Binario | **Variable objetivo** |

### Desbalance de clases

| Clase | Proporción |
|---|---|
| No compró (0) | 91.3% |
| Compró (1) | 8.7% |

Se utilizó `class_weight='balanced'` y se priorizaron métricas F1 y ROC-AUC.

---

## Modelos Entrenados

| Modelo | Accuracy | F1 (clase 1) | Precision (1) | Recall (1) | ROC-AUC |
|---|---|---|---|---|---|
| Regresión Logística | — | **0.3026** | — | — | — |
| Árbol de Decisión | — | — | — | **0.7853** | — |
| SVM (kernel RBF) | — | — | — | — | **0.7585** |

> _Actualiza esta tabla con los valores exactos al correr el notebook._

### ✅ Modelo Seleccionado: Árbol de Decisión

En el contexto de publicidad digital, el costo de un **Falso Negativo** (no activar a un cliente con intención real de compra) supera al de un **Falso Positivo**. Por eso se priorizó **Recall** sobre Precision, eligiendo el Árbol de Decisión como modelo principal.

---

## Estructura del Repositorio

```
ecommerce-purchase-prediction/
│
├── README.md
├── .gitignore
├── requirements.txt
│
├── notebooks/
│   └── Proyecto.ipynb          ← Análisis completo y modelos
│
└── data/
    └── ModelRawDataset.csv     ← Dataset procesado (sin user_pseudo_id)
```

## Contexto Académico

Pimer proyecto desarrollado para el curso de **Aprendizaje Automático** de la Maestría en IA y Ciencia de Datos — **Universidad Autónoma de Occidente (UAO)**, semestre 2026-1S.
