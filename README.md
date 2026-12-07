# Experimento de Franck-Hertz

*[English below](#english)*

Análisis de la curva $I_A(U_1)$: suavizado, búsqueda de los mínimos, separación media con su desviación típica, energía de la transición y longitud de onda $\lambda = hc/E$. Se puede trabajar en **MATLAB** o en **Python**.

**Carpetas:** elija la de MATLAB o la de Python; las dos hacen lo mismo.
- `matlab/`: los programas de MATLAB (en `matlab/en/`, con los comentarios en inglés).
- `python/`: los mismos programas en Python, como archivos `.py` y como cuadernos de Jupyter `.ipynb` (en `python/en/`, con los comentarios en inglés), y `requirements.txt` con las librerías.
- `datos/`: datos de ejemplo **simulados** para probar el código antes de la práctica.

**Datos de ejemplo** (`datos/`):

- `curva_neon_ejemplo.csv`: $U_1$ (V) e $I_A$ (unidades arbitrarias), de 0 a 80 V.

Los datos de ejemplo son de **otro sistema** distinto del de la práctica (un tubo de neón en lugar del de mercurio: los mínimos están separados unos 19 V), así que sirven para aprender a usar el código, no para el informe.

**Con sus datos:** guárdelos como CSV con una fila de cabecera y el mismo orden de columnas que los de ejemplo, con los nombres de la tabla, en la misma carpeta que el programa que vaya a usar (`matlab/` o `python/`). Si el programa no los encuentra, usa los de ejemplo y lo dice al empezar.

**Descargar:** botón verde «Code» → «Download ZIP» y descomprima la carpeta.

## Opción 1: MATLAB (carpeta `matlab/`)

| Archivo | Para qué |
|---|---|
| `matlab/analisis_franck_hertz.m` | Mínimos, $\Delta U_i$, media y desviación típica, $E$ en eV y J, y $\lambda$. Sus datos: `curva.csv` (por ejemplo, la exportación del PicoScope pasada a voltios); una curva por temperatura. Si no encuentra bien los mínimos, cambie `suavizado`, `separacion` o `profundidad` al principio. |

**Necesita:** MATLAB R2019a o posterior (usa `readmatrix`), sin toolboxes. Ejecute los programas desde la carpeta `matlab/` (o `matlab/en/`).

## Opción 2: Python (carpeta `python/`, sin MATLAB)

| Archivo | Para qué |
|---|---|
| `python/analisis_franck_hertz.py` y `.ipynb` | El mismo análisis, con `scipy.signal.find_peaks`. |
| `python/en/` | Las mismas versiones con los comentarios en inglés. |

**Librerías** (`python/requirements.txt`): numpy, scipy, matplotlib y jupyter.

**Instalación (una vez):**
1. Instale Python 3.9 o posterior. Lo más sencillo es [Anaconda](https://www.anaconda.com/download), que ya trae casi todo; también vale Python de [python.org](https://www.python.org/downloads/).
2. Abra una terminal (en Windows, *Anaconda Prompt*), entre en la carpeta `python/` del repositorio e instale las librerías:
   ```
   pip install -r requirements.txt
   ```

**Uso:** los archivos `.py` se ejecutan con `python archivo.py` desde la carpeta `python/`. Los cuadernos `.ipynb` se abren con Jupyter (`jupyter notebook` o `jupyter lab` en la carpeta `python/`), con VS Code o subiéndolos a Google Colab; se ejecutan celda a celda (Mayús + Intro).

---

Física Experimental III · Grado en Física · Universidad de Castilla-La Mancha (Toledo). El guion completo de la práctica está en el Campus Virtual.

<a id="english"></a>
# English: Franck-Hertz Experiment

Analysis of the $I_A(U_1)$ curve: smoothing, finding the minima, mean spacing with its standard deviation, transition energy and wavelength $\lambda = hc/E$. You can work in **MATLAB** or in **Python**.

**Folders:** choose the MATLAB one or the Python one; both do the same.
- `matlab/`: the MATLAB programs (in `matlab/en/`, with comments in English).
- `python/`: the same programs in Python, as `.py` files and as Jupyter notebooks `.ipynb` (in `python/en/`, with comments in English), and `requirements.txt` with the libraries.
- `datos/`: **simulated** sample data to try the code before the lab session.

**Sample data** (`datos/`):

- `curva_neon_ejemplo.csv`: $U_1$ (V) and $I_A$ (arbitrary units), from 0 to 80 V.

The sample data come from **a different system** from the one in the lab session (a neon tube instead of the mercury one: the minima are about 19 V apart), so they are for learning to use the code, not for the report.

**With your data:** save them as CSV files with one header row and the same column order as the sample ones, with the names in the table, in the same folder as the program you are going to use (`matlab/` or `python/`). If the program does not find them, it uses the sample data and says so at the start.

**Download:** green “Code” button → “Download ZIP” and unzip the folder.

## Option 1: MATLAB (`matlab/` folder)

| File | Purpose |
|---|---|
| `matlab/en/franck_hertz_analysis.m` | Minima, $\Delta U_i$, mean and standard deviation, $E$ in eV and J, and $\lambda$. Your data: `curva.csv` (for example, the PicoScope export converted to volts); one curve per temperature. If the minima are not found properly, change `suavizado`, `separacion` or `profundidad` at the top. |

**Requires:** MATLAB R2019a or later (it uses `readmatrix`), no toolboxes. Run the programs from the `matlab/` folder (or `matlab/en/`).

## Option 2: Python (`python/` folder, without MATLAB)

| File | Purpose |
|---|---|
| `python/en/franck_hertz_analysis.py` and `.ipynb` | The same analysis, with `scipy.signal.find_peaks`. |
| `python/` | Spanish versions. |

**Libraries** (`python/requirements.txt`): numpy, scipy, matplotlib and jupyter.

**Installation (once):**
1. Install Python 3.9 or later. The easiest option is [Anaconda](https://www.anaconda.com/download), which already includes almost everything; Python from [python.org](https://www.python.org/downloads/) also works.
2. Open a terminal (on Windows, *Anaconda Prompt*), go into the `python/` folder of the repository and install the libraries:
   ```
   pip install -r requirements.txt
   ```

**Usage:** the `.py` files run with `python file.py` from the `python/` folder. The `.ipynb` notebooks open with Jupyter (`jupyter notebook` or `jupyter lab` in the `python/` folder), with VS Code or by uploading them to Google Colab; run them cell by cell (Shift + Enter).

---

Experimental Physics III · BSc in Physics · University of Castilla-La Mancha (Toledo). The full lab script is on the Virtual Campus.
