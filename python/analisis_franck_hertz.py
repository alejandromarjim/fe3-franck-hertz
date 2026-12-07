# Franck-Hertz: minimos de la corriente, potencial de excitacion y longitud de onda
# Fisica Experimental III - UCLM. Version en Python de analisis_franck_hertz.m
# Necesita: numpy, scipy, matplotlib
import os
import numpy as np
import matplotlib.pyplot as plt
from scipy.signal import find_peaks

CARPETAS = ['.', '..', os.path.join('..', 'datos'),
            os.path.join('..', '..'), os.path.join('..', '..', 'datos')]


def buscar(*nombres):
    """Primer archivo que exista: sus datos y, si no estan, los de ejemplo"""
    for nombre in nombres:
        for carpeta in CARPETAS:
            ruta = os.path.join(carpeta, nombre)
            if os.path.exists(ruta):
                return ruta
    raise FileNotFoundError(nombres[0])


# --- Parametros y lectura de la curva
suavizado = 1.0      # anchura del promedio movil (V)
separacion = 5       # distancia minima entre dos minimos (V)
profundidad = 0.05   # profundidad minima de un minimo, en fraccion de la corriente maxima

fichero = buscar('curva.csv', 'curva_neon_ejemplo.csv')
print('Datos:', fichero)
U, I = np.loadtxt(fichero, delimiter=',', skiprows=1, unpack=True)
dU = np.mean(np.diff(U))
n = max(1, round(suavizado / dU))
nucleo = np.ones(n)
Is = np.convolve(I, nucleo, mode='same') / np.convolve(np.ones_like(I), nucleo, mode='same')   # promedio movil

# --- 1. Busqueda de los minimos
imin, _ = find_peaks(-Is, distance=round(separacion / dU), prominence=profundidad * Is.max())
Umin = U[imin]
print('Minimos (V):', Umin)
plt.figure()
plt.plot(U, I, '-', color='0.7', label='medida')
plt.plot(U, Is, 'b-', label='suavizada')
plt.plot(Umin, Is[imin], 'rv', label='minimos')
plt.xlabel('U$_1$ (V)'); plt.ylabel('I$_A$'); plt.grid(); plt.legend(loc='upper left')
plt.show()

# --- 2. Potencial de excitacion y energia
dUi = np.diff(Umin)
dUm, sU = dUi.mean(), dUi.std(ddof=1)
print('Delta U =', np.round(dUi, 2), 'V')
print(f'Media: ({dUm:.2f} +/- {sU/np.sqrt(dUi.size):.2f}) V  (desviacion tipica {sU:.2f} V, N = {dUi.size})')
e, h, c = 1.602176634e-19, 6.62607015e-34, 299792458
E = dUm * e
print(f'E = {dUm:.2f} eV = {E:.3e} J')
lam = h * c / E
print(f'lambda = h c / E = {lam*1e9:.1f} nm')
print('Referencia: Hg 253,7 nm. (El neon del ejemplo da unos 66 nm, en el ultravioleta lejano.)')
