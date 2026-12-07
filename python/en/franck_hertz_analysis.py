# Franck-Hertz: current minima, excitation potential and wavelength
# Experimental Physics III - UCLM. Python version of franck_hertz_analysis.m
# Requires: numpy, scipy, matplotlib
import os
import numpy as np
import matplotlib.pyplot as plt
from scipy.signal import find_peaks

CARPETAS = ['.', '..', os.path.join('..', 'datos'),
            os.path.join('..', '..'), os.path.join('..', '..', 'datos')]


def buscar(*nombres):
    """First file that exists: your data and, if they are not there, the sample data"""
    for nombre in nombres:
        for carpeta in CARPETAS:
            ruta = os.path.join(carpeta, nombre)
            if os.path.exists(ruta):
                return ruta
    raise FileNotFoundError(nombres[0])


# --- Parameters and reading the curve
suavizado = 1.0      # width of the moving average (V)
separacion = 5       # minimum distance between two minima (V)
profundidad = 0.05   # minimum depth of a minimum, as a fraction of the maximum current

fichero = buscar('curva.csv', 'curva_neon_ejemplo.csv')
print('Data:', fichero)
U, I = np.loadtxt(fichero, delimiter=',', skiprows=1, unpack=True)
dU = np.mean(np.diff(U))
n = max(1, round(suavizado / dU))
nucleo = np.ones(n)
Is = np.convolve(I, nucleo, mode='same') / np.convolve(np.ones_like(I), nucleo, mode='same')   # moving average

# --- 1. Finding the minima
imin, _ = find_peaks(-Is, distance=round(separacion / dU), prominence=profundidad * Is.max())
Umin = U[imin]
print('Minima (V):', Umin)
plt.figure()
plt.plot(U, I, '-', color='0.7', label='measured')
plt.plot(U, Is, 'b-', label='smoothed')
plt.plot(Umin, Is[imin], 'rv', label='minima')
plt.xlabel('U$_1$ (V)'); plt.ylabel('I$_A$'); plt.grid(); plt.legend(loc='upper left')
plt.show()

# --- 2. Excitation potential and energy
dUi = np.diff(Umin)
dUm, sU = dUi.mean(), dUi.std(ddof=1)
print('Delta U =', np.round(dUi, 2), 'V')
print(f'Mean: ({dUm:.2f} +/- {sU/np.sqrt(dUi.size):.2f}) V  (standard deviation {sU:.2f} V, N = {dUi.size})')
e, h, c = 1.602176634e-19, 6.62607015e-34, 299792458
E = dUm * e
print(f'E = {dUm:.2f} eV = {E:.3e} J')
lam = h * c / E
print(f'lambda = h c / E = {lam*1e9:.1f} nm')
print('Reference: Hg 253.7 nm. (The neon of the example gives about 66 nm, in the far ultraviolet.)')
