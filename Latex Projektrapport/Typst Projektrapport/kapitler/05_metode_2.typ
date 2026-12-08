= Experiment 2: Series RLC Oscillation

== Damping

Oscillations in the RLC circuit can be divided into three main groups depending on the damping.

*Underdamping*

For underdamping, characterised by $R^2 << 4 L/C$, the system experiences a slowly increasing damping and a decreasing amplitude.

*Critical damping*

Under critical damping, as shown in @fig-dampingfigur, the response decays without oscillation. This occurs when the relationship between resistance and capacitance is:

#align(center)[$ R^2 = 4 L/C $]

*Overdamping*

== Experimental Description

The purpose of this experiment is to examine the oscillatory motion in a mechanical torsion pendulum. A torsion pendulum consists of a disc that can rotate around a fixed axis, where a wire creates a turning force that works against the rotation when the disc is turned. The experiment aims to investigate the oscillations of the pendulum and examine how they are affected by factors such as damping and external forces. By measuring the angle of the pendulum as a function of time, the motion of the oscillations can be analysed and compared with the theoretical model of harmonic and damped oscillations.

== Experimental Setup

The experimental setup consists of a round metal disc mounted on a rotary motion sensor at the top of a stand. On each side of the disc, there is a spring connected to the disc with strings. The strings are wrapped around the disc, so the springs hang vertically on each side. At the bottom of the setup, a motor is mounted. The motor pulls a string, which causes the disc to rotate. The motor is used to apply an external force to the system, allowing the oscillations of the disc to be investigated. The rotation sensor measures the angle of the disc as a function of time, and the measurements are transferred to a computer, where the motion can be analysed.

== Experimental Procedure

The experimental setup shown in @fig-rlc-setup-overview–@fig-rlc-board-connections was used to investigate both free and driven oscillations. During the measurements, one channel of the measurement unit recorded the amplified input voltage supplied to the circuit, while a second channel measured the voltage across a specific component, such as the resistor or capacitor, to observe the system's response. To examine driven oscillations, Matlab was used to sweep through a range of driving frequencies, making it possible to measure how the amplitude and phase angle changed and to identify the resonant frequency. Additionally, by changing the values of the resistor, capacitor, and inductor in the circuit, different damping regimes could be realised and recorded for comparison with the theoretical model.

#figure(
  image("../../Figurer/rlc-measurement-setup-overview.jpeg", width: 76%),
  caption: [Overview of the Digilent measurement unit and RLC circuit board.],
) <fig-rlc-setup-overview>

#figure(
  image("../../Figurer/rlc-board-overview.jpeg", width: 76%),
  caption: [Closer view of the RLC circuit board and measurement unit.],
) <fig-rlc-board-overview>

#figure(
  image("../../Figurer/rlc-board-connections.jpeg", width: 70%),
  caption: [Close-up of the circuit-board connections and attached component.],
) <fig-rlc-board-connections>

- Noget elektrisk noget

== Result

After empirically measuring and collecting data for the RLC experiment, measured data points were obtained for the different damping regimes and transient responses of the circuit. For the first measurements, the capacitance and inductance were kept constant at $C = 1 mu "F"$ and $L = 4.7 "mH"$, and only the resistance was changed to create the different damping regimes.

For these values, $omega_0$ is:

#align(center)[$
  omega_0 = 1/sqrt(L C)
  = 1/sqrt(1 mu "F" dot 4.7 "mH")
  = 14586.50 "rad s"^(-1)
$]

From the formula for the damping factor $zeta$, the critical damping resistance for these components is:

#align(center)[$
  R_"critical" = 2 sqrt(L/C)
  = 2 sqrt((4.7 "mH")/(1 mu "F"))
  = 137.11 Omega
$]

== Underdamped Response

For each transient-response plot, the measured resistance is used as the resistance in the theoretical model. The model parameters below use $R = 10 Omega$ and $R = 100 Omega$, respectively. The plots use the decay rates and frequencies listed in the theoretical models, rather than recalculating them from the displayed model resistance. The tables below show the theoretical response for each resistance. The constants $A$ and $B$ are left unspecified and depend on the initial conditions.

*Nominal measurement values*

- $C = 1 mu "F"$
- $L = 4.7 "mH"$
- $R = 10 Omega$
- $R = 100 Omega$

#block[
  #set text(size: 8pt)
  #figure(
    table(
      columns: (1.1fr, 1.4fr, 1fr, 1fr),
      align: (left, left, center, center),
      stroke: none,
      inset: 4pt,
      [*Parameter*], [*Relation*], [*$R = 10 Omega$*], [*$R = 100 Omega$*],
      [Damping rate $alpha$], [$alpha = R/(2L)$], [$1063.83 "s"^(-1)$], [$10638.30 "s"^(-1)$],
      [Damping ratio $zeta$], [$zeta = alpha/omega_0$], [$0.07293$], [$0.729$],
      [Quality factor $Q$], [$Q = 1/(2 zeta)$], [$6.856$], [$0.686$],
      [Damped angular frequency $omega_d$], [$omega_d = sqrt(omega_0^2 - alpha^2)$], [$14547.65 "rad s"^(-1)$], [$9979.61 "rad s"^(-1)$],
      table.hline(),
      table.cell(colspan: 2)[Capacitor voltage response],
      table.cell(colspan: 2)[$V_C(t) = e^(-alpha t) (A cos(omega_d t) + B sin(omega_d t))$],
    ),
    caption: [Underdamped parameters and theoretical capacitor-voltage response.],
    kind: table,
  ) <tab-underdamped-parameters>
]

#block[
  #set text(size: 8pt)
  #figure(
    table(
      columns: (1fr, 1.5fr, 3fr),
      align: (center, center, left),
      inset: 4pt,
      [*Measured/model $R$*], [*$omega_d ("rad s"^(-1))$*], [*$V_C(t) ("V")$*],
      [$10 Omega$], [$14547.65$], [$e^(-1063.83t) (A cos(14547.65t) + B sin(14547.65t))$],
      [$100 Omega$], [$9979.61$], [$e^(-10638.30t) (A cos(9979.61t) + B sin(9979.61t))$],
    ),
    caption: [Theoretical underdamped responses using the measured resistance as the model resistance.],
    kind: table,
  ) <tab-underdamped-transient>
]

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/22_transient_response_R10.pdf", width: 92%),
  caption: [Measured transient response for $10 Omega$ underdamped free oscillation.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/20_transient_response_R100.pdf", width: 92%),
  caption: [Measured transient response for $R = 100 Omega$.],
)

== Critical Damping

For critical damping, the resistance was brought as close as possible to the theoretically calculated critical resistance of $R = 137.11 Omega$. With the components available, free damped oscillations were measured at $130 Omega$ and $136.8 Omega$. To create the $136.8 Omega$ resistance, a $130 Omega$ and a $6.8 Omega$ resistor were soldered together.

#block[
  #set text(size: 8pt)
  #figure(
    table(
      columns: (1.2fr, 1.3fr, 3.5fr),
      align: (center, center, left),
      inset: 4pt,
      [*$R_"model"$*], [*$omega_d ("rad s"^(-1))$*], [*Theoretical $V_C(t)$*],
      [$130 Omega$], [$4637.13$], [$e^(-13829.79t) (A cos(4637.13t) + B sin(4637.13t))$],
      [$136.8 Omega$], [$985.18$], [$e^(-14553.19t) (A cos(985.18t) + B sin(985.18t))$],
      [$R_"critical" = 137.11 Omega$], [$0$], [$(A + B t)e^(-14586.50t)$],
    ),
    caption: [Values for the parameters of critically damped RLC circuits.],
    kind: table,
  ) <tab-critical-transient>
]

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/21_transient_response_R130.pdf", width: 92%),
  caption: [Earlier measured transient response for nominal $R = 130 Omega$, with $R_"model" = 130 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/23_transient_response_R136_8.pdf", width: 92%),
  caption: [Measured transient response using measured and model resistance $R = 136.8 Omega$, $L = 4.7 "mH"$, and $C = 1 mu "F"$.],
)

== Overdamped Response

For the theoretical overdamped responses, the characteristic decay rates are shown in the table:

#block[
  #set text(size: 8pt)
  #figure(
    table(
      columns: (1fr, 1.2fr, 0.8fr, 3fr),
      align: (center, center, center, left),
      inset: 4pt,
      [*$R$*], [*$alpha ("s"^(-1))$*], [*$zeta$*], [*Theoretical $V_C(t)$*],
      [$150 Omega$], [$19893.62$], [$1.364$], [$A e^(-6366.24t) + B e^(-33421.00t)$],
      [$200 Omega$], [$19148.94$], [$1.313$], [$A e^(-6742.66t) + B e^(-31555.22t)$],
      [$1000 Omega$], [$109574.47$], [$7.512$], [$A e^(-975.21t) + B e^(-218173.72t)$],
    ),
    caption: [Overdamped parameters for the transient RLC circuits.],
    kind: table,
  ) <tab-overdamped>
]

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/17_transient_response_R1000.pdf", width: 92%),
  caption: [Measured transient overdamped response for $R = 1000 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/18_transient_response_R150.pdf", width: 92%),
  caption: [Measured overdamped response for $R = 150 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/19_transient_response_R200.pdf", width: 92%),
  caption: [Measured overdamped transient response for $R = 200 Omega$.],
)

== Forced-Response Frequency Measurement

For the forced response, the steady-state capacitor voltage is

#align(center)[$ V_C(t) = V_0/(omega C Z) cos(omega t + phi), $]

where the impedance and phase are

#align(center)[$
  Z = sqrt(R^2 + (omega L - 1/(omega C))^2),
  quad phi = tan^(-1)(R/(omega L - 1/(omega C))) + n pi.
$]

#block[
  #set text(size: 8pt)
  #figure(
    table(
      columns: (1.7fr, 1fr),
      align: (left, left),
      inset: 4pt,
      [*Calculated quantity*], [*Value*],
      [Resistance $R$], [$10 Omega$],
      [Natural frequency $f_0$], [$2321.51 "Hz"$],
      [Angular frequency $omega_0$], [$14586.50 "rad s"^(-1)$],
      [Capacitor-voltage peak frequency $f_"peak"$], [$2309.13 "Hz"$],
      [Capacitor voltage at peak $V_(C,"peak")$], [$6.874 V_0$],
    ),
    caption: [Values for the forced response of the $10 Omega$ RLC circuit.],
    kind: table,
  ) <tab-forced-response-theoretical>
]

For the driven oscillation, a network analysis was made with the Digilent measuring tool to measure the magnitude and phase response of the RLC circuit:

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/10_bode_magnitude_R10_channel_comparison.pdf", width: 90%),
  caption: [Measured voltage peak as a function of frequency with $R = 10 Omega$, $L = 4.7 "mH"$, and $C = 1 mu "F"$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/11_phase_response_R10_with_theory.pdf", width: 90%),
  caption: [Phase change for the forced response with $R = 10 Omega$, RLC circuit under transient Bode analysis.],
)

The forced response was also measured for the $R = 1000 Omega$ RLC circuit to compare an underdamped and an overdamped system. The values for the change in voltage over frequency for this setup were:

#block[
  #set text(size: 8pt)
  #figure(
    table(
      columns: (1.7fr, 1fr),
      align: (left, left),
      inset: 4pt,
      [*Calculated quantity*], [*Value*],
      [Resistance $R$], [$1000 Omega$],
      [Natural frequency $f_0$], [$2321.51 "Hz"$],
      [Angular frequency $omega_0$], [$14586.50 "rad s"^(-1)$],
      [Capacitor-voltage peak frequency $f_"peak"$], [$0 "Hz" ("DC")$],
      [Capacitor voltage at peak $V_(C,"peak")$], [$V_0$],
    ),
    caption: [Values for the forced response of the $1000 Omega$ RLC circuit.],
    kind: table,
  ) <tab-forced-response-theoretical-r1000>
]

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/15_bode_magnitude_R1000_channel_comparison.pdf", width: 90%),
  caption: [Measured voltage peak as a function of frequency with $R = 1000 Omega$, $L = 4.7 "mH"$, and $C = 1 mu "F"$ under transient Bode analysis of the measured RLC circuit.],
) <fig-forced-response-r1000>
