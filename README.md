# Robot Framework Labs — Pruebas de API y UI con CI/CD

Proyecto de automatización de pruebas con [Robot Framework](https://robotframework.org/)
que cubre pruebas de **API** (contra `reqres.in`) y pruebas de **UI** (contra `saucedemo.com`),
ejecutadas automáticamente en un pipeline de **GitHub Actions**.

## Estructura del proyecto

```
robotframework-labs/
├── api/
│   └── 06_api_tests.robot          # Casos de prueba de API (GET, POST, 404)
├── ui/
│   ├── 04_login.robot              # Login UI con keywords propios
│   └── 05_login_dtt.robot          # Login UI con Test Template (data-driven)
├── login_page.resource             # Keywords y locators reutilizables de login
├── 07_regresion_completa.robot     # Suite integradora API + UI (regresion)
├── requirements.txt                # Dependencias de Python
├── .github/workflows/
│   └── roboto-tests.yml            # Pipeline de CI/CD (GitHub Actions)
└── README.md
```

## Requisitos previos

- Python 3.11 o superior
- Google Chrome instalado (necesario para las pruebas de UI)

## Instalación

1. Clona el repositorio:
   ```bash
   git clone <url-del-repo>
   cd robotframework-labs
   ```

2. (Recomendado) Crea y activa un entorno virtual:
   ```bash
   python -m venv venv
   # Windows
   venv\Scripts\activate
   # Linux / macOS
   source venv/bin/activate
   ```

3. Instala las dependencias:
   ```bash
   pip install -r requirements.txt
   ```

## Ejecución de las pruebas

Ejecutar **todas** las suites:
```bash
robot --outputdir resultados .
```

Ejecutar solo las pruebas de **API**:
```bash
robot --outputdir resultados/api api
```

Ejecutar solo las pruebas de **UI**:
```bash
robot --outputdir resultados/ui ui
```

Ejecutar la **suite de regresion** (API + UI):
```bash
robot --outputdir resultados/regresion 07_regresion_completa.robot
```

Ejecutar solo los casos etiquetados con el tag `regresion`:
```bash
robot --include regresion --outputdir resultados/regresion .
```

## Ver los reportes

Cada ejecución genera, dentro de la carpeta indicada en `--outputdir`:

- **`report.html`** → resumen visual con estadísticas (aprobados / fallidos).
- **`log.html`** → detalle paso a paso de cada keyword (ideal para depurar).
- **`output.xml`** → datos crudos de la ejecución.

Para abrirlos:
```bash
# Windows
start resultados/report.html
# Linux / macOS
open resultados/report.html
```

## Pipeline de CI/CD (GitHub Actions)

El workflow [`roboto-tests.yml`](.github/workflows/roboto-tests.yml) se ejecuta
automáticamente en cada `push` o `pull_request` a la rama `main`, y realiza:

1. Checkout del código.
2. Configuración de Python 3.11.
3. Instalación de dependencias.
4. Instalación de `xvfb` (pantalla virtual para correr el navegador en el servidor).
5. Ejecución de las pruebas de API.
6. Ejecución de las pruebas de UI (con `xvfb`).
7. Ejecución de la suite de regresión (API + UI).
8. Publicación de los reportes como **artefacto** descargable (`reporte-robot-framework`).

### Cómo ver el reporte en GitHub

1. Ve a la pestaña **Actions** del repositorio.
2. Abre la ejecución más reciente de **"Robot Framework CI"**.
3. En la sección **Artifacts**, descarga **`reporte-robot-framework`**.
4. Descomprime el `.zip` y abre el `report.html` de la carpeta que quieras revisar.
