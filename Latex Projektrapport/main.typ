#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 2.65cm, right: 2.65cm),
  numbering: none,
  footer: none,
)
#set text(font: "Tinos", size: 10pt, lang: "en")
#set par(justify: true, first-line-indent: 0pt, spacing: 0.55em, leading: 0.62em)
#set document(
  title: "Free and Driven Harmonic Oscillations",
  author: "Holger, Sebastian, Liv, Casper, Nicole",
)
#set heading(numbering: "1.1")
#set math.equation(numbering: n => context {
  let chapter = counter(heading).get().first()
  [(#chapter.#n)]
})
#set table(
  fill: white,
  stroke: 0.55pt + black,
  inset: (x: 6pt, y: 5pt),
)
#show table: set block(above: 1em, below: 1.2em)
#show table.cell: set text(size: 9pt)
#show table.header: set text(weight: "bold")
#show figure: set block(above: 1em, below: 1.1em)
#show figure.caption: it => {
  set text(size: 9pt)
  set align(center)
  it
}
#show raw: set text(font: "DejaVu Sans Mono", size: 7.2pt)
#show link: it => {
  set text(fill: black)
  it
}
#show footnote.entry: it => {
  set par(leading: 0.5em, spacing: 0.25em)
  set text(size: 7.5pt)
  it
}
#show footnote: set text(size: 7.5pt)
#show list: set block(above: 0.6em, below: 0.8em)
#show enum: set block(above: 0.6em, below: 0.8em)
#show heading.where(level: 1): it => {
  counter(math.equation).update(0)
  pagebreak(weak: true)
  block(above: 0pt, below: 0.85em, breakable: false)[
    #set text(size: 20pt, weight: "bold")
    #it
  ]
}
#show heading.where(level: 2): it => block(above: 1.35em, below: 0.65em, breakable: false)[
  #set text(size: 13pt, weight: "bold")
  #it
]
#show heading.where(level: 3): it => block(above: 1.05em, below: 0.45em, breakable: false)[
  #set text(size: 11pt, weight: "bold")
  #it
]

#align(center)[
  #v(0.8cm)
  #image("Figurer/SDU_logo.png", width: 22%)
  #v(1.0cm)
  #text(size: 12pt)[Experimental project report]
  #v(1.5cm)
  #text(size: 22pt, weight: "bold", hyphenate: false)[Free and Driven Harmonic Oscillations]
  #v(0.45cm)
  #text(size: 16pt)[in a Torsion Pendulum and an RLC Circuit]
  #v(0.8cm)
  #line(length: 75%, stroke: 0.7pt + black)
  #v(1.5cm)
  #table(
    columns: 2,
    align: (right, left),
    stroke: none,
    fill: none,
    inset: 5pt,
    [*Course*], [Experimental Design and Modelling],
    [*Semester*], [1],
    [*Supervisor*], [Volodymyr Zenin],
    [*Submission date*], [15 December 2026],
  )
]
#v(1fr)
#block[
  #align(center)[
  #text(size: 14pt, weight: "bold")[Group members]
  #v(0.35cm)
  Holger #h(0.8em)  Sebastian #h(0.8em)  Liv #h(0.8em)  Casper #h(0.8em)  Nicole
  #v(0.8cm)
  #text(size: 12pt)[University of Southern Denmark]
  ]
]

#pagebreak()
#set page(
  numbering: "i",
  number-align: center,
  header: context [
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      text(size: 8pt)[Contents],
      text(size: 8pt)[#counter(page).display("i")],
    )
    #v(-0.35em)
    #line(length: 100%, stroke: 0.5pt + black)
  ],
  footer: none,
)
#show outline.entry: set block(above: 0.28em)
#outline(title: [Contents], depth: 3)
#pagebreak()
#set page(
  numbering: "1",
  number-align: center,
  header: context [
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      context {
        let hs = query(heading.where(level: 1).before(here()))
        if hs.len() > 0 {
          let h = hs.last()
          let chapter = counter(heading).at(h.location()).first()
          text(size: 8pt)[Chapter #chapter. #h.body]
        }
      },
      text(size: 8pt)[#counter(page).display()],
    )
    #v(-0.35em)
    #line(length: 100%, stroke: 0.5pt + black)
  ],
  footer: context align(center)[#counter(page).display()],
)
#counter(page).update(1)

= Introduction
<introduction>
The Physics Behind Harmonic Waves come from the observance of waves
created by objects in motion.

The field of science in classical mechanics spans more than 400 years,
from mathematicians and physicists such as Galileo Galilei, Christiaan
Huygens, Robert Hooke, Joseph Fourier, and Sir Isaac Newton.
#footnote[\(The Editors of Encyclopaedia Britannica, n.d.).]

The resemblance of a harmonic wave can be described by the second order
differential equation having an acceleration or inertia.

$ frac(d^2 x, d t^2) $

a type of damping in its movemet:

$ 2 zeta frac(d x, d t) $

and a type of of recovering/restoring term:

$ omega_0^2 x $

All this combined gives us the second-order differential equation:

$ frac(d^2 x, d t^2) + 2 zeta frac(d x, d t) + omega_0^2 x = 0 $

For our project, we want to test the hypothesis of a homogeneous wave
forming when having a torsion pendulum in motion and an RCL-circuit
under transient motion.

And see if we can find the different components corresponding to the
different values for an analogous formula for the general differential
equation of harmonic waves.

Furthermore, we want to test the values of the harmonic wave function
when having a changing homogeneous sinusoidal driving force on the
experimental setup.

= Theory
<theory>
== The General harmonic Oscillation in linear systems
<the-general-harmonic-oscillation-in-linear-systems>
Damped Harmonic Oscillation in a system can in general be descriped from
the relation between the different motions described from the second
order differential equation#footnote[\(Wikipedia contributors 2026a).]:

$ frac(d^2 x, d t^2) + 2 zeta omega_0 frac(d x, d t) + omega_0^2 x = f $<eq:generalsecond>

Here $zeta$ is the damping ratio for our system, and $omega_0$ is the
natural frequency of the oscillation#footnote[\(Zenin 2026).].

When describing the harmonic oscillation the value of damping ratio
varies from:

- Underdamped $zeta < 1$

- Critical damped $zeta = 1$

- Overdamped $zeta > 1$

#figure(image("Figurer/damping-ratio.png", width: 70.0%),
  caption: [
    Graph over the behavior of the damped harmonic oscillator depending
    on the damping ratio #footnote[\(Encyclopedia.pub, n.d.).]
  ]
)
<fig:dampingfigur>

Solving the second order differential equation leads to different
solutions depending on the damping of the system and also the forced
response the input function $f$ drives the equation
@eq:generalsecond towards.

For the general solution you first determine the homogenous solution
given by setting equation
@eq:generalsecond equal to zero. And
determining the roots of the second order polynomial that fulfills
@eq:generalsecond

$ frac(d^2 x, d t^2) + 2 zeta omega_0 frac(d x, d t) + omega_0^2 x = 0\
arrow.b.double\
x^2 + 2 zeta omega_0 x + omega_0^2 = 0 $

#figure(
  align(center)[#table(
    columns: 4,
    align: (center,center,center,center,),
    table.header([Damping], [$zeta$ value], [Roots], [General solution],),
    table.hline(),
    [Underdamped], [$zeta < 1$], [$r_(1\,2) = - zeta omega_0 plus.minus i omega_0 sqrt(1 - zeta^2)$], [$x\(t\)= e^(- zeta omega_0 t)\(A cos\(omega_d t\)+ B sin\(omega_d t\)\)$],
    [Critical
    damped], [$zeta = 1$], [$r_(1\,2) = - zeta omega_0$], [$x\(t\)=\(A + B t\)e^(- zeta omega_0 t)$],
    [Overdamped], [$zeta > 1$], [$r_(1\,2) = - zeta omega_0 plus.minus omega_0 sqrt(zeta^2 - 1)$], [$x\(t\)= A e^(r_1 t) + B e^(r_2 t)$],
  )]
  , caption: [General solution for the second order differential
  equation depending on the damping ratio $zeta$.]
  , kind: table
  )

=== Particular solution
<particular-solution>
When having a system under transient forced response oscillation, the
system driven by the recovering of the harmonic wave from the second
order differential equation, don't damped down to zero but gets carried
by the driving factor for the oscillation controlling what equilibrium
the damping effect try to reach. The oscillation of the system will
therefor always try transiently to get back to equilibrium following the
force of the driving factor of the system. This creates spikes and
decays in the oscillation depending on the frequency and phase of the
forced response. For a sinusoidal homogenous wave as the driving factor
we can describe our new second order differential equation:

$ frac(d^2 x, d t^2) + 2 zeta omega_0 frac(d x, d t) + omega_0^2 x = f_0 * c o s\(omega t\) $
where the particular part of the second order differential equation can
be expressed as:

$ f\(t\)= f_0 e^(i\(omega t\)) $ When rearranging terms and making a
substitution we get that the particular solution to the second order
differential equation can be expressed as:

$ Z_0 = frac(f_0, omega_0^2 - omega^2 + 2 i zeta omega_0 omega) $ Here
$Z_0$ are equal to $\|Z_0\|e^(i phi)$ where $phi$ are the phase shift of
the driven oscillation and the term $\|Z_0$ can be characterized as the
amplitude of the oscillating wave.

We can find $phi$ by taking the argument: $phi = arg\(Z_0\)$:

$ phi = tan^(- 1) (frac(2 omega omega_0 zeta, omega^2 - omega^2)) $

Since the solution are a complex number taking: $R e\(Z\)$ gives us the
value for x.

When measuring the forced response for an oscillating system, one
important frequency usually stand out, namely the resonance
frequency#footnote[\(Wikipedia contributors 2026b).], the resonance
frequency, depending on the system, can be expressed in different ways.
The general formula for resonance frequency is equal to:
$ omega_r = omega_0 sqrt(1 - 2 zeta^2) $

== Harmonic oscillation in a torsion pendulum
<harmonic-oscillation-in-a-torsion-pendulum>
From Newton's second law for rotation, the net torque acting on the disc
is $ sum tau = I dot.double(theta)\, $ where $I$ is the moment of
inertia and $dot.double(theta)$ is the angular acceleration. The
restoring torque from the springs follows Hooke's law for torsion:
$ tau_(upright(k)) = - k theta\, $ where $k$ is the torsional spring
constant and $theta$ is the angular displacement from equilibrium. The
damping torque is $ tau_(upright(d)) = - b dot(theta)\, $ where $b$ is
the damping coefficient. An applied motor torque is denoted by
$tau_(upright(m o t o r))\(t\)$. The sum of the torques is therefore
$ I dot.double(theta) = - k theta - b dot(theta) + tau_(upright(m o t o r))\(t\). $
With the motor switched off, $tau_(upright(m o t o r)) = 0$, so the
equation of motion is
$ I dot.double(theta) + b dot(theta) + k theta = 0 . $ Dividing by $I$
gives the standard second-order equation
$ dot.double(theta) + 2 zeta omega_0 dot(theta) + omega_0^2 theta = 0\, $
where
$ 2 zeta omega_0 = b / I\,#h(2em) omega_0^2 = k / I\,#h(2em) zeta = frac(b, 2 sqrt(I k)) . $
Here $omega_0$ is the undamped natural angular frequency and $zeta$ is
the damping ratio.

To find the free response, we seek a solution of the form
$theta\(t\)= C upright(e)^(r t)$. Substitution into the differential
equation gives the characteristic equation
$ r^2 + 2 zeta omega_0 r + omega_0^2 = 0\, $ whose roots are
$ r = - zeta omega_0 plus.minus omega_0 sqrt(zeta^2 - 1) = - frac(b, 2 I) plus.minus sqrt((frac(b, 2 I))^2 - k / I) . $

The form of the free response depends on the damping:

- For an underdamped system, $zeta < 1$, define the damped angular
  frequency
  $ omega_(upright(d)) = omega_0 sqrt(1 - zeta^2) = sqrt(k / I - (frac(b, 2 I))^2) . $
  The solution can then be written as
  $ theta\(t\)= upright(e)^(- zeta omega_0 t) (C_1 cos \( omega_(upright(d)) t \) + C_2 sin \( omega_(upright(d)) t \)) = A upright(e)^(- zeta omega_0 t) cos\(omega_(upright(d)) t + phi\). $
  For initial conditions $theta\(0\)= theta_0$ and
  $dot(theta)\(0\)= dot(theta)_0$, the constants are
  $ C_1 = theta_0\,#h(2em) C_2 = frac(dot(theta)_0 + zeta omega_0 theta_0, omega_(upright(d))) . $
  Thus $A = sqrt(C_1^2 + C_2^2)$ and $phi = "atan2"\(- C_2\,C_1\)$.

- For critical damping, $zeta = 1$, the repeated root is
  $r = - omega_0$, giving
  $ theta\(t\)=\(C_1 + C_2 t\)upright(e)^(- omega_0 t) . $

- For an overdamped system, $zeta > 1$, both roots are real and
  distinct, giving
  $ theta\(t\)= C_1 upright(e)^(r_1 t) + C_2 upright(e)^(r_2 t)\,#h(2em) r_(1\,2) = - zeta omega_0 plus.minus omega_0 sqrt(zeta^2 - 1) . $

In the underdamped case, the amplitude and phase are set by the initial
conditions, and the exponential factor describes the decay of the
motion.

#heading(level: 3, numbering: none)[Forced oscillations]
<forced-oscillations>
When the motor is on, the pendulum is driven by an external torque and
its equation of motion becomes
$ I dot.double(theta) + b dot(theta) + k theta = tau_(upright(m o t o r))\(t\). $
For a sinusoidal driving torque
$tau_(upright(m o t o r))\(t\)= T_0 cos\(omega t\)$, use the complex
representation $T_0 upright(e)^(upright(i) omega t)$ and seek a
particular solution
$theta_(upright(p))\(t\)= C upright(e)^(upright(i) omega t)$.
Substituting this trial solution into the equation gives
$ C = frac(T_0, k - I omega^2 + ⅈ b omega) . $ The denominator has
magnitude $ Z = sqrt(\(k - I omega^2\)^2 +\(b omega\)^2) $ and phase
$ phi = "atan2"\(b omega\,k - I omega^2\). $ Taking the real part of the
complex solution gives the steady-state angular displacement
$ theta_(upright(p))\(t\)= T_0 / Z cos\(omega t - phi\). $ The complete
response is the sum of this particular solution and the free response.
For a damped system, the free response decays, leaving the steady-state
oscillation.

#heading(level: 3, numbering: none)[Resonance frequency]
<resonance-frequency>
The steady-state amplitude is largest when $Z$ is smallest. Writing
$x = omega^2$, we have $ Z^2 =\(k - I x\)^2 + b^2 x . $ Differentiating
with respect to $x$ and setting the derivative to zero gives
$ - 2 I\(k - I x\)+ b^2 & = 0\,\
x_(upright(r)) & = k / I - frac(b^2, 2 I^2)\,\
omega_(upright(r))^2 & = x_(upright(r)) = k / I - frac(b^2, 2 I^2) = omega_0^2 - (frac(b, 2 I))^2 . $
Therefore, when this quantity is positive, the resonance angular
frequency is
$ omega_(upright(r)) = sqrt(omega_0^2 - (frac(b, 2 I))^2) . $

#heading(level: 3, numbering: none)[Torsion-pendulum setup]
<torsion-pendulum-setup>
The two springs act on the disc at a radius $R$, with tensions $T_1$ and
$T_2$. Their combined torque, including damping, is
$ \(T_1 - T_2\)R - b dot(theta) = I dot.double(theta) . $

== Electrical harmonic Oscillation in RCL Curcuit
<electrical-harmonic-oscillation-in-rcl-curcuit>
When talking about an RCL Circuit we primarily see that this circuit is
build up of the three components, as seen in figure: @fig:screenshot002

#figure(image("Figurer/screenshot002.png", width: 70.0%),
  caption: [
    Circuit diagram for a series RCL circuit with variable power source
    #footnote[\(Storr, n.d.).]
  ]
)
<fig:screenshot002>

- A resistor

- A Inductor

- A Capacitor

Along the Circuit the voltage drop over each of the three components
#footnote[\(Trench, n.d.).] can be calculated separately, for the first
component the resistor, the given voltage drop over the circuit are
given by#footnote[\(Author(s), n.d.).]: $ V_R = I R $ Where I is the
current through the system and R are the respective resistance for the
resistor.

For the next component the Inductor the voltage drop can be found by
using the general definition of voltage drop over the conductor given
by#footnote[\(Halliday et al., n.d.).]:

$ V_I = L frac(d i, d t) $ Where L is the inductance of the coil and
$frac(d i, d t)$ are the change in current through the system.

For the Last component, we find that the voltage over the capacitor can
be seen as the change in stored electrical charge over the capacitance
of the capacitor: $ V_C = Q / C $

The given change in charge over the time interval that the capacitor
charges are given as:

$ Q\(t\)= Q_0 + integral_0^t I\(tau\)d tau $

If we follow the Kirchhoff Voltage law over the whole closed system we
get that the systems combined voltage drop are given by the equation:
$ L frac(d i, d t) + R I + 1 / C Q = 0 $

When having a voltage source delivering the voltage to the system, we
see that for the Kirchhoff voltage law, the whole closed systems voltage
are equal to#footnote[\(Storr, n.d.).]:

$ V_s - V_R - V_L - V_C = 0 $

And when we rearrange terms for the equation we see that we get:

$ V_s = L frac(d i, d t) + R I + 1 / C Q = 0 $

For the whole system we see that we can substitute $I = frac(d Q, d t)$
and then we get the equation:

$ V_s = L frac(d^2 Q, d t^2) + R frac(d Q, d t) + 1 / C Q $<eq:andenordens>
Since we are measuring the voltage over the capacitor, we want to
calculate the differential equation for voltage, this we do by
substituting $V_C = Q\/C$

By this substitution and dividing by $L C$, we get:
$ frac(V_s, L C) = frac(d^2 V_C, d t^2) + R / L frac(d V_C, d t) + frac(V_C, L C) $<eq:rigtigandenordens>

We now see that we have created an inhomogeneous second order
differential equation. Where we have the general homogenous
characteristic equation that should be fulfilled for this type of
equation should be:

$ V_C^2 + R / L V_C + frac(1, L C) = 0 $<eq:Andengrads>

Here we can use the general formula for finding roots for the equation
that are equal to:

$ r = frac(- R / L plus.minus sqrt(\(R / L\)^2 - 4\/L C), 2) $

== Damped Oscillation
<damped-oscillation>
When characterizing the motion of the RCL Circuit there are typically
three types of oscillations depending on the damping of the system.
These are characterized from our root with the different dampings
leading to different relations for the value of #footnote[\(Physics
Bootcamp, n.d.).] $ alpha = frac(R, 2 L) $

and $ omega_0 = 1 / sqrt(L C) $#footnote[\(Author(s), n.d.).]

=== Underdamped Oscillation
<underdamped-oscillation>
From the roots of the general solution of the second order equation, we
firstly can experience an underdamped motion, described as when the
discriminant $alpha < omega_0$ and the damping ratio:
$ zeta = alpha / omega_0 < 1 $ Under these circumstances the general
solution for the homogenous part of the equation are given by the
complex solution characterized by the complex conjugate of our
roots:@eq:Andengrads
$ V_C\(t\)= e^(- alpha t) (A cos \( omega_d t \) + B sin \( omega_d t \)) $
where $omega_d = sqrt(omega_0^2 - alpha^2)$#footnote[\(Halliday et al.,
n.d.).] The oscillation envelope decays with time constant
$tau_(upright(d)) = 1\/alpha = 2 L\/R$, since
$e^(- alpha t) = e^(- t\/tau_(upright(d)))$. Here $t$ is elapsed time,
whereas $tau_(upright(d))$ is the time for the envelope to fall to
$1\/e$ of its initial value.

=== Critical damping
<critical-damping>
Under the experience of critical damping the motion of the RCL Circuit
decay as seen in figure exponentially @fig:dampingfigur

At the critical damping point the discriminant of the equation
@eq:Andengrads are equal to
$alpha = omega_0\,$ and $zeta = 1$since this is the case we have a
double root at this specific damping given as: $ r_1 = r_2 = - alpha $
The general solution for equation
@eq:Andengrads are equal to:
$ V_C\(t\)= A e^(- alpha t) + B t e^(- alpha t) $

=== Overdamping
<overdamping>
When a system experiences overdamping, the effect of the harmonic
oscillation are more abrupt than at critical damping, that leads to the
damping being created by the resistance of the RCL circuit are so large
that it no longer experiences oscillation when coming to rest. The
damping are so large that it takes more time for the system to come to
rest than at critical damping. At overdamping the damping ratio are
$zeta > 1$ that leads to the real general homogenous solution to the
second order differential equation
@eq:andenordens being equal to:
$r_(1\,2) = - alpha plus.minus sqrt(alpha^2 - omega_0^2)$
$ V_C\(t\)= A e^(r_1 t) + B e^(r_2 t) $

== Forced response
<sec:forced_response>
Depending on the forced oscillation created from the voltage source the
particular solution depends on the generated wave function. For the
driven oscillation, if we have a direct DC signal given to the system
the value: $V_s$ will be a constant value, not dependent on time, and
the particular general solution will take into account that the
inhomogeneous part is a polynomial of degree 0, so the solution will be
equal to some constant value: $V_p = A$

Since we for the whole setup on the RCL circuit are dependent on the
driven oscillation from the voltage supply we have the equation from the
earlier chapter: @eq:rigtigandenordens
$ frac(V_s, L C) = frac(d^2 V_C, d t^2) + R / L frac(d V_C, d t) + frac(V_C, L C) $

If the generated inhomogeneous equation are equal to a forced
oscillation from the voltage source that are equal to sine wave function
$ V_s\(t\)= frac(V_0, L C) c o s\(omega\(t\)t\) $ The second order
differential equation will equal:

$ frac(d^2 V_C, d t^2) + 2 zeta omega_0 frac(d V_C, d t) + omega_0^2 V_C = frac(V_0, L^2 C^2) c o s\(omega t\) $

The particular solution for the steady state inhomogeneous wave will be
equal to:

$ V_C\(t\)= frac(V_0, omega C Z) c o s\(omega t + phi\) $

Where $Z$ are the impedance of the system given by
$ Z = sqrt(R^2 +\(omega L - frac(1, omega C)\)^2) $

And $phi$ are the phase shift of our sinus wave function, given by:

$ phi = tan^(- 1) (frac(R, omega L - frac(1, omega C))) + n pi $

= Experiment 1: torsion pendulum 
<experiment-1-torsion-pendulum>
== beskrivelse af forsøg
<beskrivelse-af-forsøg>
The purpose of this experiment is to examine the oscillatory motion in a
mechanical torsion pendulum. A torsion pendulum consists of a disc that
can rotate around a fixed axis, where a wire creates a turning force
that works against the rotation when the disc is turned. The experiment
aims to investigate the oscillations of the pendulum and examine how
they are affected by factors such as damping and external forces. By
measuring the angle of the pendulum as a function of time, the motion of
the oscillations can be analysed and compared with the theoretical model
of harmonic and damped oscillations.

== forsøgsopstilling
<forsøgsopstilling>
The experimental setup consists of a round metal disc mounted on a
rotary motion sensor at the top of a stand. On each side of the disc,
there is a spring connected to the disc with some strings. The strings
are wrapped around the disc, so the springs hang vertically on each
side. At the bottom of the setup, a motor is mounted. The motor pulls a
string, which causes the disc to rotate. The motor is used to apply an
external force to the system, allowing the oscillations of the disc to
be investigated. The rotation sensor measures the angle of the disc as a
function of time, and the measurements are transferred to a computer,
where the motion can be analysed.

== Forsøgsprocedure
<forsøgsprocedure>
The experimental setup used for both the free and driven oscillations is
shown in figure x. When investigating the free oscillations, the motor
was first turned on to set the disc in motion using the string. The
motor was allowed to run for a period of time and was then turned off.
After this, the disc could continue to oscillate without the periodic
influence from the motor. The rotation sensor recorded the angle of the
disc as a function of time, making it possible to investigate the period
and damping of the oscillations. When investigating the driven
oscillations, the motor was used to influence the disc through the
string. The motor created a periodic external force, which caused the
disc to oscillate. During the experiment, the driving frequency was
continuously changed by slowly lowering the voltage supplied to the
motor. This made it possible to observe and measure how the oscillations
of the disc responded across a range of frequencies. It was especially
relevant to investigate how the amplitude of the oscillations changed
with the frequency, and whether resonance occurred, where the amplitude
became particularly large.

= Experiment 2: Series RCL Oscillation
<experiment-2-series-rcl-oscillation>
== Damping
<damping>
When speaking about oscillation from the RCL circuit, you can
disintegrate the different oscillations into three main grupped
depending on the damping for the oscillation

#strong[Underdamping] When having an underdamping characterized as
$R^2 lt.double 4 L\/C$, The system will experience a slow but steadily
increasing damping and lowering and amplitude.

#strong[Critical damping] Under critical damping, as shown in
Figure~@fig:dampingfigur, the response decays without oscillation. This
occurs when the relationship between resistance and capacitance is:
$ R^2 = 4 L\/C $

#strong[Overdamping]

== Forsøgsbeskrivelse
<forsøgsbeskrivelse>
The purpose of this experiment is to examine the oscillatory motion in a
mechanical torsion pendulum. A torsion pendulum consists of a disc that
can rotate around a fixed axis, where a wire creates a turning force
that works against the rotation when the disc is turned. The experiment
aims to investigate the oscillations of the pendulum and examine how
they are affected by factors such as damping and external forces. By
measuring the angle of the pendulum as a function of time, the motion of
the oscillations can be analyzed and compared with the theoretical model
of harmonic and damped oscillations

== forsøgsopstilling
<forsøgsopstilling-1>
The experimental setup consists of a round metal disc mounted on a
rotary motion sensor at the top of a stand. On each side of the disc,
there is a spring connected to the disc with some strings. The strings
are wrapped around the disc, so the springs hang vertically on each
side. At the bottom of the setup, a motor is mounted. The motor pulls a
string, which causes the disc to rotate. The motor is used to apply an
external force to the system, allowing the oscillations of the disc to
be investigated. The rotation sensor measures the angle of the disc as a
function of time, and the measurements are transferred to a computer,
where the motion can be analyzed.

== Forsøgsprocedure
<forsøgsprocedure-1>
The experimental setup shown in
Figures~@fig:rlc-setup-overview -- @fig:rlc-board-connections was used to
investigate both free and driven oscillations. During the measurements,
one channel of the measurement unit recorded the amplified input voltage
supplied to the circuit, while a second channel measured the voltage
across a specific component, such as the resistor or capacitor to
observe the system's response. To examine driven oscillations, matlab
was used to sweep through a range of driving frequencies, making it
possible to measure how the amplitude and phase angle changed and to
identify the resonant frequency. Additionally, by changing the values of
the resistor, capacitor, and inductor in the circuit, different damping
regimes could be realized and recorded for comparison with the
theoretical model.

#figure(image("Figurer/rlc-measurement-setup-overview.jpeg", width: 76.0%),
  caption: [
    Overview of the Digilent measurement unit and RCL circuit board.
  ]
)
<fig:rlc-setup-overview>

#figure(image("Figurer/rlc-board-overview.jpeg", width: 76.0%),
  caption: [
    Closer view of the RCL circuit board and measurement unit.
  ]
)
<fig:rlc-board-overview>

#figure(image("Figurer/rlc-board-connections.jpeg", width: 70.0%),
  caption: [
    Close-up of the circuit-board connections and attached component.
  ]
)
<fig:rlc-board-connections>

- Noget elektrisk noget

== Result
<result>
After empirically measuring and collecting data for the RCL experiment,
we obtained measured data points for the different damping regimes and
transient responses of the circuit. For the first measurements, we kept
the capacitance and inductance constant at $C = 1 thin upright(mu F)$
and $L = 4.7 thin upright(m H)$, and changed only the resistance to
create the different damping regimes. For these values we get that the
$omega_0$ are equal to:

$ omega_0 = 1 / sqrt(L C) = 1 / sqrt(1 thin upright(mu F) dot.op 4.7 thin upright(m H)) = 14586.50 thin upright(r a d thin s^(- 1)) $

From the formula for the damping factor $zeta$ we find that the critical
damping for the specific components, are given as:

$ R_(upright(c r i t i c a l)) = 2 sqrt(L / C) = 2 sqrt(frac(4.7 thin upright(m H), 1 thin upright(mu F))) = 137.11 thin upright(Omega) $

=== Underdamped response
<underdamped-response>
For each transient-response plot, the measured resistance is used as the
resistance in the theoretical model. The model parameters below use
$R = 10 thin upright(Omega)$ and $R = 100 thin upright(Omega)$,
respectively. The plots use the decay rates and frequencies listed in
the theoretical models, rather than recalculating them from the
displayed model resistance. The tables below show the theoretical
response for each resistance. The constants $A$ and $B$ are left
unspecified and depend on the initial conditions. #strong[Nominal
measurement values]

- $C = 1 thin upright(mu F)$

- $L = 4\,7 thin upright(m H)$

- $R = 10 thin upright(Omega)$

- $R = 100 thin upright(Omega)$

#block[
\@p2.5cmp4.3cmp3.3cmp3.3cm\@ Parameter & Relation &
$R = 10 thin upright(Omega)$ & $R = 100 thin upright(Omega)$ \ Damping
rate $alpha$ & $alpha = frac(R, 2 L)$ & $1063.83 thin upright(s^(- 1))$
& $10638.30 thin upright(s^(- 1))$ \ Damping ratio $zeta$ &
$zeta = alpha / omega_0$ & $0.07293$ & $0.729$ \ Quality factor $Q$ &
$Q = frac(1, 2 zeta)$ & $6.856$ & $0.686$ \ Damped angular frequency
$omega_d$ & $omega_d = sqrt(omega_0^2 - alpha^2)$ &
$14547.65 thin upright(r a d thin s^(- 1))$ &
$9979.61 thin upright(r a d thin s^(- 1))$ \ & \

]
​<tab:underdamped-parameters>

#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,left,),
    table.header([Measured/model
      $R$], [$omega_d thick\(upright(r a d thin s^(- 1))\)$], [$V_C\(t\)thick\(upright(V)\)$],),
    table.hline(),
    [$10 thin upright(Omega)$], [$14547.65$], [$upright(e)^(- 1063.83 t) (A cos \( 14547.65 t \) + B sin \( 14547.65 t \))$],
    [$100 thin upright(Omega)$], [$9979.61$], [$upright(e)^(- 10638.30 t) (A cos \( 9979.61 t \) + B sin \( 9979.61 t \))$],
  )]
  , caption: [Theoretical underdamped responses using the measured
  resistance as the model resistance.]
  , kind: table
  )
<tab:underdamped-transient>

#figure(image("Figurer/22_transient_response_R10.pdf", width: 92.0%),
  caption: [
    Measured transient response for $10 Omega$ underdamped free
    oscillation
  ]
)

#figure(image("Figurer/20_transient_response_R100.pdf", width: 92.0%),
  caption: [
    Measured transient response for $R = 100 thin upright(Omega)$
  ]
)

=== Critical damping
<critical-damping-1>
For the critical damping, we tried to get as close as possible in the
resistance regime to the theoretically calculated critical resistance of
$R = 137.11 thin upright(Omega)$. To do this and with the components
available in the component stock, we measured the free damped
oscillation at $130 Omega$ and $136\,8 Omega$. To create the
$136\,8 Omega$ resistance, we solded a $130 Omega$ and a $6\,8 Omega$
resistor together.

#figure(
  align(center)[#table(
    columns: 3,
    align: (center,center,left,),
    table.header([$R_(upright(m o d e l))$], [$omega_d thick\(upright(r a d thin s^(- 1))\)$], [Theoretical
      $V_C\(t\)$],),
    table.hline(),
    [$130 thin upright(Omega)$], [$4637.13$], [$upright(e)^(- 13829.79 t)\(A cos\(4637.13 t\)+ B sin\(4637.13 t\)\)$],
    [$136.8 thin upright(Omega)$], [$985.18$], [$upright(e)^(- 14553.19 t)\(A cos\(985.18 t\)+ B sin\(985.18 t\)\)$],
    [$R_(upright(c r i t i c a l)) = 137.11 thin upright(Omega)$], [$0$], [$\(A + B t\)upright(e)^(- 14586.50 t)$],
  )]
  , caption: [values for the parameters for critical damped oscillated
  RCL circuits]
  , kind: table
  )
<tab:critical-transient>

#figure(image("Figurer/21_transient_response_R130.pdf", width: 92.0%),
  caption: [
    Earlier measured transient response for nominal
    $R = 130 thin upright(Omega)$, with
    $R_(upright(m o d e l)) = 130 thin upright(Omega)$.
  ]
)

#figure(image("Figurer/23_transient_response_R136_8.pdf", width: 92.0%),
  caption: [
    Measured transient response using measured and model resistance
    $R = 136.8 thin upright(Omega)$, $L = 4.7 thin upright(m H)$, and
    $C = 1 thin upright(mu F)$.
  ]
)

=== Overdamped response
<overdamped-response>
For the theoretical overdamped responses, the characteristic decay rates
are shown in the table:

#figure(
  align(center)[#table(
    columns: 4,
    align: (center,center,center,center,),
    table.header([$R$], [$alpha thick\(upright(s^(- 1))\)$], [$zeta$], [Theoretical
      $V_C\(t\)$],),
    table.hline(),
    [$150 thin upright(Omega)$], [$19893.62$], [$1.364$], [$A upright(e)^(- 6366.24 t) + B upright(e)^(- 33421.00 t)$],
    [$200 thin upright(Omega)$], [$19148.94$], [$1.313$], [$A upright(e)^(- 6742.66 t) + B upright(e)^(- 31555.22 t)$],
    [$1000 thin upright(Omega)$], [$109574.47$], [$7.512$], [$A upright(e)^(- 975.21 t) + B upright(e)^(- 218173.72 t)$],
  )]
  , caption: [Overdamped parameters for the transiet RCL circuits]
  , kind: table
  )
<tab:overdamped>

#figure(image("Figurer/17_transient_response_R1000.pdf", width: 92.0%),
  caption: [
    Measured transient Overdamped response for
    $R = 1000 thin upright(Omega)$.
  ]
)

#figure(image("Figurer/18_transient_response_R150.pdf", width: 92.0%),
  caption: [
    Measured overdamped response for $R = 150 thin upright(Omega)$.
  ]
)

#figure(image("Figurer/19_transient_response_R200.pdf", width: 92.0%),
  caption: [
    Measured Overdamped transient response for
    $R = 200 thin upright(Omega)$.
  ]
)

=== Forced-response frequency measurement
<forced-response-frequency-measurement>
For the forced response, the steady-state capacitor voltage is
$ V_C\(t\)= frac(V_0, omega C Z) cos\(omega t + phi\)\, $ where the
impedance and phase are
$ Z = sqrt(R^2 + (omega L - frac(1, omega C))^2)\,#h(2em) phi = tan^(- 1) (frac(R, omega L - frac(1, omega C))) + n pi . $

#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Calculated quantity], [Value],),
    table.hline(),
    [Resistance $R$], [$10 thin upright(Omega)$],
    [Natural frequency $f_0$], [$2321.51 thin upright(H z)$],
    [Angular frequency
    $omega_0$], [$14586.50 thin upright(r a d thin s^(- 1))$],
    [Capacitor-voltage peak frequency
    $f_(upright(p e a k))$], [$2309.13 thin upright(H z)$],
    [Capacitor voltage at peak
    $V_(C\,upright(p e a k))$], [$6.874 V_0$],
  )]
  , caption: [Values for Forced response for the 10 $Omega$ RCL circuit]
  , kind: table
  )
<tab:forced-response-theoretical>

For the driven oscillation, a network analysis was made with the
Digilent measuring tool to measure the magnitude and phase response of
the RCL circuit:

#figure(image("Figurer/10_bode_magnitude_R10_channel_comparison.pdf", width: 90.0%),
  caption: [
    Measured Voltage peak as a function of frequency with
    $R = 10 thin Omega$, $L = 4.7 thin upright(m H)$, and
    $C = 1 thin upright(mu F)$
  ]
)

#figure(image("Figurer/11_phase_response_R10_with_theory.pdf", width: 90.0%),
  caption: [
    Phase change for the forced response with $R = 10 thin Omega$,RCL
    circuit under transiet Bode analysis
  ]
)

We also measured the forced response for the $R = 1000 thin Omega$ RCL
circuit, to see the difference between a underdamped and overdamped
system, for this setup the different values for the change in voltage
over frequency where equal to:

#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([Calculated quantity], [Value],),
    table.hline(),
    [Resistance $R$], [$1000 thin upright(Omega)$],
    [Natural frequency $f_0$], [$2321.51 thin upright(H z)$],
    [Angular frequency
    $omega_0$], [$14586.50 thin upright(r a d thin s^(- 1))$],
    [Capacitor-voltage peak frequency
    $f_(upright(p e a k))$], [$0 thin upright(H z)$ (DC)],
    [Capacitor voltage at peak $V_(C\,upright(p e a k))$], [$V_0$],
  )]
  , caption: [Values for Forced response for the 1000 $Omega$ RCL
  circuit]
  , kind: table
  )
<tab:forced-response-theoretical-r1000>

#figure(image("Figurer/15_bode_magnitude_R1000_channel_comparison.pdf", width: 90.0%),
  caption: [
    Measured Voltage peak as a function of frequency with
    $R = 1000 thin Omega$, $L = 4.7 thin upright(m H)$, and
    $C = 1 thin upright(mu F)$ under transient bode analysis of the
    measured RCL circuit
  ]
)
<fig:forced-response-r1000>

for the bode analysis of the two functions i think i have to add some
theoretical values for the bode analysis followed by the wikipedia for
the formular for the theoretical bode analysis.

= Analogier
<analogier>
Krav til den del af projektet der handler om analogier:

1. Undersøg og beskriv hvornår der kan siges at være analogi mellem to
fysiske domæner.

== question 1
<question-1>
There is an analogy between two physical domains when there is a
connection between their physical properties, so they can be described
using the same mathematical model. A physical domain is an area of
physics that deals with certain types of physical quantities. For
example, mechanics is a domain where forces and motion are studied,
while electricity is a domain where voltage, current and electric charge
are studied. Even though two systems belong to different physical
domains, they can still behave in a similar way. This does not mean that
they work in exactly the same way, but that there can be some common
connections between the physical quantities that describe them. To
investigate whether there is an analogy between two systems, it is
therefore necessary to look at how the different physical quantities
affect each other and whether their mathematical descriptions have the
same structure. An example is a mechanical oscillating system and an
electrical circuit. In a mechanical system, a mass or a pendulum can be
set into oscillation, while an electrical circuit can have oscillations
in current and voltage. Even though the movements are different, both
systems can have properties such as oscillations, damping and resonance.
If the mathematical relationships between the physical quantities are
similar, the systems can therefore be considered analogues. An analogy
between two physical domains is useful because knowledge of one system
can be used to better understand the other. If two systems can be
described using the same mathematical model, the same calculation
methods can, for example, be used to investigate their behaviour. This
makes it possible to compare systems, even though they are based on
different physical principles.

== question 2
<question-2>
=== Differences between the systems
<differences-between-the-systems>
The two systems studied in the project are a mechanical torsion pendulum
and an electrical RLC circuit. Although both systems can produce
oscillations, there are major differences in how they work physically.
The torsion pendulum is a mechanical system where a metal disc rotates
around a fixed axis. The disc is connected to two springs, which create
a torque that tries to bring the disc back to its equilibrium position.
When the disc is turned and released, it will start to rotate back and
forth. The motion can be observed directly by measuring the angle of the
disc over time. The RLC circuit, on the other hand, is an electrical
system where the oscillations do not involve physical movement, but
changes in electric charge, current and voltage. The capacitor stores
energy in an electric field, while the coil stores energy in a magnetic
field. Energy is transferred between these two components, which creates
electrical oscillations. These oscillations cannot be seen directly, but
can be studied by measuring the voltage and current in the circuit.
Another difference is how the systems lose energy. In the torsion
pendulum, energy is lost through friction and air resistance. In the RLC
circuit, energy is mainly lost through the resistor, where electrical
energy is converted into heat. The systems therefore lose energy in
different physical ways, even though the result in both cases is damped
oscillations.

=== Similarities between the systems
<similarities-between-the-systems>
Similarities between the systems Although the systems work differently,
they have several important similarities. Both systems can have free and
driven oscillations. In free oscillations, the system is first set in
motion or given an initial input. After this, it is allowed to oscillate
without any further external influence. In the torsion pendulum, this
happens when the motor first sets the disc in motion and is then turned
off. In the RLC circuit, free oscillations can occur when the capacitor
is charged and then allowed to discharge through the coil and the
resistor. In driven oscillations, both systems are affected by a
periodic external force. In the torsion pendulum, this happens with the
help of the motor, which affects the disc through the string. In the RLC
circuit, this happens by applying an alternating voltage to the circuit.
In both cases, it is possible to examine how the oscillations of the
system depend on the frequency of the external input. Another important
similarity is that both systems have damping. This means that the
amplitude of the oscillations becomes smaller over time during free
oscillations because the systems lose energy. If the systems are
affected by a suitable frequency, resonance can also occur. In this
case, the amplitude becomes especially large because the external
frequency is close to the natural frequency of the system. Resonance can
therefore be studied in both systems by changing the frequency of the
external input and measuring how the system responds.

=== Comparison at component level
<comparison-at-component-level>
Comparison at component level It is also possible to compare the two
systems at component level. Although the components work in different
physical ways, several of them have similar functions in the systems.
For example, the moment of inertia of the metal disc in the torsion
pendulum has a similar role to the inductance of the coil in the RLC
circuit. In the same way, the torsional stiffness of the springs can be
compared to the capacitance of the capacitor, while the mechanical
damping corresponds to the resistance in the circuit. The connection
between the components can be seen in the table below, where the
different components are compared based on their functions in the
systems.

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,left,left,),
    table.header([Torsion pendulum], [RLC circuit], [Similarity in
      function],),
    table.hline(),
    [Moment of inertia of the metal disc], [Inductance of the
    coil], [Resists rapid changes in motion or current],
    [Torsional stiffness of the springs], [Capacitance of the
    capacitor], [Contributes to the oscillations and natural frequency
    of the system],
    [Mechanical damping], [Electrical resistance], [Causes energy loss
    and damping],
    [Angle of the disc], [Electric charge], [Describes the current state
    of the system],
    [Torque from the motors], [Applied voltage], [Provides the external
    input to the system],
  )]
  , caption: [Your table caption]
  , kind: table
  )
<tab:your-label>

As shown in the table, there is a connection between the functions of
the individual components. However, this does not mean that the
components are physically the same. Instead, they have similar roles in
the mathematical descriptions of the systems. For example, the metal
disc and the coil store energy in different ways, but both resist rapid
changes in the system. It is therefore possible to compare the analogy
down to component level, since the individual components can be compared
based on their functions and their place in the mathematical models.

== question 3
<question-3>
3. Beskriv hvilken indflydelse de enkelte komponenters parametre har på
de to systemer.

#strong[Torsion pendulum]

In the torsion pendulum, there are three main parameters that affect the
oscillations of the system: the moment of inertia, the stiffness of the
springs and the damping.

#strong[The moment of inertia (I)] describes how much the disc resists
changes in its rotational motion. If the moment of inertia increases, it
becomes harder to change the rotational speed of the disc. This means
that the disc oscillates more slowly, and the natural frequency of the
system decreases. If the moment of inertia decreases, the disc can
change its rotational motion more easily, and the natural frequency
increases.

#strong[The stiffness of the springs ($kappa$)] determines how much
restoring torque the springs create when the disc is rotated away from
its equilibrium position. If the springs become stiffer, they pull
harder towards the equilibrium position. This causes the disc to
oscillate faster, and the natural frequency increases. If the springs
are less stiff, the restoring torque becomes smaller, and the disc
oscillates more slowly.

#strong[The damping (b)] describes how much energy the system loses
during oscillations. Damping can be caused by friction and air
resistance, among other things. If the damping increases, the amplitude
of the oscillations decreases faster because the system loses more
energy. If the damping decreases, the oscillations will continue for a
longer time before they stop. Damping also affects resonance, as greater
damping results in a lower resonance amplitude.

#strong[RLC circuit]

In the RLC circuit, the main parameters that affect the oscillations of
the system are the inductance of the coil, the capacitance of the
capacitor and the resistance.

#strong[The inductance (L)] describes the coil's ability to resist
changes in the current. If the inductance increases, it becomes harder
to change the current quickly. This means that the natural frequency of
the circuit decreases. If the inductance decreases, the current can
change more quickly, and the natural frequency increases.

#strong[The capacitance (C)] describes the capacitor's ability to store
electrical charge. If the capacitance increases, the capacitor can store
more charge at the same voltage. This causes the natural frequency of
the circuit to decrease. If the capacitance decreases, the natural
frequency increases. #strong[The resistance (R)] determines how much
electrical energy is converted into heat in the circuit. If the
resistance increases, the damping also increases, and the oscillations
disappear faster. If the resistance decreases, the damping becomes
smaller, and the oscillations can continue for a longer time. Resistance
also affects resonance, as a higher resistance results in a lower
resonance amplitude.

== question 4
<question-4>
4. Redegør for om det i praksis er lige enkelt at forme en dæmpet 2.
ordens svingning i de to systemer?

Both the torsion pendulum and the RLC circuit can be described as damped
second order oscillating systems. In practice, however, there is a
difference in how easily the parameters of the systems can be changed
and how their oscillations can therefore be controlled. In the torsion
pendulum, the oscillations depend on the moment of inertia of the disc,
the stiffness of the springs and the damping, among other things. The
stiffness of the springs and the moment of inertia of the disc affect
the natural frequency of the system, while the damping determines how
quickly the oscillations decrease. However, it can be difficult to
control the damping precisely, as it depends on friction and air
resistance, among other things. These factors can be difficult to change
in a controlled way. In addition, the position and tension of the
springs can also affect the oscillations, which means that small changes
in the setup can lead to different results. In the RLC circuit, it is
easier to change some of the system's parameters because the resistor,
capacitor and coil are separate components. For example, if the aim is
to change the damping, the resistor can be replaced with one of a
different value. A higher resistance results in greater damping, while a
lower resistance results in less damping. This makes it possible to
investigate how different resistance values affect the oscillations of
the circuit and whether the circuit becomes underdamped, critically
damped or overdamped. An important difference between the two systems is
therefore that the damping in the torsion pendulum depends more on the
physical conditions of the setup, while the damping in the RLC circuit
can be changed more easily by replacing a component. However, this does
not mean that the RLC circuit is completely without limitations, since
the internal resistance of the coil and the actual values of the
components can also affect the results.

== question 5
<question-5>
5. Sammenlign eksperimentelle data og teoretiske resultater - og
redegør i detaljer for eventuelle fejlkilder, som ikke er medtaget i
jeres matematiske modeller.

Mangler bare at gutterne bliver færdig med forsøgende, redegørelsen er
lavet, den skal bare rettes.

One possible source of error in the experiment is that the two springs
may not have had exactly the same tension and were not placed
symmetrically on each side of the disc. This can affect the total
restoring torque from the springs and therefore change the oscillation
of the disc. If the springs do not apply the same force, the equilibrium
position of the disc may shift, and the oscillations may become less
symmetrical than expected in the theoretical model. Another possible
source of error is that the string connecting the springs to the disc
may have changed position or slipped slightly during the experiment.
This can change the point where the force acts and the distance from the
axis of rotation. Since torque depends on both the size of the force and
this distance, even small changes can affect the force acting on the
disc. This may especially affect the measurements of the period and
amplitude of the oscillations. Another possible source of error is
changes in the motor speed during the experiment. When investigating the
driven oscillations, the frequency was changed by lowering the voltage
supplied to the motor. However, the motor speed may not have changed
evenly with the voltage. This may have caused uncertainty in the actual
driving frequency. This can affect the determination of the resonance
frequency, since the measured amplitude depends on the relationship
between the driving frequency of the motor and the natural frequency of
the pendulum. Finally, there may be some uncertainty in the measurements
from the rotation sensor. The sensor measures the angle of the disc as a
function of time, but the measurements have limited accuracy and may be
affected by friction in the sensor's axis. This friction can cause
additional damping of the oscillations, which may not be fully included
in the theoretical model. Overall, these sources of error may cause
differences between the experimental measurements and the theoretical
results.

One possible source of error in the RLC circuit experiment is the
internal resistance of the coil. An ideal coil is often assumed to only
have inductance, but a real coil consists of a wire with a certain
electrical resistance. This resistance adds to the total resistance of
the circuit and therefore also increases the damping of the
oscillations. If the internal resistance of the coil is not included in
the theoretical model, the actual damping will be greater than the
calculated damping. It can also affect the resonance of the circuit and
cause a difference between the measured and calculated response. This
means that the total resistance of the circuit does not only come from
the separate resistor connected to the circuit. Another possible source
of error is that the actual components may have slightly different
values from the ones given. Resistors, capacitors and coils all have a
certain tolerance, which means that their actual values may be slightly
different from the values used in the calculations. Since the resonance
frequency depends on both inductance and capacitance, even small
differences in these values can cause the measured resonance frequency
to differ from the theoretical value. There may also be small amounts of
electrical noise or measurement errors from the measuring equipment and
the connections in the circuit. These factors can affect the measured
voltage signals and make it more difficult to determine the amplitude
and phase accurately. It is therefore important to remember that the
theoretical model describes an ideal RLC circuit, while the real circuit
is also affected by the actual properties of the components and the
limitations of the measuring equipment.

== question 6
<question-6>
6. Undersøg og beskriv overordnet hvad begrebet ”analogi” i fysikkens
verden kan anvendes til.

= konklusion
<konklusion>
For the oscillating Torsion pendulum and RCL we saw that the general
charactoristics for the second order differental equation for the
harmonic wave show up in both damped systems and fit our collected
empirical datapoints. we see that for the torsion pendulum the damping
can be controlled and measured scientificaly with a change in the
damping frictive power corresponding to a exponential damping for the
system. likewise we see in the RCL circuit that a higher resistans
contributes to a higher dampingkoefficient controlling if the damping
are underdamped, criticaly damped or overdamped. For both experiments we
also saw how a characteristic forces response homogeunus sine wave could
change the behaviour of the system to swing with the forced oscillation
in a predictable way depending on the phase and frequency controlled by
the particular solution to the second order differental equation for the
two experimental setups.

#heading(level: 1, numbering: none)[References]

#block[
#block[
Author(s). n.d. “Transient Analysis.” Chap. 4 in #emph[Electrical
Engineering].

] <ref-electrical_engineering_transient>
#block[
Encyclopedia.pub. n.d. “Step Response of a Damped Harmonic Oscillator
for Various Damping Ratios.” Accessed December 9, 2026.
#link("https://encyclopedia.pub/media/common/202210/mceclip0-63467f7db5b20.png").

] <ref-encyclopedia_harmonic_response>
#block[
Halliday, David, Robert Resnick, and Jearl Walker. n.d. “Damped
Oscillations in an RLC Circuit.” 31.2 in #emph[Principles of Physics].
Wiley.

] <ref-halliday_damped_rlc>
#block[
Physics Bootcamp. n.d. “Damping by Resistance.” Accessed November 13,
2026. #link("https://www.physicsbootcamp.org/Damping-by-Resistance").

] <ref-physicsbootcamp_damping_resistance>
#block[
Storr, Wayne. n.d. “Series RLC Circuit Analysis.” Electronics Tutorials.
Accessed November 4, 2026.
#link("https://www.electronics-tutorials.ws/accircuits/series-circuit.html").

] <ref-storr_series_rlc>
#block[
The Editors of Encyclopaedia Britannica. n.d. “Simple Harmonic Motion.”
Accessed December 9, 2026.
#link("https://www.britannica.com/science/simple-harmonic-motion").

] <ref-britannica_simple_harmonic_motion>
#block[
Trench, William F. n.d. “6.3: The RLC Circuit.” Mathematics LibreTexts.
Accessed November 4, 2026.
#link("https://math.libretexts.org/Bookshelves/Differential_Equations/Elementary_Differential_Equations_with_Boundary_Value_Problems_(Trench)/06:_Applications_of_Linear_Second_Order_Equations/6.03:_The_RLC_Circuit").

] <ref-trench_rlc_circuit>
#block[
Wikipedia contributors. 2026a. “Harmonic Oscillator.”
#link("https://en.wikipedia.org/wiki/Harmonic_oscillator").

] <ref-wikipedia_harmonic_oscillator>
#block[
Wikipedia contributors. 2026b. “Resonance.”
#link("https://en.wikipedia.org/wiki/Resonance")[Https:/\/en.wikipedia.org/wiki/Resonance].

] <ref-wikipedia_resonance>
#block[
Zenin, Vladimir. 2026. #emph[Supervisor].

] <ref-teacher_lecture>
] <refs>

#pagebreak()
#outline(title: "List of figures", target: figure.where(kind: image))
#pagebreak()
#outline(title: "List of tables", target: figure.where(kind: table))
#pagebreak()
#counter(heading).update(0)
#set heading(numbering: "A.1")
#pagebreak()

= List of signs
<list-of-signs>
#heading(level: 2, numbering: none)[Mechanical system]
<mechanical-system>
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sign], [Definition], [Dimensions], [SI unit],),
    table.hline(),
    [$theta$], [Angular displacement], [---], [rad],
    [$dot(theta)$], [Angular velocity], [$upright(T)^(- 1)$], [rad/s],
    [$dot.double(theta)$], [Angular
    acceleration], [$upright(T)^(- 2)$], [rad/s$""^2$],
    [$tau$], [Net torque], [$upright(M L)^2 upright(T)^(- 2)$], [N m],
    [$tau_(upright(k))$], [Restoring torsion
    torque], [$upright(M L)^2 upright(T)^(- 2)$], [N m],
    [$tau_(upright(d))$], [Damping
    torque], [$upright(M L)^2 upright(T)^(- 2)$], [N m],
    [$tau_(upright(m o t o r))$], [Applied motor
    torque], [$upright(M L)^2 upright(T)^(- 2)$], [N m],
    [$T_0$], [Amplitude of the applied motor
    torque], [$upright(M L)^2 upright(T)^(- 2)$], [N m],
    [$I$], [Moment of inertia], [$upright(M L)^2$], [kg m$""^2$],
    [$k$], [Torsional spring
    constant], [$upright(M L)^2 upright(T)^(- 2)$], [N m/rad],
    [$b$], [Mechanical damping
    coefficient], [$upright(M L)^2 upright(T)^(- 1)$], [N m s/rad],
    [$R$], [Radius or resistance, depending on the
    section], [varies], [m or $Omega$],
    [$T_1\,T_2$], [Spring tensions], [$upright(M L T)^(- 2)$], [N],
    [$x$], [General displacement], [$upright(L)$], [m],
    [$t$], [Elapsed time], [$upright(T)$], [s],
    [$f$], [General forcing function], [varies], [varies],
    [$f_0$], [Amplitude of the forcing function], [varies], [varies],
    [$Z_0$], [Complex response amplitude], [varies], [varies],
    [$zeta$], [Damping ratio], [---], [---],
    [$omega_0$], [Undamped natural angular
    frequency], [$upright(T)^(- 1)$], [rad/s],
    [$omega_(upright(d))$], [Damped angular
    frequency], [$upright(T)^(- 1)$], [rad/s],
    [$omega_(upright(r))$], [Resonance angular
    frequency], [$upright(T)^(- 1)$], [rad/s],
    [$omega$], [Angular driving
    frequency], [$upright(T)^(- 1)$], [rad/s],
    [$phi$], [Phase shift], [---], [rad],
    [$alpha$], [Damping factor], [$upright(T)^(- 1)$], [s$""^(- 1)$],
    [$tau_(upright(d))$], [Damping time constant], [$upright(T)$], [s],
    [$r\,r_1\,r_2$], [Characteristic
    roots], [$upright(T)^(- 1)$], [s$""^(- 1)$],
    [$A\,B\,C_1\,C_2$], [Constants determined by initial
    conditions], [varies], [varies],
    [$upright(i)$], [Imaginary unit], [---], [---],
  )]
  , kind: table
  )

#heading(level: 2, numbering: none)[Electrical system]
<electrical-system>
#figure(
  align(center)[#table(
    columns: 4,
    align: (left,left,left,left,),
    table.header([Sign], [Definition], [Dimensions], [SI unit],),
    table.hline(),
    [$V_s\,v_s$], [Supply
    voltage], [$upright(M L)^2 upright(T)^(- 3) upright(I)^(- 1)$], [V],
    [$V_r\,V_I\,V_c$], [Voltage across resistor, inductor, and
    capacitor], [$upright(M L)^2 upright(T)^(- 3) upright(I)^(- 1)$], [V],
    [$V_0$], [Amplitude of the supply
    voltage], [$upright(M L)^2 upright(T)^(- 3) upright(I)^(- 1)$], [V],
    [$I$], [Electric current], [$upright(I)$], [A],
    [$Q$], [Electric charge], [$upright(I T)$], [C],
    [$Q_0$], [Initial electric charge], [$upright(I T)$], [C],
    [$R$], [Resistance], [$upright(M L)^2 upright(T)^(- 3) upright(I)^(- 2)$], [$Omega$],
    [$L$], [Inductance], [$upright(M L)^2 upright(T)^(- 2) upright(I)^(- 2)$], [H],
    [$C$], [Capacitance], [$upright(M)^(- 1) upright(L)^(- 2) upright(T)^4 upright(I)^2$], [F],
    [$alpha$], [Damping factor
    $R\/\(2 L\)$], [$upright(T)^(- 1)$], [s$""^(- 1)$],
    [$omega_0$], [Natural angular
    frequency], [$upright(T)^(- 1)$], [rad/s],
    [$omega_(upright(d))$], [Damped angular
    frequency], [$upright(T)^(- 1)$], [rad/s],
    [$omega$], [Angular driving
    frequency], [$upright(T)^(- 1)$], [rad/s],
    [$zeta$], [Damping ratio], [---], [---],
    [$Z$], [Impedance
    magnitude], [$upright(M L)^2 upright(T)^(- 3) upright(I)^(- 2)$], [$Omega$],
    [$phi$], [Phase shift], [---], [rad],
    [$tau_(upright(d))$], [Damping time constant], [$upright(T)$], [s],
    [$r\,r_1\,r_2$], [Characteristic
    roots], [$upright(T)^(- 1)$], [s$""^(- 1)$],
  )]
  , kind: table
  )

= Group contract
<group-contract>
#heading(level: 2, numbering: none)[Gruppekontrakt FT503 2026]
<gruppekontrakt-ft503-2026>
#heading(level: 3, numbering: none)[Punkt 1: Overordnet]
<punkt-1-overordnet>
Vi følger SDU's retningslinjer, Code of conduct og AI-retningslinjer.

#heading(level: 3, numbering: none)[Punkt 2: Mødetider og gruppeforhold]
<punkt-2-mødetider-og-gruppeforhold>
- 2 gange om ugen: fredag i eksperimentel design og modellering og
  flydende online eller fysisk.

- Vi afholder det akademiske kvarter, og man anses for at komme for sent
  hvis man ikke gør.

- Vi begynder til aftalt tid, uanset fremmøde.

- Vi afholder pause på 15 minutter efter hver time, med hyggesnak. Der
  sættes evt. en timer hvis vi er trætte.

- Alle skal have hørt og sagt god for en større beslutning. Beslutningen
  kan godkendes på mødet eller på Messenger.

- Vi laver en Messenger-gruppe, hvor vi kommunikerer med hinanden uden
  for studietid.

- I ferier og weekend er det forståeligt ikke at følge med, men generelt
  har man set hvad andre har skrevet inden for 24 timer.

- Ved akut situation må man ringe til gruppen.

- Man kan ikke blive tildelt arbejde fra et møde, man ikke selv deltog i
  og gav mundtlig accept til.

- Når vi aftaler møder, aftaler vi hvor lang tid mødet skal vare.

- Vi aftaler næste mødegang under det igangværende møde og skriver det i
  Messengergruppen.

#heading(level: 3, numbering: none)[Arbejdsbyrde og arbejdstider]
<arbejdsbyrde-og-arbejdstider>
- Efter kl. 21:00--09:00 skal man ikke forvente kontakt fra gruppen, og
  man er ikke forpligtet til at være aktiv. Ved ferie og weekend gælder
  reglen ikke.

- Når man vælger at stå for et stykke arbejde, angiver man mundtligt,
  hvornår arbejdet kan være færdigt.

- Arbejdsbyrden forventes at være 20 % per person.

- Man er ikke forpligtet til at lave mere end to timers arbejde mellem
  hvert møde.

- Fire af fem personer kan pålægge en person en opgave.

- Roller kan være flydende, men har et oprindelsespunkt.

#heading(level: 3, numbering: none)[Motivation og forventninger]
<motivation-og-forventninger>
Alle skal føle, at de kan stå inde for og sige god for afleveringer.

#heading(level: 3, numbering: none)[Styrke og udviklingspunkter]
<styrke-og-udviklingspunkter>
/ Holger: #block[
Kan godt lide at koordinere og organisere gruppearbejde og
arbejdsprocesser og er arbejdsom og flittig. Kan blive utålmodig, hvis
han kan se, at han selv kan løse en opgave alene, og kan opleve angst,
hvis gruppen sakker bagud i forhold til andre grupper og tidsplanen.
]

/ Casper: #block[
Er god til at stille de rigtige spørgsmål og sikre, at teorien kan
forklares, så alle forstår den. Kan godt blive overvældet af en
arbejdsopgave.
]

/ Nicole: #block[
Er god til at tænke positivt og elsker at hjælpe andre. Kan nemt blive
distraheret.
]

/ Liv: #block[
Har en tendens til at distrahere andre gennem samtaler. Målsætning: være
mere fokuseret.
]

/ Sebastian: #block[
Er en sand skrivemaskine, særligt i teori. Målsætning: skrive mere med
færre, vigtigere sætninger.
]

#figure(image("Figurer/Gruppekontrakt underskrifter.png", height: 38.0%),
  caption: [
    Signatures for the group contract
  ]
)

= Project schedule
<app:project-schedule>
The schedule below is transcribed from the project-planning spreadsheet
and is still a work in progress. Its timeline is labelled only as
periods, so the start and duration values are retained without assigning
calendar dates or a unit.

#figure(
  align(center)[#table(
    columns: 6,
    align: (left,center,center,center,center,center),
    table.header(
      [Activity],
      [Planned start],
      [Planned duration],
      [Actual start],
      [Actual duration],
      [Complete],
    ),
    table.hline(),
    [Data collection for torsion pendulum], [1], [2], [1], [4], [25%],
    [Write general RLC theory], [1], [3], [--], [--], [--],
    [Conduct RLC experiment], [3], [3], [--], [--], [--],
    [Write torsion-pendulum theory], [2], [3], [--], [--], [--],
    [Write experimental setup section], [5], [2], [--], [--], [--],
    [Write analogies/discussion section], [6], [3], [--], [--], [--],
    [Write conclusion], [8], [1], [--], [--], [--],
    [Review], [9], [1], [--], [--], [--],
    [Submit report], [10], [--], [--], [--], [--],
  )]
  , caption: [Planned and recorded project schedule]
  , kind: table
  )

= Declaration of the use of AI
<app:ai-declaration>
#heading(level: 2, numbering: none)[AI declaration]
<ai-declaration>
#strong[Jeg/vi har benyttet generativ kunstig intelligens til
udfærdigelse af denne opgave.]

#strong[GAI-værktøjer:] Copilot og indbygget AI-værktøj i Vores IDE,
Microsoft Visual studio code.

#strong[Anvendelser]

- #strong[\[X\]] Struktur

- #strong[\[X\]] Sammenfatning af større mængder information

- #strong[\[X\]] Analyse og/eller fortolkning af data, litteratur,
  teorier, m.v.

- #strong[\[X\]] Korrektur på sprog eller sproglig feedback

- #strong[\[X\]] Generering af billede, kort, tabeller, lyd, video, m.v.

- #strong[\[X\]] Programmering

#strong[Forklaring af anvendelsen]

For vores brug af Ai, har dette været til at generere layoutet for
tabeller og billeder i Latex uden generering af indhold, hjælp med
rettelser i Matlab kode for generering af Grafer, gentagne udførte
beregninger, opstilling af kapitler og rettelser/forbedringer af den
tekniske kode bag vores latex document for layout, samt til hjælp af
oversættelse af sætninger og overførsel af data fra et documentlayout
til et andet, f.eks. fra word-tekst til Latex kode.

Ai er også blevet brugt til at finde stavefejl og fejlbehæftede
matematiske beregninger som ikke svarede til de rigtige værdier som stod
i vores Teoriafsnit. Ai er også blevet brugt til at finde den bedst
teoretisk fittede værdi for vores dataanalyse, ud fra vores egen
beregnede teoretiske modeller.

#strong[Kritisk forholden sig til AI's svar]

Ved brug af AI har vi været meget fokuseret på ikke at uddelegere
arbejdsområder som potentielt kunne nedsætte vores læringsudbytte af
vores projekt, og tænkt over hvor dette værktøj kunne højne
produktiviteten i f.eks. At undgå at bruge timer på at opstille tabeller
og indskrive vores allerede målte datapunkter fra en dokumenttype til en
anden. Generelt har fokus ligget på at undgå at bruge AI til den
videnstunge og lærerige proces, og mere på at give os mere tid til at
fordybe os i de ting som virkelig betyder noget for projektet og skære
ned i de ting som tager lang tid uden at skabe bedre forståelse for
projektet og som et værktøj til at hjælpe med repetitive arbejdsopgaver.

== Author contrubtion list
<author-contrubtion-list>
= Matlab script code
<matlab-script-code>
#heading(level: 2, numbering: none)[Torsion pendulum]
<torsion-pendulum>
```matlab

clear;
clc;
close all;

%% 1. Import data

scriptDir = fileparts(mfilename('fullpath'));
csvPath = fullfile(scriptDir, 'Projekt%20data.csv');

opts = detectImportOptions(csvPath, ...
    'DecimalSeparator', ',');

T = readtable(csvPath, opts);

%% 2. Extract datasets

% 5 Mm - Experiment 1 (2 datasets)
t15 = T.Time_s_5MmFrie1;
rad15 = T.Angle_ChP2_rad_5MmFrie1;

t25 = T.Time_s_5MmFrie2;
rad25 = T.Angle_ChP2_rad_5MmFrie2;

t35_5mm = T.Time_s_5MmFrie3;
rad35_5mm = T.Angle_ChP2_rad_5MmFrie3;

% 6.5 Mm - Experiment 2 (3 datasets)
t165 = T.Time_s_6_5MmFrie1;
rad165 = T.Angle_ChP2_rad_6_5MmFrie1;

t265 = T.Time_s_6_5MmFrie2;
rad265 = T.Angle_ChP2_rad_6_5MmFrie2;

t365 = T.Time_s_6_5MmFrie3;
rad365 = T.Angle_ChP2_rad_6_5MmFrie3;

% 3.5 Mm - Experiment 3 (3 datasets)
t35_1 = T.Time_s_3_5MmDrie1;
rad35_1 = T.Angle_ChP2_rad_3_5MmDrie1;
t35_2 = T.Time_s_3_5MmFrie2;
rad35_2 = T.Angle_ChP2_rad_3_5MmFrie2;
t35_3 = T.Time_s_3_5MmFrie3;
rad35_3 = T.Angle_ChP2_rad_3_5MmFrie3;

%% 3. Define starting times

t_start5 = 2.350;
t_start65 = 3.150;
t_start35 = 3.450;

%% 4. Remove invalid measurements and preceding data

% 5 Mm - Experiment 1
valid15 = isfinite(t15) & isfinite(rad15) & t15 >= t_start5;
t15 = t15(valid15);
rad15 = rad15(valid15);

valid25 = isfinite(t25) & isfinite(rad25) & t25 >= t_start5;
t25 = t25(valid25);
rad25 = rad25(valid25);

valid35_5mm = isfinite(t35_5mm) & isfinite(rad35_5mm) & t35_5mm >= t_start5;
t35_5mm = t35_5mm(valid35_5mm);
rad35_5mm = rad35_5mm(valid35_5mm);

% 6.5 Mm - Experiment 2
valid165 = isfinite(t165) & isfinite(rad165) & t165 >= t_start65;
t165 = t165(valid165);
rad165 = rad165(valid165);

valid265 = isfinite(t265) & isfinite(rad265) & t265 >= t_start65;
t265 = t265(valid265);
rad265 = rad265(valid265);

valid365 = isfinite(t365) & isfinite(rad365) & t365 >= t_start65;
t365 = t365(valid365);
rad365 = rad365(valid365);

% 3.5 Mm - Experiment 3
valid35_1 = isfinite(t35_1) & isfinite(rad35_1) & t35_1 >= t_start35;
t35_1 = t35_1(valid35_1);
rad35_1 = rad35_1(valid35_1);

valid35_2 = isfinite(t35_2) & isfinite(rad35_2) & t35_2 >= t_start35;
t35_2 = t35_2(valid35_2);
rad35_2 = rad35_2(valid35_2);

valid35_3 = isfinite(t35_3) & isfinite(rad35_3) & t35_3 >= t_start35;
t35_3 = t35_3(valid35_3);
rad35_3 = rad35_3(valid35_3);

%% 5. Sort measurements according to time

[t15, order] = sort(t15);
rad15 = rad15(order);

[t25, order] = sort(t25);
rad25 = rad25(order);

[t35_5mm, order] = sort(t35_5mm);
rad35_5mm = rad35_5mm(order);

[t165, order] = sort(t165);
rad165 = rad165(order);

[t265, order] = sort(t265);
rad265 = rad265(order);

[t365, order] = sort(t365);
rad365 = rad365(order);

[t35_1, order] = sort(t35_1);
rad35_1 = rad35_1(order);

[t35_2, order] = sort(t35_2);
rad35_2 = rad35_2(order);

[t35_3, order] = sort(t35_3);
rad35_3 = rad35_3(order);

%% 6. Fit and plot each individual recording

plotDampedFit(t15, rad15, '5 mm - free oscillation 1');
plotDampedFit(t25, rad25, '5 mm - free oscillation 2');
plotDampedFit(t35_5mm, rad35_5mm, '5 mm - free oscillation 3');
plotDampedFit(t165, rad165, '6.5 mm - free oscillation 1');
plotDampedFit(t265, rad265, '6.5 mm - free oscillation 2');
plotDampedFit(t365, rad365, '6.5 mm - free oscillation 3');
plotDampedFit(t35_1, rad35_1, '3.5 mm - free oscillation 1');
plotDampedFit(t35_2, rad35_2, '3.5 mm - free oscillation 2');
plotDampedFit(t35_3, rad35_3, '3.5 mm - free oscillation 3');

%% 7. Define common time vectors for the combined average plot

t_avg5 = t15;
t_avg65 = t165;
t_avg35 = t35_1;

%% 8. Interpolate datasets onto common time vectors

% 5 Mm
rad15_interp = rad15;
rad25_interp = interp1(t25, rad25, t_avg5, 'linear', NaN);

% 6.5 Mm
rad165_interp = rad165;
rad265_interp = interp1(t265, rad265, t_avg65, 'linear', NaN);
rad365_interp = interp1(t365, rad365, t_avg65, 'linear', NaN);

% 3.5 Mm - Experiment 3
rad35_1_interp = rad35_1;
rad35_2_interp = interp1(t35_2, rad35_2, t_avg35, 'linear', NaN);
rad35_3_interp = interp1(t35_3, rad35_3, t_avg35, 'linear', NaN);

%% 9. Calculate average angles

% 5 Mm - Experiment 1
rad_all5 = [rad15_interp, rad25_interp];
rad_avg5 = mean(rad_all5, 2, 'omitnan');

% 6.5 Mm - Experiment 2
rad_all65 = [rad165_interp, rad265_interp, rad365_interp];
rad_avg65 = mean(rad_all65, 2, 'omitnan');

% 3.5 Mm - Experiment 3
rad_all35 = [rad35_1_interp, rad35_2_interp, rad35_3_interp];
rad_avg35 = mean(rad_all35, 2, 'omitnan');

%% 10. Plot the combined average curves separately from the individual fits

% Find the starting time of each curve
start5 = t_avg5(1);
start65 = t_avg65(1);
start35 = t_avg35(1);

% Shift time vectors so all curves start at zero
t_avg5_shifted = t_avg5 - start5;
t_avg65_shifted = t_avg65 - start65;
t_avg35_shifted = t_avg35 - start35;


figure;
hold on;
grid on;
box on;

plot(t_avg5_shifted, rad_avg5, 'b', 'LineWidth', 2);
plot(t_avg65_shifted, rad_avg65, 'r', 'LineWidth', 2);
plot(t_avg35_shifted, rad_avg35, 'g', 'LineWidth', 2);

xlabel('Time [s]');
ylabel('Average angle [rad]');

title('Average Angle versus Time');

legend('5 Mm', ...
       '6.5 Mm', ...
       '3.5 Mm', ...
       'Location', 'best');

hold off;

function plotDampedFit(t, theta, plotTitle)
    fitParams = fitDampedOscillation(t, theta);
    elapsedTime = t - t(1);
    fitTime = linspace(0, elapsedTime(end), 1000)';
    thetaFitSmooth = dampedOscillation(fitParams, fitTime);

    alpha = fitParams(2);
    omegaD = fitParams(3);
    omega0 = hypot(alpha, omegaD);
    zeta = alpha / omega0;

    figure;
    hold on;
    grid on;
    box on;
    plot(elapsedTime, theta, '.', 'DisplayName', 'Measurement');
    plot(fitTime, thetaFitSmooth, 'r-', 'LineWidth', 2, ...
        'DisplayName', 'Damped-oscillation fit');
    xlabel('Elapsed time [s]');
    ylabel('Angle [rad]');
    title(sprintf('%s (\\alpha = %.3g s^{-1}, \\omega_d = %.3g rad/s, \\zeta = %.3g)', ...
        plotTitle, alpha, omegaD, zeta));
    legend('Location', 'best');
    hold off;
end

function params = fitDampedOscillation(t, theta)
    t = t(:);
    theta = theta(:);
    valid = isfinite(t) & isfinite(theta);
    t = t(valid);
    theta = theta(valid);

    [t, order] = sort(t);
    theta = theta(order);
    t = t - t(1);

    if numel(t) < 5 || any(diff(t) <= 0)
        error('Each recording must contain at least five samples at distinct times.');
    end

    thetaEq0 = median(theta);
    amplitude0 = max((max(theta) - min(theta)) / 2, eps);
    sampleInterval = median(diff(t));
    centeredTheta = theta - mean(theta);
    nfft = 2^nextpow2(numel(theta));
    spectrum = abs(fft(centeredTheta, nfft));
    frequencies = (0:nfft-1)' / (nfft * sampleInterval);
    positiveFrequencies = 2:floor(nfft / 2);
    [~, peakIndex] = max(spectrum(positiveFrequencies));
    frequency0 = frequencies(positiveFrequencies(peakIndex));

    if ~isfinite(frequency0) || frequency0 <= 0
        error('Could not estimate an oscillation frequency for this recording.');
    end

    initialParams = [log(amplitude0), log(0.1), ...
        log(2 * pi * frequency0), 0, thetaEq0];
    options = optimset('Display', 'off', 'MaxFunEvals', 5000, ...
        'MaxIter', 3000, 'TolX', 1e-8, 'TolFun', 1e-10);
    objective = @(candidate) dampedFitError(candidate, t, theta);
    fittedParams = fminsearch(objective, initialParams, options);

    params = [exp(fittedParams(1)), exp(fittedParams(2)), ...
        exp(fittedParams(3)), fittedParams(4), fittedParams(5)];

    if any(~isfinite(params))
        error('The damped-oscillation fit returned non-finite values.');
    end
end

function errorValue = dampedFitError(candidate, t, theta)
    if any(~isfinite(candidate)) || any(abs(candidate(1:3)) > 50)
        errorValue = realmax;
        return;
    end

    params = [exp(candidate(1)), exp(candidate(2)), ...
        exp(candidate(3)), candidate(4), candidate(5)];
    prediction = dampedOscillation(params, t);
    if any(~isfinite(prediction))
        errorValue = realmax;
    else
        residual = prediction - theta;
        errorValue = sum(residual .^ 2);
    end
end

function theta = dampedOscillation(params, t)
    amplitude = params(1);
    alpha = params(2);
    omegaD = params(3);
    phase = params(4);
    thetaEq = params(5);
    theta = thetaEq + amplitude .* exp(-alpha .* t) .* ...
        cos(omegaD .* t + phase);
end
```

#heading(level: 2, numbering: none)[RLC circuit]
<rlc-circuit>
```matlab
% Generate the report figures for the RLC experiment.
% Run this file from any folder; paths are resolved relative to this script.

scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
dataFolder = fullfile(projectFolder, 'data');
plotFolder = fullfile(projectFolder, 'plots');
if ~isfolder(dataFolder)
    error('RCLReportPlots:MissingDataFolder', ...
        'Could not find the measurement data folder: %s', dataFolder);
end
if ~isfolder(plotFolder)
    mkdir(plotFolder);
end

set(groot, 'defaultFigureColor', 'w', ...
    'defaultAxesColor', 'w', 'defaultAxesXColor', 'k', ...
    'defaultAxesYColor', 'k', 'defaultAxesGridColor', [0.5 0.5 0.5], ...
    'defaultLegendColor', 'w', 'defaultLegendTextColor', 'k', ...
    'defaultLegendEdgeColor', 'k', 'defaultTextColor', 'k');

fprintf('Generating transient-response figures...\n');
generateTransientFigures(dataFolder, plotFolder);

fprintf('Generating network-analyzer comparison figures...\n');
generateNetworkAnalyzerFigures(dataFolder, plotFolder);

fprintf('Generating forced-response figures...\n');
generateForcedResponseFigures(dataFolder, plotFolder);

fprintf('Report figures saved to: %s\n', plotFolder);

function generateTransientFigures(dataFolder, plotFolder)
transientPlots = {
    '1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge .csv', ...
        2600, 'overdamped', [-975.21, -218173.72], ...
        '17_transient_response_R1000.pdf', ...
        'Transient response: nominal R = 1000 Ohm, model R = 1030 Ohm'
    '1muF4,7mH150Ohmmåling nu med RCL i rækkefølge .csv', ...
        3000, 'overdamped', [-6366.24, -33421.00], ...
        '18_transient_response_R150.pdf', ...
        'Transient response: nominal R = 150 Ohm, model R = 187 Ohm'
    '1muF4,7mH200Ohmmåling nu med RCL i rækkefølge .csv', ...
        1078, 'overdamped', [-6742.66, -31555.22], ...
        '19_transient_response_R200.pdf', ...
        'Transient response: nominal R = 200 Ohm, model R = 180 Ohm'
    '1muF4,7mH100Ohmmåling nu med RCL i rækkefølge .csv', ...
        800, 'underdamped', [10638.30, 9979.61], ...
        '20_transient_response_R100.pdf', ...
        'Transient response: nominal R = 100 Ohm, model R = 100 Ohm'
    '1muF4,7mH130Ohmmåling nu med RCL i rækkefølge .csv', ...
        2390, 'underdamped', [13829.79, 4637.13], ...
        '21_transient_response_R130.pdf', ...
        'Transient response: nominal R = 130 Ohm, model R = 130 Ohm'
    '1muF4,7mH10Ohmmåling nu med RCL i rækkefølge igen.csv', ...
        3300, 'underdamped', [1063.83, 14547.65], ...
        '22_transient_response_R10.pdf', ...
        'Transient response: measured and model R = 10 Ohm'
    };

for plotIndex = 1:size(transientPlots, 1)
    plotTransient(dataFolder, plotFolder, transientPlots{plotIndex, :});
end

criticalCsv = '1muF4,7mH136,8Ohmmåling nu med RCL i rækkefølge .csv';
criticalDataFolder = dataFolder;
if ~isfile(fullfile(criticalDataFolder, criticalCsv))
    oneDriveFolder = getenv('OneDrive');
    if isempty(oneDriveFolder)
        error('RCLReportPlots:MissingCriticalData', ...
            ['The R = 136.8 Ohm CSV is missing from "%s" and OneDrive ' ...
            'is not configured.'], dataFolder);
    end
    criticalDataFolder = fullfile(oneDriveFolder, ...
        'Målinger til svingningsprojektet', 'RCL kredsløbet');
end
plotTransient(criticalDataFolder, plotFolder, criticalCsv, 1, ...
    'underdamped', [14553.19, 985.18], ...
    '23_transient_response_R136_8.pdf', ...
    'Near-critical response: measured R = 136.8 Ohm, model R = 136.8 Ohm');
end

function plotTransient(dataFolder, outputFolder, csvName, startRow, ...
    modelType, modelParameters, outputName, plotTitle)
csvPath = fullfile(dataFolder, csvName);
if ~isfile(csvPath)
    error('TransientTheory:MissingCsv', ...
        'Could not find measurement data: %s', csvPath);
end

data = readtable(csvPath, 'VariableNamingRule', 'preserve');
if width(data) < 3 || height(data) < startRow + 1
    error('TransientTheory:InvalidCsv', ...
        'Expected time and two voltage channels from row %d in "%s".', ...
        startRow, csvPath);
end
data = data(startRow:end, :);
time = data{:, 1};
driveVoltage = data{:, 3};
measuredVoltage = data{:, 2};
validRows = isfinite(time) & isfinite(driveVoltage) & ...
    isfinite(measuredVoltage);
time = time(validRows);
driveVoltage = driveVoltage(validRows);
measuredVoltage = measuredVoltage(validRows);
if numel(time) < 2 || any(diff(time) <= 0)
    error('TransientTheory:InvalidTime', ...
        'Time values in "%s" must be finite and strictly increasing.', csvPath);
end

[largestDriveChange, driveStepIndex] = max(abs(diff(driveVoltage)));
if largestDriveChange > 0.1
    firstModelSample = driveStepIndex + 1;
    time = time(firstModelSample:end);
    driveVoltage = driveVoltage(firstModelSample:end);
    measuredVoltage = measuredVoltage(firstModelSample:end);
end
modelTime = time - time(1);
[theoreticalVoltage, modelCoefficients] = simulateTransientResponse( ...
    modelTime, measuredVoltage, modelType, modelParameters);
[rSquared, normalizedRmse] = fitStatistics( ...
    theoreticalVoltage, measuredVoltage);

figure('Color', 'w', 'Units', 'pixels', 'Position', [100 100 1000 760]);
layout = tiledlayout(5, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
responseAxes = nexttile(layout, 1, [4 1]);
plot(responseAxes, modelTime, driveVoltage, '-', ...
    'Color', [0.50 0.53 0.57], 'LineWidth', 0.9, ...
    'DisplayName', 'Measured input (Channel 2)');
hold(responseAxes, 'on');
plot(responseAxes, modelTime, measuredVoltage, '-', ...
    'Color', [0.12 0.36 0.62], 'LineWidth', 1.8, ...
    'DisplayName', 'Measured capacitor voltage');
plot(responseAxes, modelTime, theoreticalVoltage, '--', ...
    'Color', [0.85 0.35 0.16], 'LineWidth', 1.8, ...
    'DisplayName', 'Theoretical model');
grid(responseAxes, 'on');
set(responseAxes, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');
ylabel(responseAxes, 'Voltage (V)');
xlabel(responseAxes, 'Time relative to selected data start (s)');
xtickformat(responseAxes, '%.4f');
responseAxes.XAxis.Exponent = 0;
title(responseAxes, plotTitle, 'Interpreter', 'none', ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(responseAxes, 'Orientation', 'horizontal', ...
    'Location', 'northoutside', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');

detailsAxes = nexttile(layout);
axis(detailsAxes, 'off');
text(detailsAxes, 0.01, 0.95, makeModelAnnotation(modelType, ...
    modelParameters, rSquared, normalizedRmse, modelCoefficients), ...
    'Units', 'normalized', 'VerticalAlignment', 'top', ...
    'Interpreter', 'latex', 'FontSize', 12, 'Color', [0.2 0.2 0.2]);
exportgraphics(gcf, fullfile(outputFolder, outputName), ...
    'ContentType', 'vector');
fprintf('%s: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    outputName, rSquared, normalizedRmse);
fprintf('  Model coefficients: A = %.10g, B = %.10g\n', ...
    modelCoefficients(1), modelCoefficients(2));
end

function [theoreticalVoltage, modelCoefficients] = simulateTransientResponse( ...
    time, measuredVoltage, modelType, modelParameters)
switch modelType
    case 'underdamped'
        alpha = modelParameters(1);
        omegaD = modelParameters(2);
        basis = [exp(-alpha*time).*cos(omegaD*time), ...
            exp(-alpha*time).*sin(omegaD*time)];
    case 'overdamped'
        basis = [exp(modelParameters(1)*time), ...
            exp(modelParameters(2)*time)];
    otherwise
        error('RCLReportPlots:InvalidModelType', ...
            'Unsupported transient model type: %s', modelType);
end

basisNorms = vecnorm(basis, 2, 1);
scaledCoefficients = (basis./basisNorms) \ measuredVoltage;
modelCoefficients = scaledCoefficients./basisNorms(:);
theoreticalVoltage = basis*modelCoefficients;
end

function annotation = makeModelAnnotation( ...
    modelType, modelParameters, rSquared, normalizedRmse, coefficients)
if strcmp(modelType, 'underdamped')
    alpha = modelParameters(1);
    omegaD = modelParameters(2);
    equation = sprintf(['$V_C(t) = e^{-%.8g t}(' ...
        '%.8g\\cos(%.8g t) %+.8g\\sin(%.8g t))\\,\\mathrm{V}$'], ...
        alpha, coefficients(1), omegaD, coefficients(2), omegaD);
    parameters = sprintf(['$A = %.8g\\,\\mathrm{V},\\quad ' ...
        'B = %.8g\\,\\mathrm{V},\\quad ' ...
        '\\omega_d = %.8g\\,\\mathrm{rad/s},\\quad ' ...
        '\\tau_d = %.8g\\,\\mathrm{s}$'], ...
        coefficients(1), coefficients(2), omegaD, 1/alpha);
elseif strcmp(modelType, 'overdamped')
    characteristicRoots = modelParameters;
    equation = sprintf(['$V_C(t) = %.8g e^{%.8g t} ' ...
        '%+.8g e^{%.8g t}\\,\\mathrm{V}$'], ...
        coefficients(1), characteristicRoots(1), ...
        coefficients(2), characteristicRoots(2));
    parameters = sprintf(['$A = %.8g\\,\\mathrm{V},\\quad ' ...
        'B = %.8g\\,\\mathrm{V},\\quad s_1 = %.8g,\\quad s_2 = %.8g' ...
        '\\,\\mathrm{s^{-1}}$'], coefficients(1), coefficients(2), ...
        characteristicRoots(1), characteristicRoots(2));
else
    error('RCLReportPlots:InvalidModelType', ...
        'Unsupported transient model type: %s', modelType);
end

annotation = {equation, parameters, ...
    sprintf('$R^2 = %.3f,\\quad \\mathrm{NRMSE} = %.1f\\%%$', ...
    rSquared, normalizedRmse)};
end

function generateNetworkAnalyzerFigures(dataFolder, plotFolder)
plotR10ChannelMagnitude(dataFolder, plotFolder);
plotNetworkResponse(dataFolder, plotFolder, ...
    '1muF4,7mH1ingenOhmmåling Måling af frekvens.csv', ...
    0, 'R = 0 Ohm');
end

function plotR10ChannelMagnitude(dataFolder, plotFolder)
data = readNetworkAnalyzerCsv(fullfile(dataFolder, ...
    '1muF4,7mH10Ohmmåling Måling af frekvens.csv'));
[frequency, channel1, channel2] = extractNetworkColumns(data);
validRows = isfinite(frequency) & frequency > 0 & ...
    isfinite(channel1) & channel1 > 0 & isfinite(channel2) & channel2 > 0;
frequency = frequency(validRows);
channel1 = channel1(validRows);
channel2 = channel2(validRows);
[~, ~, outputTheory] = rclTheory(frequency, channel2, 10);
[rSquared, normalizedRmse] = fitStatistics(outputTheory, channel1);

figure('Color', 'w');
semilogx(frequency, channel1, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', 'Channel 1 measured (response)');
hold on;
semilogx(frequency, outputTheory, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('RLC theory (R^2 = %.3f, NRMSE = %.1f%%)', ...
    rSquared, normalizedRmse));
grid on;
xlabel('Frequency [Hz]');
ylabel('Channel 1 magnitude [V]');
title('Network analyser response: R = 10 Ohm, L = 4.7 mH, C = 1 uF');
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '06_network_analyzer_channel1_vs_theory_R10.pdf'), 'ContentType', 'vector');
fprintf('06_network_analyzer_channel1_vs_theory_R10.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    rSquared, normalizedRmse);
end

function plotNetworkResponse(dataFolder, plotFolder, csvName, resistance, ...
    resistanceLabel)
data = readNetworkAnalyzerCsv(fullfile(dataFolder, csvName));
[frequency, channel1, channel2, phaseMeasured] = extractNetworkColumns(data);
validRows = isfinite(frequency) & frequency > 0 & ...
    isfinite(channel1) & channel1 > 0 & isfinite(channel2) & channel2 > 0 & ...
    isfinite(phaseMeasured);
frequency = frequency(validRows);
channel1 = channel1(validRows);
channel2 = channel2(validRows);
phaseMeasured = phaseMeasured(validRows);
[gain, phaseTheory, outputTheory] = ...
    rclTheory(frequency, channel2, resistance);
measuredGain = channel1 ./ channel2;
[gainR2, gainNrmse] = fitStatistics(gain, measuredGain);
[phaseR2, phaseNrmse] = fitStatistics(phaseTheory, phaseMeasured);

figure('Color', 'w');
semilogx(frequency, measuredGain, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Measured |V_1/V_2| (R^2 = %.3f, NRMSE = %.1f%%)', ...
    gainR2, gainNrmse));
hold on;
semilogx(frequency, gain, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', 'Theory |H_C|');
grid on;
xlabel('Frequency [Hz]');
ylabel('|V_1/V_2| [V/V]');
title(sprintf('Capacitor voltage ratio: %s, L = 4.7 mH, C = 1 uF', ...
    resistanceLabel));
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '12_capacitor_voltage_ratio_R0.pdf'), 'ContentType', 'vector');
fprintf('12_capacitor_voltage_ratio_R0.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    gainR2, gainNrmse);

[voltageR2, voltageNrmse] = fitStatistics(outputTheory, channel1);
figure('Color', 'w');
semilogx(frequency, channel1, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', 'Channel 1 measured (response)');
hold on;
semilogx(frequency, outputTheory, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Channel 2 x |H_C| (R^2 = %.3f, NRMSE = %.1f%%)', ...
    voltageR2, voltageNrmse));
grid on;
xlabel('Frequency [Hz]');
ylabel('Voltage [V]');
title(sprintf('Capacitor voltage: %s, L = 4.7 mH, C = 1 uF', ...
    resistanceLabel));
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '13_capacitor_voltage_R0.pdf'), 'ContentType', 'vector');
fprintf('13_capacitor_voltage_R0.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    voltageR2, voltageNrmse);

figure('Color', 'w');
semilogx(frequency, phaseMeasured, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Measured phase (R^2 = %.3f, NRMSE = %.1f%%)', ...
    phaseR2, phaseNrmse));
hold on;
semilogx(frequency, phaseTheory, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', 'Theory (analyser sign convention)');
grid on;
xlabel('Frequency [Hz]');
ylabel('Phase [deg]');
title(sprintf('Phase response: %s, L = 4.7 mH, C = 1 uF', resistanceLabel));
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '14_phase_response_R0.pdf'), 'ContentType', 'vector');
fprintf('14_phase_response_R0.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    phaseR2, phaseNrmse);
end

function data = readNetworkAnalyzerCsv(csvPath)
if ~isfile(csvPath)
    error('NetworkAnalyzerTheory:MissingCsv', ...
        'Could not find network-analyser data: %s', csvPath);
end
data = readtable(csvPath, 'FileType', 'text', ...
    'VariableNamingRule', 'preserve');
end

function [frequency, channel1, channel2, phase] = extractNetworkColumns(data)
names = data.Properties.VariableNames;
frequencyColumn = find(contains(names, 'Frequency', 'IgnoreCase', true), 1);
channel1Column = find(contains(names, 'Channel 1 Magnitude', ...
    'IgnoreCase', true), 1);
channel2Column = find(contains(names, 'Channel 2 Magnitude', ...
    'IgnoreCase', true), 1);
phaseColumn = find(contains(names, 'Phase', 'IgnoreCase', true), 1);
if isempty(frequencyColumn) || isempty(channel1Column) || ...
        isempty(channel2Column) || isempty(phaseColumn)
    error('NetworkAnalyzerTheory:MissingColumns', ...
        'Expected frequency, both channel magnitudes, and a phase column.');
end
frequency = data{:, frequencyColumn};
channel1 = data{:, channel1Column};
channel2 = data{:, channel2Column};
phase = data{:, phaseColumn};
end

function [gain, phase, outputTheory] = rclTheory(frequency, ...
    inputMagnitude, resistance)
inductance = 4.7e-3;
capacitance = 1e-6;
omega = 2*pi*frequency;
reactance = omega*inductance - 1./(omega*capacitance);
impedanceMagnitude = sqrt(resistance.^2 + reactance.^2);
gain = 1./(omega*capacitance.*impedanceMagnitude);
phaseTheory = -pi/2 - atan2(reactance, resistance);
phase = -phaseTheory*180/pi;
outputTheory = inputMagnitude.*gain;
end

function generateForcedResponseFigures(dataFolder, plotFolder)
plotForcedResponse(dataFolder, plotFolder, ...
    '1muF4,7mH10Ohmmåling Måling af frekvens.csv', ...
    10, true, '10_bode_magnitude_R10_channel_comparison.pdf');
plotForcedResponse(dataFolder, plotFolder, ...
    ['1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge  ' ...
    'network med phase og vinkelfrekvens channel 2.csv'], ...
    1000, false, '15_bode_magnitude_R1000_channel_comparison.pdf');
end

function plotForcedResponse(dataFolder, plotFolder, csvName, resistance, ...
    plotPhase, outputName)
csvPath = fullfile(dataFolder, csvName);
if ~isfile(csvPath)
    error('ForcedResponse:MissingCsv', ...
        'Could not find network-analyzer data: %s', csvPath);
end
data = readtable(csvPath, 'FileType', 'text', ...
    'VariableNamingRule', 'preserve');
frequencyColumn = find(contains(data.Properties.VariableNames, ...
    'Frequency', 'IgnoreCase', true), 1);
channel1Column = find(contains(data.Properties.VariableNames, ...
    'Channel 1 Magnitude', 'IgnoreCase', true), 1);
channel2Column = find(contains(data.Properties.VariableNames, ...
    'Channel 2 Magnitude', 'IgnoreCase', true), 1);
phaseColumn = find(contains(data.Properties.VariableNames, ...
    'Phase', 'IgnoreCase', true), 1);
if isempty(frequencyColumn) || isempty(channel1Column) || ...
        isempty(channel2Column)
    error('ForcedResponse:MissingColumn', ...
        'Expected frequency and both channel magnitude columns in "%s".', csvPath);
end

frequency = data{:, frequencyColumn};
channel1Magnitude = data{:, channel1Column};
channel2Magnitude = data{:, channel2Column};
if plotPhase && isempty(phaseColumn)
    error('ForcedResponse:MissingPhase', ...
        'No phase column was found in "%s".', csvPath);
end
if plotPhase
    phaseMeasured = data{:, phaseColumn};
    validRows = isfinite(frequency) & frequency > 0 & ...
        isfinite(channel1Magnitude) & channel1Magnitude > 0 & ...
        isfinite(channel2Magnitude) & channel2Magnitude > 0 & ...
        isfinite(phaseMeasured);
    phaseMeasured = phaseMeasured(validRows);
else
    validRows = isfinite(frequency) & frequency > 0 & ...
        isfinite(channel1Magnitude) & channel1Magnitude > 0 & ...
        isfinite(channel2Magnitude) & channel2Magnitude > 0;
end
frequency = frequency(validRows);
channel1Magnitude = channel1Magnitude(validRows);
channel2Magnitude = channel2Magnitude(validRows);
if isempty(frequency)
    error('ForcedResponse:NoValidData', ...
        'No valid measurements were found in "%s".', csvPath);
end
[frequency, sortOrder] = sort(frequency);
channel1Magnitude = channel1Magnitude(sortOrder);
channel2Magnitude = channel2Magnitude(sortOrder);
if plotPhase
    phaseMeasured = phaseMeasured(sortOrder);
end

inductance = 4.7e-3;
capacitance = 1e-6;
omega = 2*pi*frequency;
omega0 = 1/sqrt(inductance*capacitance);
naturalFrequency = omega0/(2*pi);
dampingRatio = resistance/(2*inductance*omega0);
reactance = omega*inductance - 1./(omega*capacitance);
impedanceMagnitude = sqrt(resistance^2 + reactance.^2);
theoreticalGain = 1./(omega*capacitance.*impedanceMagnitude);
theoreticalGainDb = 20*log10(theoreticalGain);
measuredGain = channel1Magnitude./channel2Magnitude;
measuredInverseGain = channel2Magnitude./channel1Magnitude;
measuredGainDb = 20*log10(measuredGain);
measuredInverseGainDb = 20*log10(measuredInverseGain);
[gainR2, gainNrmse] = fitStatistics(theoreticalGainDb, measuredGainDb);
[inverseR2, inverseNrmse] = ...
    fitStatistics(theoreticalGainDb, measuredInverseGainDb);
if naturalFrequency < frequency(1) || naturalFrequency > frequency(end)
    error('ForcedResponse:FrequencyOutsideData', ...
        'The measured frequency range in "%s" does not include f0.', csvPath);
end

theoreticalGainAtF0 = 1/(omega0*capacitance*resistance);
theoreticalGainAtF0Db = 20*log10(theoreticalGainAtF0);
measuredGainAtF0 = interp1(frequency, measuredGain, naturalFrequency, 'linear');
measuredInverseGainAtF0 = interp1( ...
    frequency, measuredInverseGain, naturalFrequency, 'linear');
gainErrorAtF0 = 100*abs(measuredGainAtF0 - theoreticalGainAtF0) / ...
    theoreticalGainAtF0;
inverseGainErrorAtF0 = 100*abs(measuredInverseGainAtF0 - theoreticalGainAtF0) / ...
    theoreticalGainAtF0;

figure('Color', 'w', 'Position', [100 100 1000 650]);
semilogx(frequency, measuredGainDb, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Measured |V_1/V_2| (R^2 = %.3f, NRMSE = %.1f%%)', ...
    gainR2, gainNrmse));
hold on;
semilogx(frequency, measuredInverseGainDb, ...
    'Color', [0.85 0.4 0.05], 'LineStyle', ':', 'LineWidth', 1.6, ...
    'DisplayName', sprintf('Measured |V_2/V_1| (R^2 = %.3f, NRMSE = %.1f%%)', ...
    inverseR2, inverseNrmse));
semilogx(frequency, theoreticalGainDb, '--', ...
    'Color', [0.8 0.1 0.65], 'LineWidth', 2.2, ...
    'DisplayName', sprintf('RLC theory (R = %g Ohm)', resistance));
xline(naturalFrequency, 'k:', sprintf('f_0 = %.1f Hz', naturalFrequency), ...
    'LabelVerticalAlignment', 'middle');
grid on;
xlabel('Frequency [Hz]');
ylabel('Magnitude [dB]');
title(sprintf('Forced response: R = %g Ohm, L = 4.7 mH, C = 1 uF', ...
    resistance));
legend('Location', 'best');
text(0.02, 0.03, {
    sprintf('zeta = %.3f', dampingRatio)
    sprintf('|H_C(f_0)| = %.4f V/V (%+.2f dB)', ...
        theoreticalGainAtF0, theoreticalGainAtF0Db)
    sprintf('V_1/V_2 at f_0 = %.4f (%.1f%% difference)', ...
        measuredGainAtF0, gainErrorAtF0)
    sprintf('V_2/V_1 at f_0 = %.4f (%.1f%% difference)', ...
        measuredInverseGainAtF0, inverseGainErrorAtF0)
    sprintf('Fit in dB: R^2 = %.3f, NRMSE = %.1f%%', gainR2, gainNrmse)
    }, 'Units', 'normalized', 'VerticalAlignment', 'bottom', ...
    'BackgroundColor', 'w', 'EdgeColor', [0.7 0.7 0.7], ...
    'Margin', 6, 'FontSize', 10);
exportgraphics(gcf, fullfile(plotFolder, outputName), ...
    'ContentType', 'vector');
fprintf('%s: R = %g Ohm, f0 = %.2f Hz, |H_C(f0)| = %.5f V/V\n', ...
    outputName, resistance, naturalFrequency, theoreticalGainAtF0);

if plotPhase
    theoreticalPhase = (-pi/2 - atan2(reactance, resistance))*180/pi;
    theoreticalPhase = -theoreticalPhase;
    [phaseR2, phaseNrmse] = fitStatistics(theoreticalPhase, phaseMeasured);
    figure('Color', 'w', 'Position', [100 100 1000 650]);
    semilogx(frequency, phaseMeasured, 'b-', 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Measured phase (R^2 = %.3f, NRMSE = %.1f%%)', ...
        phaseR2, phaseNrmse));
    hold on;
    semilogx(frequency, theoreticalPhase, '--', ...
        'Color', [0.8 0.1 0.65], 'LineWidth', 2.2, ...
        'DisplayName', 'RLC theory (analyzer sign convention)');
    xline(naturalFrequency, 'k:', ...
        sprintf('f_0 = %.1f Hz', naturalFrequency), ...
        'LabelVerticalAlignment', 'middle');
    grid on;
    xlabel('Frequency [Hz]');
    ylabel('Phase [deg]');
    title('Forced-response phase: R = 10 Ohm, L = 4.7 mH, C = 1 uF');
    legend('Location', 'best');
    exportgraphics(gcf, fullfile(plotFolder, ...
        '11_phase_response_R10_with_theory.pdf'), 'ContentType', 'vector');
    fprintf('11_phase_response_R10_with_theory.pdf: R^2 = %.4f, NRMSE = %.2f%%\n', ...
        phaseR2, phaseNrmse);
end
end

function [rSquared, normalizedRmse] = fitStatistics(theoretical, measured)
validRows = isfinite(theoretical) & isfinite(measured);
theoretical = theoretical(validRows);
measured = measured(validRows);
residuals = measured - theoretical;
totalSumSquares = sum((measured - mean(measured)).^2);
if totalSumSquares == 0
    rSquared = NaN;
else
    rSquared = 1 - sum(residuals.^2)/totalSumSquares;
end
measuredRange = max(measured) - min(measured);
if measuredRange == 0
    normalizedRmse = NaN;
else
    normalizedRmse = 100*sqrt(mean(residuals.^2))/measuredRange;
end
end
```

```matlab
% Compare the measured forced response with the RLC model for R = 10 and 1000 Ohm.
% The 10 Ohm data also includes the measured phase response.

scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
dataFolder = fullfile(projectFolder, 'data');
plotFolder = fullfile(projectFolder, 'plots');

set(groot, 'defaultFigureColor', 'w', ...
    'defaultAxesColor', 'w', 'defaultAxesXColor', 'k', ...
    'defaultAxesYColor', 'k', 'defaultAxesGridColor', [0.5 0.5 0.5], ...
    'defaultLegendColor', 'w', 'defaultLegendTextColor', 'k', ...
    'defaultLegendEdgeColor', 'k', 'defaultTextColor', 'k');

plotForcedResponse(dataFolder, plotFolder, ...
    '1muF4,7mH10Ohmmåling Måling af frekvens.csv', ...
    10, true, '10_bode_magnitude_R10_channel_comparison.pdf');
plotForcedResponse(dataFolder, plotFolder, ...
    ['1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge  ' ...
    'network med phase og vinkelfrekvens channel 2.csv'], ...
    1000, false, '15_bode_magnitude_R1000_channel_comparison.pdf');

function plotForcedResponse(dataFolder, plotFolder, csvName, resistance, ...
    plotPhase, outputName)
csvPath = fullfile(dataFolder, csvName);
if ~isfile(csvPath)
    error('ForcedResponse:MissingCsv', ...
        'Could not find network-analyzer data: %s', csvPath);
end

data = readtable(csvPath, 'FileType', 'text', ...
    'VariableNamingRule', 'preserve');
frequencyColumn = findColumn(data, 'Frequency');
channel1Column = findColumn(data, 'Channel 1 Magnitude');
channel2Column = findColumn(data, 'Channel 2 Magnitude');
phaseColumn = findColumn(data, 'Phase');

frequency = data{:, frequencyColumn};
channel1Magnitude = data{:, channel1Column};
channel2Magnitude = data{:, channel2Column};
if plotPhase && isempty(phaseColumn)
    error('ForcedResponse:MissingPhase', ...
        'No phase column was found in "%s".', csvPath);
end

if plotPhase
    phaseMeasured = data{:, phaseColumn};
    validRows = isfinite(frequency) & frequency > 0 & ...
        isfinite(channel1Magnitude) & channel1Magnitude > 0 & ...
        isfinite(channel2Magnitude) & channel2Magnitude > 0 & ...
        isfinite(phaseMeasured);
    phaseMeasured = phaseMeasured(validRows);
else
    validRows = isfinite(frequency) & frequency > 0 & ...
        isfinite(channel1Magnitude) & channel1Magnitude > 0 & ...
        isfinite(channel2Magnitude) & channel2Magnitude > 0;
end

frequency = frequency(validRows);
channel1Magnitude = channel1Magnitude(validRows);
channel2Magnitude = channel2Magnitude(validRows);
if isempty(frequency)
    error('ForcedResponse:NoValidData', ...
        'No valid measurements were found in "%s".', csvPath);
end

[frequency, sortOrder] = sort(frequency);
channel1Magnitude = channel1Magnitude(sortOrder);
channel2Magnitude = channel2Magnitude(sortOrder);
if plotPhase
    phaseMeasured = phaseMeasured(sortOrder);
end

inductance = 4.7e-3;
capacitance = 1e-6;
omega = 2*pi*frequency;
omega0 = 1/sqrt(inductance*capacitance);
naturalFrequency = omega0/(2*pi);
dampingRatio = resistance/(2*inductance*omega0);
reactance = omega*inductance - 1./(omega*capacitance);
impedanceMagnitude = sqrt(resistance^2 + reactance.^2);
theoreticalGain = 1./(omega*capacitance.*impedanceMagnitude);
theoreticalGainDb = 20*log10(theoreticalGain);
measuredGain = channel1Magnitude./channel2Magnitude;
measuredInverseGain = channel2Magnitude./channel1Magnitude;
measuredGainDb = 20*log10(measuredGain);
measuredInverseGainDb = 20*log10(measuredInverseGain);
[gainR2, gainNrmse] = fitStatistics(theoreticalGainDb, measuredGainDb);
[inverseR2, inverseNrmse] = ...
    fitStatistics(theoreticalGainDb, measuredInverseGainDb);

if naturalFrequency < frequency(1) || naturalFrequency > frequency(end)
    error('ForcedResponse:FrequencyOutsideData', ...
        'The measured frequency range in "%s" does not include f0.', csvPath);
end

theoreticalGainAtF0 = 1/(omega0*capacitance*resistance);
theoreticalGainAtF0Db = 20*log10(theoreticalGainAtF0);
measuredGainAtF0 = interp1(frequency, measuredGain, naturalFrequency, 'linear');
measuredInverseGainAtF0 = interp1( ...
    frequency, measuredInverseGain, naturalFrequency, 'linear');
gainErrorAtF0 = 100*abs(measuredGainAtF0 - theoreticalGainAtF0) / ...
    theoreticalGainAtF0;
inverseGainErrorAtF0 = 100*abs(measuredInverseGainAtF0 - theoreticalGainAtF0) / ...
    theoreticalGainAtF0;

figure('Color', 'w', 'Position', [100 100 1000 650]);
semilogx(frequency, measuredGainDb, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Measured |V_1/V_2| (R^2 = %.3f, NRMSE = %.1f%%)', ...
        gainR2, gainNrmse));
hold on;
semilogx(frequency, measuredInverseGainDb, ...
    'Color', [0.85 0.4 0.05], 'LineStyle', ':', 'LineWidth', 1.6, ...
    'DisplayName', sprintf('Measured |V_2/V_1| (R^2 = %.3f, NRMSE = %.1f%%)', ...
        inverseR2, inverseNrmse));

semilogx(frequency, theoreticalGainDb, '--', ...
    'Color', [0.8 0.1 0.65], 'LineWidth', 2.2, ...
    'DisplayName', sprintf('RLC theory (R = %g Ohm)', resistance));
xline(naturalFrequency, 'k:', ...
    sprintf('f_0 = %.1f Hz', naturalFrequency), ...
    'LabelVerticalAlignment', 'middle');
grid on;
xlabel('Frequency [Hz]');
ylabel('Magnitude [dB]');
title(sprintf('Forced response: R = %g Ohm, L = 4.7 mH, C = 1 uF', ...
    resistance));
legend('Location', 'best');
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k');
text(0.02, 0.03, {
    sprintf('zeta = %.3f', dampingRatio)
    sprintf('|H_C(f_0)| = %.4f V/V (%+.2f dB)', ...
        theoreticalGainAtF0, theoreticalGainAtF0Db)
    sprintf('V_1/V_2 at f_0 = %.4f (%.1f%% difference)', ...
        measuredGainAtF0, gainErrorAtF0)
    sprintf('V_2/V_1 at f_0 = %.4f (%.1f%% difference)', ...
        measuredInverseGainAtF0, inverseGainErrorAtF0)
    sprintf('Fit in dB: R^2 = %.3f, NRMSE = %.1f%%', gainR2, gainNrmse)
    }, 'Units', 'normalized', 'VerticalAlignment', 'bottom', ...
    'BackgroundColor', 'w', 'EdgeColor', [0.7 0.7 0.7], ...
    'Margin', 6, 'FontSize', 10);
exportgraphics(gcf, fullfile(plotFolder, outputName), ...
    'ContentType', 'vector');

fprintf(['R = %g Ohm: f0 = %.2f Hz, |H_C(f0)| = %.5f V/V, ' ...
    'V1/V2 R^2 = %.4f, NRMSE = %.2f%%, difference at f0 = %.2f%%; ' ...
    'V2/V1 R^2 = %.4f, NRMSE = %.2f%%, difference at f0 = %.2f%%\n'], ...
    resistance, naturalFrequency, theoreticalGainAtF0, ...
    gainR2, gainNrmse, gainErrorAtF0, ...
    inverseR2, inverseNrmse, inverseGainErrorAtF0);

if plotPhase
    theoreticalPhase = (-pi/2 - atan2(reactance, resistance))*180/pi;
    % The analyzer uses the opposite sign convention for this measurement.
    theoreticalPhase = -theoreticalPhase;
    [phaseR2, phaseNrmse] = fitStatistics(theoreticalPhase, phaseMeasured);

    figure('Color', 'w', 'Position', [100 100 1000 650]);
    semilogx(frequency, phaseMeasured, 'b-', 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Measured phase (R^2 = %.3f, NRMSE = %.1f%%)', ...
            phaseR2, phaseNrmse));
    hold on;
    semilogx(frequency, theoreticalPhase, '--', ...
        'Color', [0.8 0.1 0.65], 'LineWidth', 2.2, ...
        'DisplayName', 'RLC theory (analyzer sign convention)');
    xline(naturalFrequency, 'k:', ...
        sprintf('f_0 = %.1f Hz', naturalFrequency), ...
        'LabelVerticalAlignment', 'middle');
    grid on;
    xlabel('Frequency [Hz]');
    ylabel('Phase [deg]');
    title('Forced-response phase: R = 10 Ohm, L = 4.7 mH, C = 1 uF');
    legend('Location', 'best');
    set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k');
    exportgraphics(gcf, fullfile(plotFolder, ...
        '11_phase_response_R10_with_theory.pdf'), 'ContentType', 'vector');
    fprintf('R = 10 Ohm phase fit: R^2 = %.4f, NRMSE = %.2f%%\n', ...
        phaseR2, phaseNrmse);
end
end

function column = findColumn(data, columnText)
column = find(contains(data.Properties.VariableNames, columnText, ...
    'IgnoreCase', true), 1);
if isempty(column) && ~strcmpi(columnText, 'Phase')
    error('ForcedResponse:MissingColumn', ...
        'Could not find "%s" in the measurement data.', columnText);
end
end

function [rSquared, normalizedRmse] = fitStatistics(theoretical, measured)
residuals = measured - theoretical;
totalSumSquares = sum((measured - mean(measured)).^2);
if totalSumSquares == 0
    rSquared = NaN;
else
    rSquared = 1 - sum(residuals.^2)/totalSumSquares;
end

measuredRange = max(measured) - min(measured);
if measuredRange == 0
    normalizedRmse = NaN;
else
    normalizedRmse = 100*sqrt(mean(residuals.^2))/measuredRange;
end
end
```

```matlab
% Plot the R = 10 Ohm channel response and the R = 0 Ohm comparison.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
dataFolder = fullfile(projectFolder, 'data');
plotFolder = fullfile(projectFolder, 'plots');
plotR10ChannelMagnitude(dataFolder, plotFolder);
plotNetworkResponse(dataFolder, plotFolder, ...
    '1muF4,7mH1ingenOhmmåling Måling af frekvens.csv', ...
    0, 'R = 0 Ohm');

function plotR10ChannelMagnitude(dataFolder, plotFolder)
data = readNetworkAnalyzerCsv(fullfile(dataFolder, ...
    '1muF4,7mH10Ohmmåling Måling af frekvens.csv'));
[frequency, channel1, channel2] = extractColumns(data);
validRows = isfinite(frequency) & frequency > 0 & ...
    isfinite(channel1) & channel1 > 0 & isfinite(channel2) & channel2 > 0;
frequency = frequency(validRows);
channel1 = channel1(validRows);
channel2 = channel2(validRows);
[~, ~, outputTheory] = rclTheory(frequency, channel2, 10);
[rSquared, normalizedRmse] = fitStatistics(outputTheory, channel1);

figure('Color', 'w');
semilogx(frequency, channel1, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', 'Channel 1 measured (response)');
hold on;
semilogx(frequency, outputTheory, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('RLC theory (R^2 = %.3f, NRMSE = %.1f%%)', ...
        rSquared, normalizedRmse));
grid on;
xlabel('Frequency [Hz]');
ylabel('Channel 1 magnitude [V]');
title('Network analyser response: R = 10 Ohm, L = 4.7 mH, C = 1 uF');
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '06_network_analyzer_channel1_vs_theory_R10.pdf'), 'ContentType', 'vector');
fprintf('06_network_analyzer_channel1_vs_theory_R10.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    rSquared, normalizedRmse);
end

function plotNetworkResponse(dataFolder, plotFolder, csvName, resistance, ...
    resistanceLabel)
data = readNetworkAnalyzerCsv(fullfile(dataFolder, csvName));
[frequency, channel1, channel2, phaseMeasured] = extractColumns(data);
validRows = isfinite(frequency) & frequency > 0 & ...
    isfinite(channel1) & channel1 > 0 & isfinite(channel2) & channel2 > 0 & ...
    isfinite(phaseMeasured);
frequency = frequency(validRows);
channel1 = channel1(validRows);
channel2 = channel2(validRows);
phaseMeasured = phaseMeasured(validRows);
[gain, phaseTheory, outputTheory] = ...
    rclTheory(frequency, channel2, resistance);
measuredGain = channel1 ./ channel2;
[gainR2, gainNrmse] = fitStatistics(gain, measuredGain);
[phaseR2, phaseNrmse] = fitStatistics(phaseTheory, phaseMeasured);

figure('Color', 'w');
semilogx(frequency, measuredGain, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Measured |V_1/V_2| (R^2 = %.3f, NRMSE = %.1f%%)', ...
        gainR2, gainNrmse));
hold on;
semilogx(frequency, gain, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', 'Theory |H_C|');
grid on;
xlabel('Frequency [Hz]');
ylabel('|V_1/V_2| [V/V]');
title(sprintf('Capacitor voltage ratio: %s, L = 4.7 mH, C = 1 uF', ...
    resistanceLabel));
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '12_capacitor_voltage_ratio_R0.pdf'), 'ContentType', 'vector');
fprintf('12_capacitor_voltage_ratio_R0.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    gainR2, gainNrmse);

[voltageR2, voltageNrmse] = fitStatistics(outputTheory, channel1);
figure('Color', 'w');
semilogx(frequency, channel1, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', 'Channel 1 measured (response)');
hold on;
semilogx(frequency, outputTheory, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Channel 2 x |H_C| (R^2 = %.3f, NRMSE = %.1f%%)', ...
        voltageR2, voltageNrmse));
grid on;
xlabel('Frequency [Hz]');
ylabel('Voltage [V]');
title(sprintf('Capacitor voltage: %s, L = 4.7 mH, C = 1 uF', ...
    resistanceLabel));
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '13_capacitor_voltage_R0.pdf'), 'ContentType', 'vector');
fprintf('13_capacitor_voltage_R0.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    voltageR2, voltageNrmse);

figure('Color', 'w');
semilogx(frequency, phaseMeasured, 'b-', 'LineWidth', 1.8, ...
    'DisplayName', sprintf('Measured phase (R^2 = %.3f, NRMSE = %.1f%%)', ...
        phaseR2, phaseNrmse));
hold on;
semilogx(frequency, phaseTheory, 'k--', 'LineWidth', 1.8, ...
    'DisplayName', 'Theory (analyser sign convention)');
grid on;
xlabel('Frequency [Hz]');
ylabel('Phase [deg]');
title(sprintf('Phase response: %s, L = 4.7 mH, C = 1 uF', resistanceLabel));
legend('Location', 'best');
exportgraphics(gcf, fullfile(plotFolder, ...
    '14_phase_response_R0.pdf'), 'ContentType', 'vector');
fprintf('14_phase_response_R0.pdf: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    phaseR2, phaseNrmse);
end

function data = readNetworkAnalyzerCsv(csvPath)
if ~isfile(csvPath)
    error('NetworkAnalyzerTheory:MissingCsv', ...
        'Could not find network-analyser data: %s', csvPath);
end
data = readtable(csvPath, 'FileType', 'text', ...
    'VariableNamingRule', 'preserve');
if width(data) < 4
    error('NetworkAnalyzerTheory:InvalidCsv', ...
        'Expected frequency, two magnitude columns, and phase in "%s".', csvPath);
end
end

function [frequency, channel1, channel2, phase] = extractColumns(data)
names = data.Properties.VariableNames;
frequencyColumn = find(contains(names, 'Frequency', 'IgnoreCase', true), 1);
channel1Column = find(contains(names, 'Channel 1 Magnitude', ...
    'IgnoreCase', true), 1);
channel2Column = find(contains(names, 'Channel 2 Magnitude', ...
    'IgnoreCase', true), 1);
phaseColumn = find(contains(data.Properties.VariableNames, ...
    'Phase', 'IgnoreCase', true), 1);
if isempty(frequencyColumn) || isempty(channel1Column) || ...
        isempty(channel2Column) || isempty(phaseColumn)
    error('NetworkAnalyzerTheory:MissingColumns', ...
        'Expected frequency, both channel magnitudes, and a phase column.');
end
frequency = data{:, frequencyColumn};
channel1 = data{:, channel1Column};
channel2 = data{:, channel2Column};
phase = data{:, phaseColumn};
end

function [gain, phase, outputTheory] = rclTheory(frequency, ...
    inputMagnitude, resistance)
L = 4.7e-3;
C = 1e-6;
omega = 2*pi*frequency;
reactance = omega*L - 1./(omega*C);
impedanceMagnitude = sqrt(resistance.^2 + reactance.^2);
gain = 1./(omega*C.*impedanceMagnitude);
phaseTheory = -pi/2 - atan2(reactance, resistance);
phase = -phaseTheory*180/pi;
outputTheory = inputMagnitude.*gain;
end

function [rSquared, normalizedRmse] = fitStatistics(theoretical, measured)
validRows = isfinite(theoretical) & isfinite(measured);
theoretical = theoretical(validRows);
measured = measured(validRows);
residuals = measured - theoretical;
totalSumSquares = sum((measured - mean(measured)).^2);
if totalSumSquares == 0
    rSquared = NaN;
else
    rSquared = 1 - sum(residuals.^2)/totalSumSquares;
end
measuredRange = max(measured) - min(measured);
if measuredRange == 0
    normalizedRmse = NaN;
else
    normalizedRmse = 100*sqrt(mean(residuals.^2))/measuredRange;
end
end
```

```matlab
% Fit theoretical RLC models to the measured free-transient responses.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
dataFolder = fullfile(projectFolder, 'data');
if ~isfolder(dataFolder)
    oneDriveFolder = getenv('OneDrive');
    if isempty(oneDriveFolder)
        error('TransientTheory:MissingDataFolder', ...
            'The local data folder is missing and OneDrive is not configured.');
    end
    dataFolder = fullfile(oneDriveFolder, ...
        'Målinger til svingningsprojektet', 'RCL kredsløbet');
end
plotFolder = fullfile(projectFolder, 'plots');
plotTransient(plotFolder, dataFolder, ...
    '1muF4,7mH1000Ohmmåling nu med RCL i rækkefølge .csv', ...
    2600, 'overdamped', [-975.21, -218173.72], ...
    '17_transient_response_R1000.pdf', ...
    'Transient response: nominal R = 1000 Ohm, model R = 1030 Ohm');
plotTransient(plotFolder, dataFolder, ...
    '1muF4,7mH150Ohmmåling nu med RCL i rækkefølge .csv', ...
    3000, 'overdamped', [-6366.24, -33421.00], ...
    '18_transient_response_R150.pdf', ...
    'Transient response: nominal R = 150 Ohm, model R = 187 Ohm');
plotTransient(plotFolder, dataFolder, ...
    '1muF4,7mH200Ohmmåling nu med RCL i rækkefølge .csv', ...
    1078, 'overdamped', [-6742.66, -31555.22], ...
    '19_transient_response_R200.pdf', ...
    'Transient response: nominal R = 200 Ohm, model R = 180 Ohm');
plotTransient(plotFolder, dataFolder, ...
    '1muF4,7mH100Ohmmåling nu med RCL i rækkefølge .csv', ...
    800, 'underdamped', [10638.30, 9979.61], ...
    '20_transient_response_R100.pdf', ...
    'Transient response: nominal R = 100 Ohm, model R = 100 Ohm');
plotTransient(plotFolder, dataFolder, ...
    '1muF4,7mH130Ohmmåling nu med RCL i rækkefølge .csv', ...
    2390, 'underdamped', [13829.79, 4637.13], ...
    '21_transient_response_R130.pdf', ...
    'Transient response: nominal R = 130 Ohm, model R = 130 Ohm');
plotTransient(plotFolder, dataFolder, ...
    '1muF4,7mH10Ohmmåling nu med RCL i rækkefølge igen.csv', ...
    3300, 'underdamped', [1063.83, 14547.65], ...
    '22_transient_response_R10.pdf', ...
    'Transient response: measured and model R = 10 Ohm');

criticalCsv = '1muF4,7mH136,8Ohmmåling nu med RCL i rækkefølge .csv';
criticalDataFolder = dataFolder;
if ~isfile(fullfile(criticalDataFolder, criticalCsv))
    oneDriveFolder = getenv('OneDrive');
    if isempty(oneDriveFolder)
        error('TransientTheory:MissingCriticalData', ...
            'The R = 136.8 Ohm CSV is missing locally and OneDrive is not set.');
    end
    criticalDataFolder = fullfile(oneDriveFolder, ...
        'Målinger til svingningsprojektet', 'RCL kredsløbet');
end
plotTransient(plotFolder, criticalDataFolder, ...
    criticalCsv, 1, 'underdamped', [14553.19, 985.18], ...
    '23_transient_response_R136_8.pdf', ...
    'Near-critical response: measured R = 136.8 Ohm, model R = 136.8 Ohm');

function plotTransient(outputFolder, dataFolder, csvName, startRow, ...
    modelType, modelParameters, outputName, plotTitle)
csvPath = fullfile(dataFolder, csvName);
if ~isfile(csvPath)
    error('TransientTheory:MissingCsv', ...
        'Could not find measurement data: %s', csvPath);
end

data = readtable(csvPath, 'VariableNamingRule', 'preserve');
if width(data) < 3 || height(data) < startRow + 1
    error('TransientTheory:InvalidCsv', ...
        'Expected time and two voltage channels from row %d in "%s".', ...
        startRow, csvPath);
end
data = data(startRow:end, :);
time = data{:, 1};
driveVoltage = data{:, 3};
measuredVoltage = data{:, 2};
validRows = isfinite(time) & isfinite(driveVoltage) & ...
    isfinite(measuredVoltage);
time = time(validRows);
driveVoltage = driveVoltage(validRows);
measuredVoltage = measuredVoltage(validRows);

if numel(time) < 2 || any(diff(time) <= 0)
    error('TransientTheory:InvalidTime', ...
        'Time values in "%s" must be finite and strictly increasing.', csvPath);
end

[largestDriveChange, driveStepIndex] = max(abs(diff(driveVoltage)));
if largestDriveChange > 0.1
    firstModelSample = driveStepIndex + 1;
    time = time(firstModelSample:end);
    driveVoltage = driveVoltage(firstModelSample:end);
    measuredVoltage = measuredVoltage(firstModelSample:end);
end
modelTime = time - time(1);
[theoreticalVoltage, modelCoefficients] = simulateTransientResponse( ...
    modelTime, measuredVoltage, modelType, modelParameters);
residuals = measuredVoltage - theoreticalVoltage;
totalSumSquares = sum((measuredVoltage - mean(measuredVoltage)).^2);
if totalSumSquares == 0
    rSquared = NaN;
else
    rSquared = 1 - sum(residuals.^2)/totalSumSquares;
end
measuredRange = max(measuredVoltage) - min(measuredVoltage);
if measuredRange == 0
    normalizedRmse = NaN;
else
    normalizedRmse = 100*sqrt(mean(residuals.^2))/measuredRange;
end

figure('Color', 'w', 'Units', 'pixels', 'Position', [100 100 1000 760]);
layout = tiledlayout(5, 1, 'TileSpacing', 'compact', 'Padding', 'compact');

responseAxes = nexttile(layout, 1, [4 1]);
plot(responseAxes, modelTime, driveVoltage, '-', ...
    'Color', [0.50 0.53 0.57], 'LineWidth', 0.9, ...
    'DisplayName', 'Measured input (Channel 2)');
hold(responseAxes, 'on');
plot(responseAxes, modelTime, measuredVoltage, '-', ...
    'Color', [0.12 0.36 0.62], 'LineWidth', 1.8, ...
    'DisplayName', 'Measured capacitor voltage');
plot(responseAxes, modelTime, theoreticalVoltage, '--', ...
    'Color', [0.85 0.35 0.16], 'LineWidth', 1.8, ...
    'DisplayName', 'Theoretical model');
grid(responseAxes, 'on');
set(responseAxes, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');
ylabel(responseAxes, 'Voltage (V)');
xlabel(responseAxes, 'Time relative to selected data start (s)');
xtickformat(responseAxes, '%.4f');
responseAxes.XAxis.Exponent = 0;
title(responseAxes, plotTitle, 'Interpreter', 'none', ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(responseAxes, 'Orientation', 'horizontal', ...
    'Location', 'northoutside', ...
    'Color', 'w', 'TextColor', [0.2 0.2 0.2], 'Box', 'off');

detailsAxes = nexttile(layout);
axis(detailsAxes, 'off');
text(detailsAxes, 0.01, 0.95, makeModelAnnotation(modelType, ...
    modelParameters, rSquared, normalizedRmse, modelCoefficients), ...
    'Units', 'normalized', 'VerticalAlignment', 'top', ...
    'Interpreter', 'latex', 'FontSize', 12, 'Color', [0.2 0.2 0.2]);
exportgraphics(gcf, fullfile(outputFolder, outputName), 'ContentType', 'vector');
fprintf('%s: R^2 = %.5f, NRMSE = %.2f%%\n', ...
    outputName, rSquared, normalizedRmse);
end

function [theoreticalVoltage, modelCoefficients] = simulateTransientResponse( ...
    time, measuredVoltage, modelType, modelParameters)
switch modelType
    case 'underdamped'
        alpha = modelParameters(1);
        omegaD = modelParameters(2);
        basis = [exp(-alpha*time).*cos(omegaD*time), ...
            exp(-alpha*time).*sin(omegaD*time)];
    case 'overdamped'
        basis = [exp(modelParameters(1)*time), ...
            exp(modelParameters(2)*time)];
    otherwise
        error('TransientTheory:InvalidModelType', ...
            'Unsupported transient model type: %s', modelType);
end

basisNorms = vecnorm(basis, 2, 1);
scaledCoefficients = (basis./basisNorms) \ measuredVoltage;
modelCoefficients = scaledCoefficients./basisNorms(:);
theoreticalVoltage = basis*modelCoefficients;
end

function annotation = makeModelAnnotation( ...
    modelType, modelParameters, rSquared, normalizedRmse, coefficients)
if strcmp(modelType, 'underdamped')
    alpha = modelParameters(1);
    omegaD = modelParameters(2);
    equation = sprintf(['$V_C(t) = e^{-%.8g t}(' ...
        '%.8g\\cos(%.8g t) %+.8g\\sin(%.8g t))\\,\\mathrm{V}$'], ...
        alpha, coefficients(1), omegaD, coefficients(2), omegaD);
    parameters = sprintf(['$A = %.8g\\,\\mathrm{V},\\quad ' ...
        'B = %.8g\\,\\mathrm{V},\\quad ' ...
        '\\omega_d = %.8g\\,\\mathrm{rad/s},\\quad ' ...
        '\\tau_d = %.8g\\,\\mathrm{s}$'], ...
        coefficients(1), coefficients(2), omegaD, 1/alpha);
elseif strcmp(modelType, 'overdamped')
    characteristicRoots = modelParameters;
    equation = sprintf(['$V_C(t) = %.8g e^{%.8g t} ' ...
        '%+.8g e^{%.8g t}\\,\\mathrm{V}$'], ...
        coefficients(1), characteristicRoots(1), ...
        coefficients(2), characteristicRoots(2));
    parameters = sprintf(['$A = %.8g\\,\\mathrm{V},\\quad ' ...
        'B = %.8g\\,\\mathrm{V},\\quad s_1 = %.8g,\\quad s_2 = %.8g' ...
        '\\,\\mathrm{s^{-1}}$'], coefficients(1), coefficients(2), ...
        characteristicRoots(1), characteristicRoots(2));
else
    error('TransientTheory:InvalidModelType', ...
        'Unsupported transient model type: %s', modelType);
end

annotation = {equation, parameters, ...
    sprintf('$R^2 = %.3f,\\quad \\mathrm{NRMSE} = %.1f\\%%$', ...
        rSquared, normalizedRmse)};
end
```

```matlab
% Plot a selected subset of CSV measurements without theoretical curves.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
set(groot, 'defaultFigureColor', 'w', ...
    'defaultAxesColor', 'w', 'defaultAxesXColor', 'k', ...
    'defaultAxesYColor', 'k', 'defaultAxesGridColor', [0.5 0.5 0.5], ...
    'defaultLegendColor', 'w', 'defaultLegendTextColor', 'k', ...
    'defaultLegendEdgeColor', 'k', 'defaultTextColor', 'k');
dataFolder = fullfile(projectFolder, 'data');
plotFolder = fullfile(projectFolder, 'plots');
csvFiles = dir(fullfile(dataFolder, '*.csv'));

if isempty(csvFiles)
    error('No CSV files found in "%s".', dataFolder);
end

[~, sortOrder] = sort({csvFiles.name});
csvFiles = csvFiles(sortOrder);
selectedFileIndices = [1, 2, 3, 8, 10, 11, 14];
if numel(csvFiles) < max(selectedFileIndices)
    error('Expected at least %d CSV files in "%s", but found %d.', ...
        max(selectedFileIndices), dataFolder, numel(csvFiles));
end

for fileIndex = selectedFileIndices
    filePath = fullfile(csvFiles(fileIndex).folder, csvFiles(fileIndex).name);
    [~, fileName] = fileparts(csvFiles(fileIndex).name);

    fileId = fopen(filePath, 'r');
    if fileId == -1
        error('Could not open CSV file "%s".', filePath);
    end

    headerLineNumber = 0;
    headerLine = '';
    while ischar(headerLine)
        headerLine = fgetl(fileId);
        if ~ischar(headerLine)
            break
        end
        headerLineNumber = headerLineNumber + 1;
        headerLine = strtrim(headerLine);
        if ~isempty(headerLine) && ~startsWith(headerLine, '#')
            break
        end
    end
    fclose(fileId);

    if isempty(headerLine) || ~ischar(headerLine)
        error('No column header found in CSV file "%s".', filePath);
    end

    columnNames = strtrim(strsplit(headerLine, ','));
    values = readmatrix(filePath, 'NumHeaderLines', headerLineNumber);
    if isempty(values) || size(values, 2) ~= numel(columnNames)
        error('Unexpected data columns in CSV file "%s".', filePath);
    end

    x = values(:, 1);
    yColumns = 2:size(values, 2);
    phaseColumns = yColumns(contains(columnNames(yColumns), ...
        'phase', 'IgnoreCase', true));
    magnitudeColumns = setdiff(yColumns, phaseColumns, 'stable');

    figure('Name', fileName, 'NumberTitle', 'off', 'Color', 'w');
    plotTitle = makeRclTitle(fileName);

    if ~isempty(phaseColumns)
        layout = tiledlayout(2, 1);

        magnitudeAxes = nexttile(layout);
        plotSeries(magnitudeAxes, x, values, magnitudeColumns, columnNames);
        grid(magnitudeAxes, 'on');
        xlabel(magnitudeAxes, columnNames{1}, 'Interpreter', 'none');
        ylabel(magnitudeAxes, 'Magnitude (V)');
        title(magnitudeAxes, 'Magnitude');

        phaseAxes = nexttile(layout);
        plotSeries(phaseAxes, x, values, phaseColumns, columnNames);
        if contains(fileName, '1000Ohm', 'IgnoreCase', true)
            R = 1000;
            L = 4.7e-3;
            C = 1e-6;
            omega0 = 1/sqrt(L*C);
            zeta = R/2*sqrt(C/L);
            omega = 2*pi*x;
            theoreticalPhase = atan2d( ...
                2*zeta*omega0.*omega, omega0^2 - omega.^2);
            validRows = isfinite(omega) & isfinite(theoreticalPhase);
            hold(phaseAxes, 'on');
            plot(phaseAxes, x(validRows), theoreticalPhase(validRows), ...
                '--', 'Color', [0.8 0.1 0.65], 'LineWidth', 2.2, ...
                'DisplayName', 'Theory (R = 1000 Ohm)');
            hold(phaseAxes, 'off');
            legend(phaseAxes, 'show', 'Interpreter', 'none', ...
                'Location', 'best');
        end
        grid(phaseAxes, 'on');
        xlabel(phaseAxes, columnNames{1}, 'Interpreter', 'none');
        ylabel(phaseAxes, 'Phase (deg)');
        title(phaseAxes, 'Phase');

        styleAxes(magnitudeAxes);
        styleAxes(phaseAxes);
        layoutTitle = title(layout, plotTitle, 'Interpreter', 'none');
        set(layoutTitle, 'Color', 'k');
    else
        axesHandle = axes;
        plotSeries(axesHandle, x, values, yColumns, columnNames);
        grid(axesHandle, 'on');
        xlabel(axesHandle, columnNames{1}, 'Interpreter', 'none');
        ylabel(axesHandle, 'Voltage (V)');
        title(axesHandle, plotTitle, 'Interpreter', 'none');
        styleAxes(axesHandle);
    end

    pdfPath = fullfile(plotFolder, [fileName '_without_theory.pdf']);
    exportgraphics(gcf, pdfPath, 'ContentType', 'vector');
    fprintf('Plotted measurement %d: %s\n', ...
        fileIndex, csvFiles(fileIndex).name);
end

function styleAxes(axesHandle)
set(axesHandle, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', ...
    'GridColor', [0.5 0.5 0.5]);
set([axesHandle.XLabel, axesHandle.YLabel, axesHandle.Title], ...
    'Color', 'k');

legendHandles = findobj(ancestor(axesHandle, 'figure'), 'Type', 'legend');
set(legendHandles, 'Color', 'w', 'TextColor', 'k', 'EdgeColor', 'k');
end

function plotSeries(axesHandle, x, values, columns, columnNames)
hold(axesHandle, 'on');
for column = columns
    validRows = isfinite(x) & isfinite(values(:, column));
    plot(axesHandle, x(validRows), values(validRows, column), ...
        '-.', 'Marker', '.', 'MarkerSize', 5, ...
        'DisplayName', columnNames{column});
end
hold(axesHandle, 'off');
legend(axesHandle, 'show', 'Interpreter', 'none', 'Location', 'best');
end

function plotTitle = makeRclTitle(fileName)
pattern = ['(?<c>[\d.,]+)\s*(?<cUnit>muF|uF|nF)' ...
    '(?<l>[\d.,]+)\s*mH(?<r>[\d]*ingen|[\d]+)\s*Ohm'];
match = regexp(fileName, pattern, 'names', 'ignorecase', 'once');

if isempty(match)
    plotTitle = fileName;
    return
end

capacitance = strrep(match.c, ',', '.');
inductance = strrep(match.l, ',', '.');
capacitanceUnit = regexprep(match.cUnit, '^muF$', 'uF', 'ignorecase');
if contains(match.r, 'ingen', 'IgnoreCase', true)
    plotTitle = 'R = 0 Ohm';
else
    plotTitle = sprintf('R = %s Ohm', match.r);
end
end
```

```matlab
% Plot every CSV measurement and overlay an RLC model when its values are known.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
set(groot, 'defaultFigureColor', 'w', ...
    'defaultAxesColor', 'w', 'defaultAxesXColor', 'k', ...
    'defaultAxesYColor', 'k', 'defaultAxesGridColor', [0.5 0.5 0.5], ...
    'defaultLegendColor', 'w', 'defaultLegendTextColor', 'k', ...
    'defaultLegendEdgeColor', 'k', 'defaultTextColor', 'k');
dataFolder = fullfile(projectFolder, 'data');
csvFiles = dir(fullfile(dataFolder, '*.csv'));

if isempty(csvFiles)
    error('No CSV files found in "%s".', dataFolder);
end

for fileIndex = 1:numel(csvFiles)
    filePath = fullfile(csvFiles(fileIndex).folder, csvFiles(fileIndex).name);
    [~, fileName] = fileparts(csvFiles(fileIndex).name);

    fileId = fopen(filePath, 'r');
    if fileId == -1
        error('Could not open CSV file "%s".', filePath);
    end

    headerLineNumber = 0;
    headerLine = '';
    while ischar(headerLine)
        headerLine = fgetl(fileId);
        if ~ischar(headerLine)
            break
        end
        headerLineNumber = headerLineNumber + 1;
        headerLine = strtrim(headerLine);
        if ~isempty(headerLine) && ~startsWith(headerLine, '#')
            break
        end
    end
    fclose(fileId);

    if isempty(headerLine) || ~ischar(headerLine)
        error('No column header found in CSV file "%s".', filePath);
    end

    columnNames = strtrim(strsplit(headerLine, ','));
    values = readmatrix(filePath, 'NumHeaderLines', headerLineNumber);
    if isempty(values) || size(values, 2) ~= numel(columnNames)
        error('Unexpected data columns in CSV file "%s".', filePath);
    end

    x = values(:, 1);
    yColumns = 2:size(values, 2);
    phaseColumns = yColumns(contains(columnNames(yColumns), ...
        'phase', 'IgnoreCase', true));
    magnitudeColumns = setdiff(yColumns, phaseColumns, 'stable');

    figure('Name', fileName, 'NumberTitle', 'off', 'Color', 'w');
    [rcl, plotTitle] = parseRclValues(fileName);
    if ~rcl.available
        warning('PlotAllRclCsv:MissingRclValues', ...
            'Skipping theoretical overlay for "%s": R, L, and C are not all clear in the filename.', ...
            fileName);
    end

    if ~isempty(phaseColumns)
        layout = tiledlayout(2, 1);

        magnitudeAxes = nexttile(layout);
        plotSeries(magnitudeAxes, x, values, magnitudeColumns, columnNames);
        if rcl.available
            inputColumn = find(contains(columnNames, ...
                'Channel 1 Magnitude', 'IgnoreCase', true), 1);
            outputColumn = find(contains(columnNames, ...
                'Channel 2 Magnitude', 'IgnoreCase', true), 1);
            if ~isempty(inputColumn) && ~isempty(outputColumn)
                frequency = x;
                omega = 2*pi*frequency;
                reactance = omega*rcl.L - 1./(omega*rcl.C);
                impedance = sqrt(rcl.R^2 + reactance.^2);
                theoreticalGain = 1./(omega*rcl.C.*impedance);
                theoreticalOutput = values(:, inputColumn).*theoreticalGain;
                validRows = isfinite(frequency) & frequency > 0 & ...
                    isfinite(theoreticalOutput);
                plot(magnitudeAxes, frequency(validRows), ...
                    theoreticalOutput(validRows), 'k--', 'LineWidth', 1.5, ...
                    'DisplayName', 'Channel 2 (theory)');
                legend(magnitudeAxes, 'show', 'Interpreter', 'none', ...
                    'Location', 'best');
            end
        end
        grid(magnitudeAxes, 'on');
        xlabel(magnitudeAxes, columnNames{1}, 'Interpreter', 'none');
        ylabel(magnitudeAxes, 'Magnitude (V)');
        title(magnitudeAxes, 'Magnitude');

        phaseAxes = nexttile(layout);
        plotSeries(phaseAxes, x, values, phaseColumns, columnNames);
        if rcl.available && any(contains(columnNames(phaseColumns), ...
                'Channel 2 Phase', 'IgnoreCase', true))
            omega = 2*pi*x;
            reactance = omega*rcl.L - 1./(omega*rcl.C);
            theoreticalPhase = rad2deg(atan2(rcl.R, reactance) - pi);
            validRows = isfinite(x) & x > 0 & isfinite(theoreticalPhase);
            plot(phaseAxes, x(validRows), theoreticalPhase(validRows), ...
                'k--', 'LineWidth', 1.5, 'DisplayName', 'Channel 2 (theory)');
            legend(phaseAxes, 'show', 'Interpreter', 'none', ...
                'Location', 'best');
        end
        grid(phaseAxes, 'on');
        xlabel(phaseAxes, columnNames{1}, 'Interpreter', 'none');
        ylabel(phaseAxes, 'Phase (deg)');
        title(phaseAxes, 'Phase');

        title(layout, plotTitle, 'Interpreter', 'none');
    else
        axesHandle = axes;
        plotSeries(axesHandle, x, values, yColumns, columnNames);
        if rcl.available && numel(yColumns) >= 2 && ...
                contains(columnNames{1}, 'time', 'IgnoreCase', true)
            modelTime = x;
            inputVoltage = values(:, yColumns(1));
            capacitorVoltage = values(:, yColumns(2));
            theoreticalVoltage = simulateRclResponse( ...
                modelTime, inputVoltage, capacitorVoltage, rcl, fileName);
            if ~isempty(theoreticalVoltage)
                plot(axesHandle, modelTime, theoreticalVoltage, ...
                    'k--', 'LineWidth', 1.5, ...
                    'DisplayName', 'Channel 2 (theory)');
                legend(axesHandle, 'show', 'Interpreter', 'none', ...
                    'Location', 'best');
            end
        end
        grid(axesHandle, 'on');
        xlabel(axesHandle, columnNames{1}, 'Interpreter', 'none');
        ylabel(axesHandle, 'Voltage (V)');
        title(axesHandle, plotTitle, 'Interpreter', 'none');
    end
end

function theoreticalVoltage = simulateRclResponse(time, inputVoltage, ...
    capacitorVoltage, rcl, fileName)
validRows = isfinite(time) & isfinite(inputVoltage) & ...
    isfinite(capacitorVoltage);
time = time(validRows);
inputVoltage = inputVoltage(validRows);
capacitorVoltage = capacitorVoltage(validRows);

if numel(time) < 2 || any(diff(time) <= 0)
    warning('PlotAllRclCsv:InvalidTimeData', ...
        'Skipping theoretical transient for "%s": time values must increase.', ...
        fileName);
    theoreticalVoltage = [];
    return
end

initialSlope = (capacitorVoltage(2) - capacitorVoltage(1)) / ...
    (time(2) - time(1));
state = [capacitorVoltage(1); initialSlope];
theoreticalVoltage = zeros(size(time));
theoreticalVoltage(1) = state(1);
eigenvalues = roots([1, rcl.R/rcl.L, 1/(rcl.L*rcl.C)]);
maxRate = max(abs(eigenvalues));
equation = @(currentState, source) [currentState(2); ...
    (source - rcl.R*rcl.C*currentState(2) - currentState(1)) / ...
    (rcl.L*rcl.C)];

for sample = 1:numel(time)-1
    interval = time(sample+1) - time(sample);
    substeps = max(1, ceil(interval*maxRate/0.25));
    stepSize = interval/substeps;
    sourceChange = inputVoltage(sample+1) - inputVoltage(sample);

    for step = 1:substeps
        fraction0 = (step-1)/substeps;
        fractionMid = (step-0.5)/substeps;
        fraction1 = step/substeps;
        source0 = inputVoltage(sample) + fraction0*sourceChange;
        sourceMid = inputVoltage(sample) + fractionMid*sourceChange;
        source1 = inputVoltage(sample) + fraction1*sourceChange;

        k1 = equation(state, source0);
        k2 = equation(state + stepSize*k1/2, sourceMid);
        k3 = equation(state + stepSize*k2/2, sourceMid);
        k4 = equation(state + stepSize*k3, source1);
        state = state + stepSize*(k1 + 2*k2 + 2*k3 + k4)/6;
    end
    theoreticalVoltage(sample+1) = state(1);
end
end

function plotSeries(axesHandle, x, values, columns, columnNames)
hold(axesHandle, 'on');
for column = columns
    validRows = isfinite(x) & isfinite(values(:, column));
    plot(axesHandle, x(validRows), values(validRows, column), ...
        '-.', 'Marker', '.', 'MarkerSize', 5, ...
        'DisplayName', columnNames{column});
end
hold(axesHandle, 'off');
legend(axesHandle, 'show', 'Interpreter', 'none', 'Location', 'best');
end

function [rcl, plotTitle] = parseRclValues(fileName)
rcl = struct('available', false, 'R', NaN, 'L', NaN, 'C', NaN);
pattern = ['(?<c>[\d.,]+)\s*(?<cUnit>muF|uF|nF)' ...
    '(?<l>[\d.,]+)\s*mH(?<r>[\d]*ingen|[\d]+)\s*Ohm'];
match = regexp(fileName, pattern, 'names', 'ignorecase', 'once');

if isempty(match)
    plotTitle = fileName;
    return
end

capacitance = strrep(match.c, ',', '.');
inductance = strrep(match.l, ',', '.');
capacitanceUnit = regexprep(match.cUnit, '^muF$', 'uF', 'ignorecase');
if contains(match.r, 'ingen', 'IgnoreCase', true)
    rcl.R = 0;
    plotTitle = 'R = 0 Ohm';
else
    rcl.R = str2double(match.r);
    plotTitle = sprintf('R = %s Ohm', match.r);
end
rcl.L = str2double(inductance)*1e-3;
rcl.C = str2double(capacitance);
if contains(match.cUnit, 'nF', 'IgnoreCase', true)
    rcl.C = rcl.C*1e-9;
else
    rcl.C = rcl.C*1e-6;
end
rcl.available = isfinite(rcl.R) && rcl.R >= 0 && ...
    isfinite(rcl.L) && rcl.L > 0 && isfinite(rcl.C) && rcl.C > 0;
end
```

```matlab
% Plot every CSV measurement without adding a theoretical model.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
set(groot, 'defaultFigureColor', 'w', ...
    'defaultAxesColor', 'w', 'defaultAxesXColor', 'k', ...
    'defaultAxesYColor', 'k', 'defaultAxesGridColor', [0.5 0.5 0.5], ...
    'defaultLegendColor', 'w', 'defaultLegendTextColor', 'k', ...
    'defaultLegendEdgeColor', 'k', 'defaultTextColor', 'k');
dataFolder = fullfile(projectFolder, 'data');
csvFiles = dir(fullfile(dataFolder, '*.csv'));

if isempty(csvFiles)
    error('No CSV files found in "%s".', dataFolder);
end

for fileIndex = 1:numel(csvFiles)
    filePath = fullfile(csvFiles(fileIndex).folder, csvFiles(fileIndex).name);
    [~, fileName] = fileparts(csvFiles(fileIndex).name);

    fileId = fopen(filePath, 'r');
    if fileId == -1
        error('Could not open CSV file "%s".', filePath);
    end

    headerLineNumber = 0;
    headerLine = '';
    while ischar(headerLine)
        headerLine = fgetl(fileId);
        if ~ischar(headerLine)
            break
        end
        headerLineNumber = headerLineNumber + 1;
        headerLine = strtrim(headerLine);
        if ~isempty(headerLine) && ~startsWith(headerLine, '#')
            break
        end
    end
    fclose(fileId);

    if isempty(headerLine) || ~ischar(headerLine)
        error('No column header found in CSV file "%s".', filePath);
    end

    columnNames = strtrim(strsplit(headerLine, ','));
    values = readmatrix(filePath, 'NumHeaderLines', headerLineNumber);
    if isempty(values) || size(values, 2) ~= numel(columnNames)
        error('Unexpected data columns in CSV file "%s".', filePath);
    end

    x = values(:, 1);
    yColumns = 2:size(values, 2);
    phaseColumns = yColumns(contains(columnNames(yColumns), ...
        'phase', 'IgnoreCase', true));
    magnitudeColumns = setdiff(yColumns, phaseColumns, 'stable');

    figure('Name', fileName, 'NumberTitle', 'off', 'Color', 'w');
    plotTitle = makeRclTitle(fileName);

    if ~isempty(phaseColumns)
        layout = tiledlayout(2, 1);

        magnitudeAxes = nexttile(layout);
        plotSeries(magnitudeAxes, x, values, magnitudeColumns, columnNames);
        grid(magnitudeAxes, 'on');
        xlabel(magnitudeAxes, columnNames{1}, 'Interpreter', 'none');
        ylabel(magnitudeAxes, 'Magnitude (V)');
        title(magnitudeAxes, 'Magnitude');

        phaseAxes = nexttile(layout);
        plotSeries(phaseAxes, x, values, phaseColumns, columnNames);
        grid(phaseAxes, 'on');
        xlabel(phaseAxes, columnNames{1}, 'Interpreter', 'none');
        ylabel(phaseAxes, 'Phase (deg)');
        title(phaseAxes, 'Phase');

        title(layout, plotTitle, 'Interpreter', 'none');
    else
        axesHandle = axes;
        plotSeries(axesHandle, x, values, yColumns, columnNames);
        grid(axesHandle, 'on');
        xlabel(axesHandle, columnNames{1}, 'Interpreter', 'none');
        ylabel(axesHandle, 'Voltage (V)');
        title(axesHandle, plotTitle, 'Interpreter', 'none');
    end
end

function plotSeries(axesHandle, x, values, columns, columnNames)
hold(axesHandle, 'on');
for column = columns
    validRows = isfinite(x) & isfinite(values(:, column));
    plot(axesHandle, x(validRows), values(validRows, column), ...
        '-.', 'Marker', '.', 'MarkerSize', 5, ...
        'DisplayName', columnNames{column});
end
hold(axesHandle, 'off');
legend(axesHandle, 'show', 'Interpreter', 'none', 'Location', 'best');
end

function plotTitle = makeRclTitle(fileName)
pattern = ['(?<c>[\d.,]+)\s*(?<cUnit>muF|uF|nF)' ...
    '(?<l>[\d.,]+)\s*mH(?<r>[\d]*ingen|[\d]+)\s*Ohm'];
match = regexp(fileName, pattern, 'names', 'ignorecase', 'once');

if isempty(match)
    plotTitle = fileName;
    return
end

capacitance = strrep(match.c, ',', '.');
inductance = strrep(match.l, ',', '.');
capacitanceUnit = regexprep(match.cUnit, '^muF$', 'uF', 'ignorecase');
if contains(match.r, 'ingen', 'IgnoreCase', true)
    plotTitle = 'R = 0 Ohm';
else
    plotTitle = sprintf('R = %s Ohm', match.r);
end
end
```

```matlab
% Regenerate the standalone near-critical 136.8 Ohm transient-response plot.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
plotFolder = fullfile(projectFolder, 'plots');
csvPath = fullfile(getenv('OneDrive'), ...
    'Målinger til svingningsprojektet', 'RCL kredsløbet', ...
    '1muF4,7mH136,8Ohmmåling nu med RCL i rækkefølge .csv');

if ~isfile(csvPath)
    error('CriticalDamping:MissingCsv', ...
        'Could not find the critical-damping CSV file: %s', csvPath);
end

data = readtable(csvPath, 'VariableNamingRule', 'preserve');
if width(data) < 3 || height(data) < 2
    error('CriticalDamping:InvalidCsv', ...
        'Expected time and two voltage columns in "%s".', csvPath);
end

time = data{:, 1};
channel1 = data{:, 2};
channel2 = data{:, 3};
validRows = isfinite(time) & isfinite(channel1) & isfinite(channel2);
time = time(validRows);
channel1 = channel1(validRows);
channel2 = channel2(validRows);
if numel(time) < 2 || any(diff(time) <= 0)
    error('CriticalDamping:InvalidTime', ...
        'Time values in "%s" must be finite and strictly increasing.', csvPath);
end

[largestDriveChange, driveStepIndex] = max(abs(diff(channel2)));
if largestDriveChange <= 0.1
    error('CriticalDamping:MissingTransition', ...
        'Could not identify the input transition in "%s".', csvPath);
end
firstModelSample = driveStepIndex + 1;
time = time(firstModelSample:end);
channel1 = channel1(firstModelSample:end);
channel2 = channel2(firstModelSample:end);
modelTime = time - time(1);

L = 4.7e-3;
C = 1e-6;
Rmeasured = 136.8;
Rcritical = 2*sqrt(L/C);
alpha = 14553.19;
omegaD = 985.18;

modelBasis = exp(-alpha*modelTime) .* ...
    [cos(omegaD*modelTime), sin(omegaD*modelTime)];
modelCoefficients = modelBasis\channel1;
theoreticalVoltage = modelBasis*modelCoefficients;
residuals = channel1 - theoreticalVoltage;
measuredVoltage = channel1;
totalSumSquares = sum((measuredVoltage - mean(measuredVoltage)).^2);
if totalSumSquares == 0
    rSquared = NaN;
else
    rSquared = 1 - sum(residuals.^2)/totalSumSquares;
end
measuredRange = max(measuredVoltage) - min(measuredVoltage);
if measuredRange == 0
    normalizedRmse = NaN;
else
    normalizedRmse = 100*sqrt(mean(residuals.^2))/measuredRange;
end

figure('Color', 'w', 'Units', 'pixels', 'Position', [100 100 1000 760]);
layout = tiledlayout(5, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
responseAxes = nexttile(layout, 1, [4 1]);
plot(responseAxes, modelTime, channel2, ...
    '-', 'Color', [0.50 0.53 0.57], 'LineWidth', 0.9, ...
    'DisplayName', 'Measured input (Channel 2)');
hold(responseAxes, 'on');
plot(responseAxes, modelTime, channel1, ...
    '-', 'Color', [0.12 0.36 0.62], 'LineWidth', 1.8, ...
    'DisplayName', 'Measured capacitor voltage');
plot(responseAxes, modelTime, theoreticalVoltage, '--', ...
    'Color', [0.85 0.35 0.16], ...
    'LineWidth', 1.8, 'DisplayName', 'Theoretical model');
grid(responseAxes, 'on');
set(responseAxes, 'Color', 'w', 'XColor', [0.2 0.2 0.2], ...
    'YColor', [0.2 0.2 0.2], 'GridColor', [0.84 0.86 0.88], ...
    'FontSize', 12, 'LineWidth', 1, 'TickDir', 'out', 'Box', 'off');
ylabel(responseAxes, 'Voltage (V)');
xlabel(responseAxes, 'Time relative to input transition (s)');
xtickformat(responseAxes, '%.4f');
responseAxes.XAxis.Exponent = 0;
title(responseAxes, sprintf('Near-critical response: R = %.1f Ohm', Rmeasured), ...
    'FontWeight', 'bold', 'Color', [0.15 0.15 0.15]);
legend(responseAxes, 'Location', 'northoutside', ...
    'Orientation', 'horizontal', 'Color', 'w', ...
    'TextColor', [0.2 0.2 0.2], 'Box', 'off');

detailsAxes = nexttile(layout);
axis(detailsAxes, 'off');
modelEquation = sprintf(['$V_C(t) = e^{-%.8g t}(' ...
    '%.8g\\cos(%.8g t) %+.8g\\sin(%.8g t))\\,\\mathrm{V}$'], ...
    alpha, modelCoefficients(1), omegaD, modelCoefficients(2), omegaD);
modelDetails = {
    sprintf(['$R = %.1f\\,\\mathrm{\\Omega},\\quad ' ...
        'R_\\mathrm{critical} = %.2f\\,\\mathrm{\\Omega}$'], ...
        Rmeasured, Rcritical)
    modelEquation
    sprintf('$A = %.8g\\,\\mathrm{V},\\quad B = %.8g\\,\\mathrm{V}$', ...
        modelCoefficients(1), modelCoefficients(2))
    sprintf('$\\tau_\\mathrm{d} = 1/\\alpha = %.8g\\,\\mathrm{s}$', 1/alpha)
    sprintf('$R^2 = %.3f,\\quad \\mathrm{NRMSE} = %.1f\\%%$', ...
        rSquared, normalizedRmse)
    };
text(detailsAxes, 0.01, 0.95, modelDetails, 'Units', 'normalized', ...
    'VerticalAlignment', 'top', 'Interpreter', 'latex', ...
    'FontSize', 12, 'Color', [0.2 0.2 0.2]);

reportPdf = fullfile(plotFolder, '23_transient_response_R136_8.pdf');
adjacentPdf = fullfile(fileparts(csvPath), ...
    '23_transient_response_R136_8.pdf');
exportgraphics(gcf, reportPdf, 'ContentType', 'vector');
exportgraphics(gcf, adjacentPdf, 'ContentType', 'vector');
```
