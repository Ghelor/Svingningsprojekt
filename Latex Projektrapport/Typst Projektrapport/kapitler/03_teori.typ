= Theory

== The General Harmonic Oscillation

Damped harmonic oscillation in a system can in general be described by the relation between the different motions in the second-order differential equation#footnote[#cite(<wikipedia_harmonic_oscillator>)]:

$
  (d^2 x)/(d t^2)
  + 2 zeta omega_0 (d x)/(d t)
  + omega_0^2 x = f
$ <eq-generalsecond>

Here, $zeta$ is the damping ratio for our system, and $omega_0$ is the natural frequency of the oscillation#footnote[#cite(<teacher_lecture>)].

The value of the damping ratio varies among:

- Underdamped: $zeta < 1$
- Critically damped: $zeta = 1$
- Overdamped: $zeta > 1$

Solving the second-order differential equation leads to different solutions depending on the damping of the system and on the forced response towards which the input function $f$ drives equation @eq-generalsecond.

For the general solution, first determine the homogeneous solution by setting equation @eq-generalsecond equal to zero. Then determine the roots of the second-order polynomial that satisfies it:

#align(center)[$
  (d^2 x)/(d t^2)
  + 2 zeta omega_0 (d x)/(d t)
  + omega_0^2 x = 0
$]

#align(center)[$ r^2 + 2 zeta omega_0 r + omega_0^2 = 0 $]

Thereafter, determine the particular solution, which also depends on the damping, amplitude ($A$), and phase ($phi$) of the driven oscillation.

== Harmonic Oscillation in a Torsion Pendulum

From Newton's second law for rotation, the net torque acting on the disc is

#align(center)[$ sum tau = I theta'' $]

where $I$ is the moment of inertia and $theta''$ is the angular acceleration. The restoring torque from the springs follows Hooke's law for torsion:

#align(center)[$ tau_k = -k theta $]

where $k$ is the torsional spring constant and $theta$ is the angular displacement from equilibrium. The damping torque is

#align(center)[$ tau_d = -b theta' $]

where $b$ is the damping coefficient. An applied motor torque is denoted by $tau_"motor"(t)$. The sum of the torques is therefore

#align(center)[$
  I theta'' = -k theta - b theta' + tau_"motor"(t)
$]

With the motor switched off, $tau_"motor" = 0$, so the equation of motion is

#align(center)[$ I theta'' + b theta' + k theta = 0 $]

Dividing by $I$ gives the standard second-order equation

#align(center)[$
  theta'' + 2 zeta omega_0 theta' + omega_0^2 theta = 0
$]

where

#align(center)[$
  2 zeta omega_0 = b/I,
  quad omega_0^2 = k/I,
  quad zeta = b/(2 sqrt(I k)).
$]

Here, $omega_0$ is the undamped natural angular frequency and $zeta$ is the damping ratio.

To find the free response, seek a solution of the form $theta(t) = C e^(r t)$. Substitution into the differential equation gives the characteristic equation

#align(center)[$ r^2 + 2 zeta omega_0 r + omega_0^2 = 0 $]

whose roots are

#align(center)[$
  r = -zeta omega_0 plus.minus omega_0 sqrt(zeta^2 - 1)
  = -b/(2I) plus.minus sqrt((b/(2I))^2 - k/I).
$]

The form of the free response depends on the damping:

- For an underdamped system, $zeta < 1$, define the damped angular frequency

  #align(center)[$
    omega_d = omega_0 sqrt(1 - zeta^2)
    = sqrt(k/I - (b/(2I))^2).
  $]

  The solution can then be written as

  #align(center)[$
    theta(t) = e^(-zeta omega_0 t)
    (C_1 cos(omega_d t) + C_2 sin(omega_d t))
    = A e^(-zeta omega_0 t) cos(omega_d t + phi).
  $]

  For initial conditions $theta(0) = theta_0$ and $theta'(0) = theta'_0$, the constants are

  #align(center)[$
    C_1 = theta_0,
    quad C_2 = (theta'_0 + zeta omega_0 theta_0)/omega_d.
  $]

  Thus, $A = sqrt(C_1^2 + C_2^2)$ and $phi = "atan2"(-C_2, C_1)$.

- For critical damping, $zeta = 1$, the repeated root is $r = -omega_0$, giving

  #align(center)[$ theta(t) = (C_1 + C_2 t)e^(-omega_0 t). $]

- For an overdamped system, $zeta > 1$, both roots are real and distinct, giving

  #align(center)[$
    theta(t) = C_1 e^(r_1 t) + C_2 e^(r_2 t),
    quad r_(1,2) = -zeta omega_0 plus.minus omega_0 sqrt(zeta^2 - 1).
  $]

In the underdamped case, the amplitude and phase are set by the initial conditions, and the exponential factor describes the decay of the motion.

=== Forced Oscillations

When the motor is on, the pendulum is driven by an external torque and its equation of motion becomes

#align(center)[$
  I theta'' + b theta' + k theta = tau_"motor"(t).
$]

For a sinusoidal driving torque $tau_"motor"(t) = T_0 cos(omega t)$, use the complex representation $T_0 e^(i omega t)$ and seek a particular solution $theta_p(t) = C e^(i omega t)$. Substituting this trial solution into the equation gives

#align(center)[$ C = T_0/(k - I omega^2 + i b omega). $]

The denominator has magnitude

#align(center)[$ Z = sqrt((k - I omega^2)^2 + (b omega)^2) $]

and phase

#align(center)[$ phi = "atan2"(b omega, k - I omega^2). $]

Taking the real part of the complex solution gives the steady-state angular displacement

#align(center)[$ theta_p(t) = T_0/Z cos(omega t - phi). $]

The complete response is the sum of this particular solution and the free response. For a damped system, the free response decays, leaving the steady-state oscillation.

=== Resonance Frequency

The steady-state amplitude is largest when $Z$ is smallest. Writing $x = omega^2$, we have

#align(center)[$ Z^2 = (k - I x)^2 + b^2 x. $]

Differentiating with respect to $x$ and setting the derivative to zero gives

#align(center)[$
  -2 I (k - I x) + b^2 = 0,
  quad x_r = k/I - b^2/(2 I^2),
  quad omega_r^2 = x_r = k/I - b^2/(2 I^2)
  = omega_0^2 - (b/(2 I))^2.
$]

Therefore, when this quantity is positive, the resonance angular frequency is

#align(center)[$ omega_r = sqrt(omega_0^2 - (b/(2 I))^2). $]

=== Torsion-Pendulum Setup

The two springs act on the disc at a radius $R$, with tensions $T_1$ and $T_2$. Their combined torque, including damping, is

#align(center)[$ (T_1 - T_2)R - b theta' = I theta''. $]

== Electrical Harmonic Oscillation in an RLC Circuit

An RLC circuit is built from three components, as shown in @fig-rlc-circuit.

#figure(
  image("../../Figurer/screenshot002.png", width: 70%),
  caption: [Series RLC circuit. Source: https://www.electronics-tutorials.ws/accircuits/series-circuit.html],
) <fig-rlc-circuit>

The components are:

- A resistor
- An inductor
- A capacitor

The voltage drop over each component#footnote[#cite(<trench_rlc_circuit>)] can be calculated separately. For the resistor, the voltage drop is#footnote[#cite(<electrical_engineering_transient>)]:

#align(center)[$ V_R = I R $]

where $I$ is the current through the system and $R$ is the resistance of the resistor.

For the inductor, the voltage drop follows the general definition of voltage drop over the conductor#footnote[#cite(<halliday_damped_rlc>)]:

#align(center)[$ V_L = L (d i)/(d t) $]

where $L$ is the inductance of the coil and $(d i)/(d t)$ is the change in current through the system.

For the capacitor, the voltage is the stored electrical charge divided by the capacitance:

#align(center)[$ V_C = Q/C $]

The change in charge over the time interval that the capacitor charges is:

#align(center)[$ Q(t) = Q_0 + integral_0^t I(tau) d tau $]

Following Kirchhoff's voltage law around the whole closed system, the combined voltage drop is:

#align(center)[$ L (d i)/(d t) + R I + Q/C = 0 $]

When a voltage source delivers voltage to the system, Kirchhoff's voltage law gives#footnote[#cite(<storr_series_rlc>)]:

#align(center)[$ V_s - V_R - V_L - V_C = 0 $]

Rearranging the terms gives:

#align(center)[$ V_s = L (d i)/(d t) + R I + Q/C $]

For the whole system, substitute $I = (d Q)/(d t)$ to obtain:

$
  V_s = L (d^2 Q)/(d t^2) + R (d Q)/(d t) + Q/C
$ <eq-andenordens>

Since we measure the voltage over the capacitor, substitute $V_C = Q/C$. Dividing by $L C$ gives:

$
  V_s/(L C) = (d^2 V_C)/(d t^2)
  + R/L (d V_C)/(d t) + V_C/(L C)
$ <eq-rigtigandenordens>

This is an inhomogeneous second-order differential equation. Its homogeneous characteristic equation is:

$ r^2 + R/L r + 1/(L C) = 0 $ <eq-andengrads>

The general formula for finding the roots gives:

#align(center)[$
  r = (-(R/L) plus.minus sqrt((R/L)^2 - 4/(L C)))/2.
$]

== Damped Oscillation

#figure(
  image("../../Figurer/Dampingfigur.png", width: 70%),
  caption: [This figure needs revision; it is confusing whether voltage or charge should be used, depending on the source.],
) <fig-dampingfigur>

The motion of the RLC circuit typically has three types of oscillation, depending on the damping of the system. These are characterised by the roots, with the different damping regimes leading to different relationships for#footnote[#cite(<physicsbootcamp_damping_resistance>)]:

#align(center)[$ alpha = R/(2 L) $]

and

#align(center)[$ omega_0 = 1/sqrt(L C) $]#footnote[#cite(<electrical_engineering_transient>)]

=== Underdamped Oscillation

From the roots of the general solution of the second-order equation, an underdamped motion occurs when $alpha < omega_0$, with damping ratio:

#align(center)[$ zeta = alpha/omega_0 < 1 $]

Under these circumstances, the general solution for the homogeneous part of the equation is given by the complex solution characterised by the complex conjugate roots of @eq-andengrads:

#align(center)[$
  V_C(t) = e^(-alpha t)
  (A cos(omega_d t) + B sin(omega_d t))
$]

where $omega_d = sqrt(omega_0^2 - alpha^2)$#footnote[#cite(<halliday_damped_rlc>)]. The oscillation envelope decays with time constant $tau_d = 1/alpha = 2L/R$, since $e^(-alpha t) = e^(-t/tau_d)$. Here, $t$ is elapsed time, whereas $tau_d$ is the time for the envelope to fall to $1/e$ of its initial value.

=== Critical Damping

At critical damping, the motion of the RLC circuit decays exponentially, as shown in @fig-dampingfigur.

At the critical damping point, the discriminant of equation @eq-andengrads is zero, so $alpha = omega_0$ and $zeta = 1$. This gives a double root:

#align(center)[$ r_1 = r_2 = -alpha $]

The general solution for equation @eq-andengrads is:

#align(center)[$ V_C(t) = A e^(-alpha t) + B t e^(-alpha t) $]

=== Overdamping

When a system experiences overdamping, it no longer oscillates as it comes to rest. The damping is so large that it takes the system longer to come to rest than under critical damping. At overdamping, $zeta > 1$, giving the real homogeneous solution to the second-order differential equation @eq-andenordens:

#align(center)[$ r_(1,2) = -alpha plus.minus sqrt(alpha^2 - omega_0^2) $]

#align(center)[$ V_C(t) = A e^(r_1 t) + B e^(r_2 t) $]

== Forced Response

The particular solution for a forced oscillation depends on the wave function generated by the voltage source. For a direct DC signal, $V_s$ is constant and does not depend on time. Since the inhomogeneous part is a polynomial of degree zero, the particular solution is a constant value: $V_p = A$.

For the RLC circuit, equation @eq-rigtigandenordens describes the driven oscillation from the voltage supply:

#align(center)[$
  V_s/(L C) = (d^2 V_C)/(d t^2)
  + R/L (d V_C)/(d t) + V_C/(L C)
$]

If the voltage source produces a sinusoidal function,

#align(center)[$ V_s(t) = V_0/(L C) cos(omega(t) t), $]

the second-order differential equation is

#align(center)[$
  (d^2 V_C)/(d t^2)
  + 2 zeta omega_0 (d V_C)/(d t)
  + omega_0^2 V_C = V_0/(L^2 C^2) cos(omega t).
$]

The particular solution for the steady-state inhomogeneous wave is

#align(center)[$ V_C(t) = V_0/(omega C Z) cos(omega t + phi). $]

Here, $Z$ is the impedance of the system:

#align(center)[$ Z = sqrt(R^2 + (omega L - 1/(omega C))^2) $]

and $phi$ is the phase shift of the sinusoidal function:

#align(center)[$
  phi = tan^(-1)(R/(omega L - 1/(omega C))) + n pi.
$]
