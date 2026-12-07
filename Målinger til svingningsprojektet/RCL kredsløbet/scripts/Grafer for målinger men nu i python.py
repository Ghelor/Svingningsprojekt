from pathlib import Path

import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from scipy.signal import TransferFunction, bode, step

# ==========================================================
# LOAD DATA
# ==========================================================

file_path = (
    Path(__file__).resolve().parent.parent
    / "data"
    / "1muF4,7mH10Ohmmåling nu med RCL i rækkefølge  sweep op til 5 Khz den anden var 2.5.csv"
)

data = pd.read_csv(file_path)

t = data.iloc[:,0].values
ch1 = data.iloc[:,1].values
ch2 = data.iloc[:,2].values

t = t - t[0]

# ==========================================================
# COMPONENT VALUES
# ==========================================================

R = 10
L = 4.7e-3
C = 1e-6

# ==========================================================
# CIRCUIT PARAMETERS
# ==========================================================

omega0 = 1 / np.sqrt(L*C)
f0 = omega0 / (2*np.pi)

alpha = R/(2*L)
zeta = alpha/omega0
Q = 1/(2*zeta)

print(f"Natural frequency f0 = {f0:.2f} Hz")
print(f"Natural angular frequency = {omega0:.2f} rad/s")
print(f"Damping ratio = {zeta:.4f}")
print(f"Q-factor = {Q:.2f}")

# ==========================================================
# FIGURE 1
# ==========================================================

plt.figure()
plt.plot(t,ch1,label="Input Voltage")
plt.plot(t,ch2,label="Capacitor Voltage")
plt.xlabel("Time [s]")
plt.ylabel("Voltage [V]")
plt.title("Measured Sweep Signals")
plt.grid(True)
plt.legend()

# ==========================================================
# THEORETICAL FREQUENCY RESPONSE
# ==========================================================

f = np.linspace(1,5000,20000)
w = 2*np.pi*f

Z = np.sqrt(R**2 + (w*L - 1/(w*C))**2)

H = 1/(w*C*Z)

# ==========================================================
# FIGURE 2
# ==========================================================

plt.figure()
plt.plot(f,H,'k')
plt.axvline(f0,color='r',linestyle='--',label='Resonance')
plt.xlabel("Frequency [Hz]")
plt.ylabel("|Vc/Vin|")
plt.title("Theoretical Frequency Response")
plt.grid(True)
plt.legend()

# ==========================================================
# FIGURE 3
# ==========================================================

HdB = 20*np.log10(H)

plt.figure()
plt.semilogx(f,HdB)
plt.axvline(f0,color='r',linestyle='--')
plt.xlabel("Frequency [Hz]")
plt.ylabel("Magnitude [dB]")
plt.title("Theoretical Bode Magnitude")
plt.grid(True)

# ==========================================================
# PHASE RESPONSE
# ==========================================================

phi = np.arctan2(R,(w*L - 1/(w*C)))

phi_deg = np.degrees(phi)

plt.figure()
plt.semilogx(f,phi_deg)
plt.axvline(f0,color='r',linestyle='--')
plt.xlabel("Frequency [Hz]")
plt.ylabel("Phase [deg]")
plt.title("Theoretical Phase Response")
plt.grid(True)

# ==========================================================
# FFT ANALYSIS
# ==========================================================

Fs = 1/np.mean(np.diff(t))
N = len(ch1)

Yin = np.fft.fft(ch1)
Yout = np.fft.fft(ch2)

f_fft = np.fft.fftfreq(N,1/Fs)

Hmeasured = np.abs(Yout)/np.abs(Yin)

half = np.arange(N//2)

# ==========================================================
# FIGURE 5
# ==========================================================

plt.figure()
plt.plot(f_fft[half],
         20*np.log10(Hmeasured[half]))
plt.xlim(0,5000)
plt.xlabel("Frequency [Hz]")
plt.ylabel("Magnitude [dB]")
plt.title("Measured Transfer Function")
plt.grid(True)

# ==========================================================
# FIGURE 6
# ==========================================================

plt.figure()

plt.plot(f,
         20*np.log10(H),
         label="Theory",
         linewidth=2)

plt.plot(f_fft[half],
         20*np.log10(Hmeasured[half]),
         label="Measurement")

plt.axvline(f0,
            color='b',
            linestyle='--',
            label='Resonance')

plt.xlim(0,5000)

plt.xlabel("Frequency [Hz]")
plt.ylabel("Magnitude [dB]")
plt.title("Theoretical vs Measured Frequency Response")

plt.grid(True)
plt.legend()

# ==========================================================
# TRANSFER FUNCTION
# ==========================================================

num = [1]
den = [L*C, R*C, 1]

system = TransferFunction(num,den)

w_bode,mag,phase = bode(system)

plt.figure()
plt.subplot(2,1,1)
plt.semilogx(w_bode/(2*np.pi),mag)
plt.ylabel("Magnitude [dB]")
plt.grid(True)

plt.subplot(2,1,2)
plt.semilogx(w_bode/(2*np.pi),phase)
plt.ylabel("Phase [deg]")
plt.xlabel("Frequency [Hz]")
plt.grid(True)

# ==========================================================
# STEP RESPONSE
# ==========================================================

t_step,y_step = step(system)

plt.figure()
plt.plot(t_step,y_step)
plt.xlabel("Time [s]")
plt.ylabel("Amplitude")
plt.title("Theoretical Step Response")
plt.grid(True)

# ==========================================================
# DISPLAY VALUES
# ==========================================================

print("-----------------------------------")
print(f"R = {R:.2f} Ohm")
print(f"L = {L:.4e} H")
print(f"C = {C:.4e} F")
print(f"f0 = {f0:.2f} Hz")
print(f"zeta = {zeta:.4f}")
print(f"Q = {Q:.2f}")
print("-----------------------------------")

plt.show()