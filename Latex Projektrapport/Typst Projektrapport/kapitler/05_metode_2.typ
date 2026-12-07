= Experiment 2: Series RLC Oscillation

== Theoretical explanation

For an RLC circuit, oscillations can be created by connecting the components. The current is described by:

#align(center)[$
  (d^2 i)/(d t^2) + R/L (d i)/(d t) + 1/(L C) i = 0
$]

== Damping

Oscillations from the RLC circuit can be divided into three main groups depending on the damping.

*Underdamping*

For underdamping, characterised by $R^2 < 4 L/C$, the system experiences a slow but steadily increasing damping and decreasing amplitude.

*Critical damping*

Critical damping, as shown in @fig-screenshot001, is when the damping is smoothed out in one decaying function. This happens when the relation between resistance and capacitance is:

#figure(
  image("../../Figurer/screenshot001.png", width: 70%),
  caption: [Critical damping response.],
) <fig-screenshot001>

#align(center)[$ R^2 = 4 L/C $]

*Overdamping*

== Experimental description

The purpose of this experiment is to examine the oscillatory motion in a mechanical torsion pendulum. A torsion pendulum consists of a disc that can rotate around a fixed axis, where a wire creates a turning force that works against the rotation when the disc is turned. The experiment aims to investigate the oscillations of the pendulum and examine how they are affected by factors such as damping and external forces. By measuring the angle of the pendulum as a function of time, the motion of the oscillations can be analysed and compared with the theoretical model of harmonic and damped oscillations.

== Experimental setup

The experimental setup consists of a round metal disc mounted on a rotary motion sensor at the top of a stand. On each side of the disc, there is a spring connected to the disc with some strings. The strings are wrapped around the disc, so the springs hang vertically on each side. At the bottom of the setup, a motor is mounted. The motor pulls a string, which causes the disc to rotate. The motor is used to apply an external force to the system, allowing the oscillations of the disc to be investigated. The rotation sensor measures the angle of the disc as a function of time, and the measurements are transferred to a computer, where the motion can be analysed.

== Experimental procedure

The experimental setup shown in figure x was used to investigate both free and driven oscillations. During the measurements, one channel of the measurement unit recorded the amplified input voltage supplied to the circuit, while a second channel measured the voltage across a specific component, such as the resistor or capacitor, to observe the system's response. To examine driven oscillations, Matlab was used to sweep through a range of driving frequencies, making it possible to measure how the amplitude and phase angle changed and to identify the resonant frequency. Additionally, by changing the values of the resistor, capacitor, and inductor in the circuit, different damping regimes could be realised and recorded for comparison with the theoretical model.

- Noget elektrisk noget

== Result

After measuring and collecting data for the RLC experiment, values were obtained for the different damping regimes. The capacitance and inductance were kept constant at $C = 1 mu"F"$ and $L = 4.7 "mH"$.

#align(center)[$ omega_0 = 1/sqrt(L C) = 14588 "rad s"^(-1) $]

The critical resistance is

#align(center)[$ R_"critical" = 2 sqrt(L/C) = 137.11 Omega $]

The transient curves use the decay rates, damped frequencies, and overdamped
roots stated in the theoretical models, rather than recalculating them from
the displayed model resistance. For measured transients, $A$ and $B$ are
least-squares fits to the measured capacitor voltage after the input
transition.

=== Underdamped response

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/22_transient_response_R10.pdf", width: 90%),
  caption: [Measured transient response and theoretical model using the measured and model resistance $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/20_transient_response_R100.pdf", width: 90%),
  caption: [Measured transient response and theoretical model for $R = 100 Omega$.],
)

=== Critically damped response

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/21_transient_response_R130.pdf", width: 90%),
  caption: [Measured transient response and theoretical model near critical damping for nominal $R = 130 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/23_transient_response_R136_8.pdf", width: 90%),
  caption: [Measured transient response and fitted RLC model using $R = 136.8 Omega$, $L = 4.7 "mH"$, and $C = 1 mu"F"$.],
)

The earlier measurement at nominal $R = 130 Omega$ is compared with the later measurement at $R = 136.8 Omega$. Both measured resistances are below $R_"critical" = 137.11 Omega$ and are therefore slightly underdamped.

#align(center)[
  #table(
    columns: 3,
    align: (center, center, left),
    [*R*], [*$omega_d$*], [*Theoretical $V_C(t)$*],
    [$130 Omega$], [$4637.13 "rad s"^(-1)$], [$e^(-13829.79t)(1.75661 cos(4637.13t)-4.50695 sin(4637.13t))$],
    [$136.8 Omega$], [$985.18 "rad s"^(-1)$], [$e^(-14553.19t)(-1.85916 cos(985.18t)+23.1251 sin(985.18t))$],
    [$137.11 Omega$], [$0$], [$(A+B t)e^(-14586.50t)$],
  )
]

=== Overdamped response

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/17_transient_response_R1000.pdf", width: 90%),
  caption: [Measured transient response and theoretical model for nominal $R = 1000 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/18_transient_response_R150.pdf", width: 90%),
  caption: [Measured transient response and theoretical model for nominal $R = 150 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/19_transient_response_R200.pdf", width: 90%),
  caption: [Measured transient response and theoretical model for nominal $R = 200 Omega$.],
)

Other figures:

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/12_capacitor_voltage_ratio_R0.pdf", width: 90%),
  caption: [Measured and theoretical capacitor-to-input voltage ratio with no external resistance.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/13_capacitor_voltage_R0.pdf", width: 90%),
  caption: [Measured and theoretical capacitor voltage with no external resistance.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/14_phase_response_R0.pdf", width: 90%),
  caption: [Measured and theoretical phase response with no external resistance.],
)

=== Underdamped response

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/01_measured_sweep_signals_R10.pdf", width: 90%),
  caption: [Measured input and capacitor voltages during the frequency sweep for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/02_theoretical_frequency_response_R10.pdf", width: 90%),
  caption: [Theoretical frequency response for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/03_theoretical_bode_magnitude_R10.pdf", width: 90%),
  caption: [Theoretical Bode magnitude for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/04_theoretical_phase_response_R10.pdf", width: 90%),
  caption: [Theoretical phase response for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/05_measured_sweep_fft_transfer_R10.pdf", width: 90%),
  caption: [Measured transfer-function magnitude from the frequency-sweep data for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/06_network_analyzer_channel1_vs_theory_R10.pdf", width: 90%),
  caption: [Measured network-analyzer response compared with the theoretical response for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/07_theoretical_bode_diagram_R10.pdf", width: 90%),
  caption: [Theoretical Bode magnitude and phase for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/08_theoretical_step_response_R10.pdf", width: 90%),
  caption: [Theoretical step response for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/09_sweep_signals_R10.pdf", width: 90%),
  caption: [Measured channel voltages during the frequency sweep for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/10_bode_magnitude_R10.pdf", width: 90%),
  caption: [Measured and theoretical Bode magnitude for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/11_phase_response_R10.pdf", width: 90%),
  caption: [Measured and theoretical phase response for $R = 10 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/15_bode_magnitude_R1000.pdf", width: 90%),
  caption: [Measured and theoretical Bode magnitude for $R = 1000 Omega$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/16_phase_response_R1000.pdf", width: 90%),
  caption: [Measured phase response for $R = 1000 Omega$.],
)

=== Forced-response frequency measurement

The forced response was measured with the Digilent WaveForms network analyser while sweeping the drive frequency. In the exported measurements, Channel 2 is the drive reference and Channel 1 is the measured response. The component values for the $R = 10 Omega$ measurement were $L = 4.7 "mH"$ and $C = 1 mu"F"$.

The theoretical capacitor-to-input transfer function is

#align(center)[$
  H_C(j omega) = 1/(1 - omega^2 L C + j omega R C),
  quad omega = 2 pi f
$]

The measurement CSV marks Channel 2 as a relative measurement. The channel ratio was therefore checked in both directions: Channel 1 / Channel 2 was compared with $|H_C|$, while the reciprocal was retained as a channel-convention check.

Agreement was quantified with the coefficient of determination,

#align(center)[$
  R^2 = 1 - (sum_i (y_i - hat(y)_i)^2)/(sum_i (y_i - bar(y))^2)
$]

and the normalized root-mean-square error,

#align(center)[$
  "NRMSE" = 100%
  (sqrt((1/n) sum_i (y_i - hat(y)_i)^2))/(y_"max" - y_"min")
$]

The measured frequencies and voltages were read from the exported network-analyser CSV.

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/10_bode_magnitude_R10_channel_comparison.pdf", width: 90%),
  caption: [Measured channel ratios and theoretical capacitor-voltage gain for $R = 10 Omega$, $L = 4.7 "mH"$, and $C = 1 mu"F"$.],
)

#figure(
  image("../../../Målinger til svingningsprojektet/RCL kredsløbet/plots/11_phase_response_R10_with_theory.pdf", width: 90%),
  caption: [Measured and theoretical phase response using the network analyser's phase convention.],
)

