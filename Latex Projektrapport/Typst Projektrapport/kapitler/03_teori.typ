= Theory

== The General Harmonic Oscillation
Damped harmonic oscillation in a system can in general be described from the relation between the different motions described by the second-order differential equation#footnote[#cite(<wikipedia_harmonic_oscillator>)]:

$
  (d^2 x)/(d t^2) + 2 zeta omega_0 (d x)/(d t) + omega_0^2 x = f
$ <eq-generalsecond>

Here, $zeta$ is the damping ratio for our system, and $omega_0$ is the natural frequency of the oscillation#footnote[#cite(<teacher_lecture>)].

When describing the harmonic oscillation, the value of the damping ratio varies from:
- Underdamped: $zeta < 1$
- Critically damped: $zeta = 1$
- Overdamped: $zeta > 1$

Solving the second-order differential equation leads to different solutions depending on the damping of the system and also the forced response the input function $f$ drives equation @eq-generalsecond towards.

For the general solution you first determine the homogeneous solution given by setting equation @eq-generalsecond equal to zero, and determine the roots of the second-order polynomial that fulfils it:

#align(center)[$
  (d^2 x)/(d t^2) + 2 zeta omega_0 (d x)/(d t) + omega_0^2 x = 0
$]

#align(center)[$ r^2 + 2 zeta omega_0 r + omega_0^2 = 0 $]

Thereafter you determine the particular solution, which also depends on the damping, amplitude ($A$) and phase ($phi$) of the driven oscillation.

For both the torsion pendulum and the electrical RLC circuit, removing the component that creates the harmonic oscillation lets us observe that the harmonic oscillation formed over time oscillates less and less strongly in amplitude and slowly comes almost to rest. This decreasing harmonic oscillation can be described by damped harmonic oscillation. The oscillation can be expressed as:

#align(center)[$ x(t) = A e^(-gamma t) cos(omega t + phi) $]

For the torsion pendulum with springs:

#align(center)[$ theta(t) = theta_0 e^(-alpha t / (2 m)) cos(omega t + phi) $]

For the electrical circuit:

#align(center)[$ v(t) = v_0 e^(-R t / (2 L)) cos(omega t + phi) $]

== Harmonic oscillation in a torsion pendulum

From Newton's second law for rotation, the net torque acting on a system is

#align(center)[$ sum tau = I (d^2 theta)/(d t^2) $]

where $I$ is the moment of inertia and $(d^2 theta)/(d t^2)$ is the angular acceleration.
For the torsion-pendulum system, the restoring torque from the springs, the damping torque,
and the motor torque act on the disc:

#align(center)[$ tau_k = -k theta $]

#align(center)[$ tau_d = -b dot(theta) $]

#align(center)[$ tau_("motor") = 0 $]

for free oscillations. The equation of motion is therefore

#align(center)[$ I (d^2 theta)/(d t^2) + b dot(theta) + k theta = 0 $]

and, after division by $I$,

#align(center)[$
  (d^2 theta)/(d t^2)
  + 2 zeta omega_0 dot(theta)
  + omega_0^2 theta
  = 0
$]

where $2 zeta omega_0 = b/I$ and $omega_0^2 = k/I$. The characteristic equation is

#align(center)[$ r^2 + 2 zeta omega_0 r + omega_0^2 = 0 $]

with roots

#align(center)[$
  r = -(b)/(2I) plus.minus
  sqrt((b/(2I))^2 - k/I)
$]

For an underdamped system, $zeta < 1$, the general solution is

#align(center)[$
  theta(t) = A e^(-zeta omega_0 t)
  cos(omega_d t + phi)
$]

where

#align(center)[$
  omega_d = sqrt(omega_0^2 - (b/(2I))^2)
  = sqrt(k/I - (b/(2I))^2)
$]

=== Forced torsion-pendulum oscillations

When the motor is turned on, the differential equation becomes

#align(center)[$
  I (d^2 theta)/(d t^2)
  + b dot(theta)
  + k theta
  = tau_("motor")(t)
$]

For a sinusoidal driving torque $tau_("motor")(t) = T_0 cos(omega t)$,

#align(center)[$
  (d^2 theta)/(d t^2)
  + 2 zeta omega_0 dot(theta)
  + omega_0^2 theta
  = T_0/I cos(omega t)
$]

The steady-state amplitude is

#align(center)[$
  theta_0(omega) =
  T_0 / sqrt((k - I omega^2)^2 + (b omega)^2)
$]

and the resonance frequency is

#align(center)[$
  omega_r = sqrt(k/I - (b/(2I))^2)
$]

== Electrical Harmonic Oscillation in an RLC Circuit

When speaking about an RLC circuit, we primarily see that this circuit is built up of three components, as seen in @fig-rlc-circuit.

#figure(
  image("../../Figurer/screenshot002.png", width: 70%),
  caption: [Series RLC circuit. Source: https://www.electronics-tutorials.ws/accircuits/series-circuit.html],
) <fig-rlc-circuit>

Along the circuit the voltage drop over each of the three components#footnote[#cite(<trench_rlc_circuit>)] can be calculated separately. For the resistor, the voltage drop is#footnote[#cite(<electrical_engineering_transient>)]:

#align(center)[$ V_r = I R $]

where $I$ is the current through the system and $R$ is the resistance of the resistor.

For the inductor, the voltage drop can be found using the general definition of voltage drop over the conductor#footnote[#cite(<halliday_damped_rlc>)]:

#align(center)[$ V_L = L (d i)/(d t) $]

where $L$ is the inductance of the coil and $(d i)/(d t)$ is the change in current through the system.

For the capacitor, the voltage is the stored electrical charge divided by the capacitance:

#align(center)[$ V_C = Q / C $]

The change in charge over the time interval that the capacitor charges is:

#align(center)[$ Q(t) = Q_0 + integral_0^t I(tau) d tau $]

Following Kirchhoff's voltage law around the whole closed system, the combined voltage drop is:

#align(center)[$ L (d i)/(d t) + R I + Q/C = 0 $]

When a voltage source delivers voltage to the system, Kirchhoff's voltage law gives#footnote[#cite(<storr_series_rlc>)]:

#align(center)[$ V_s - V_R - V_L - V_C = 0 $]

Rearranging the terms gives:

#align(center)[$ V_s = L (d i)/(d t) + R I + Q/C $]

For the whole system we can substitute $I = d Q / d t$, giving:

$
  V_s = L (d^2 Q)/(d t^2) + R (d Q)/(d t) + Q/C
$ <eq-andenordens>

Since we are measuring the voltage over the capacitor, we want to calculate the differential equation for voltage by substituting $V_C = Q/C$. By this substitution and dividing by $L C$, we get:

$
  V_s/(L C) = (d^2 V_C)/(d t^2) + R/L (d V_C)/(d t) + V_C/(L C)
$ <eq-rigtigandenordens>

We now see that we have created an inhomogeneous second-order differential equation. The general homogeneous characteristic equation for this type of equation is:

$
  r^2 + R/L r + 1/(L C) = 0
$ <eq-andengrads>

Here we can use the general formula for finding roots:

#align(center)[$
  r = (-(R/L) plus.minus sqrt((R/L)^2 - 4/(L C))) / 2
$]

= Damping Oscillation

#figure(
  image("../../Figurer/Dampingfigur.png", width: 70%),
  caption: [Damping response for the RLC circuit.#footnote[#cite(<physicsbootcamp_damping_resistance>)]],
) <fig-damping>

When characterising the motion of the RLC circuit there are typically three types of oscillation depending on the damping of the system. These are characterised from the roots, with the different damping regimes leading to different relationships for#footnote[#cite(<physicsbootcamp_damping_resistance>)]:

#align(center)[$ alpha = R / (2 L) $]

and

#align(center)[$ omega_0 = 1 / sqrt(L C) $]#footnote[#cite(<electrical_engineering_transient>)]

=== Underdamping

From the roots of the general solution of the second-order equation, we can first experience an underdamped motion, described as when the discriminant gives $alpha < omega_0$ and the damping ratio:

#align(center)[$ zeta = alpha / omega_0 < 1 $]

Under these circumstances the general solution for the homogeneous part of the equation is given by the complex solution characterised by the complex conjugate of the roots of @eq-andengrads:

#align(center)[$
  V_C(t) = e^(-alpha t) (A cos(omega_d t) + B sin(omega_d t))
$]

where $omega_d = sqrt(omega_0^2 - alpha^2)$#footnote[#cite(<halliday_damped_rlc>)].

=== Critical damping

Under critical damping the motion of the RLC circuit decays exponentially, as seen in @fig-damping.

At the critical damping point the discriminant of equation @eq-andengrads is zero, so $alpha = omega_0$ and $zeta = 1$. In this case we have a double root:

#align(center)[$ r_1 = r_2 = -alpha $]

The general solution for equation @eq-andengrads is:

#align(center)[$ V_C(t) = A e^(-alpha t) + B t e^(-alpha t) $]

=== Overdamping

When a system experiences overdamping, the harmonic oscillation stops and the system takes more time to come to rest than at critical damping. At overdamping the damping ratio is $zeta > 1$, which leads to the real general homogeneous solution to the second-order differential equation @eq-andenordens:

#align(center)[$ r_(1,2) = -alpha plus.minus sqrt(alpha^2 - omega_0^2) $]

#align(center)[$ V_C(t) = A e^(r_1 t) + B e^(r_2 t) $]

== Forced response

Depending on the forced oscillation created by the voltage source, the particular solution depends on the generated wave function. For a direct DC signal, $V_s$ is a constant value, not dependent on time, and the particular general solution is a constant value: $V_p = A$.

Since the whole RLC circuit setup depends on the driven oscillation from the voltage supply, we have equation @eq-rigtigandenordens:

#align(center)[$
  V_s/(L C) = (d^2 V_C)/(d t^2) + R/L (d V_C)/(d t) + V_C/(L C)
$]

For a sinusoidal input $V_s(t) = V_0 cos(omega t)$, Kirchhoff's voltage law and
$i = C dot(V)_C$ give

#align(center)[$
  L C (d^2 V_C)/(d t^2)
  + R C (d V_C)/(d t)
  + V_C
  = V_s(t)
$]

After division by $L C$, the capacitor-to-input transfer function is

#align(center)[$
  H_C(j omega)
  = (tilde(V)_C)/(tilde(V)_s)
  = 1/(1 - omega^2 L C + j omega R C)
$]

The amplitude ratio and phase are therefore

#align(center)[$
  |H_C(j omega)| =
  1/sqrt((1 - omega^2 L C)^2 + (omega R C)^2)
$]

#align(center)[$
  arg H_C(j omega)
  = -"atan2"(omega R C, 1 - omega^2 L C)
$]
