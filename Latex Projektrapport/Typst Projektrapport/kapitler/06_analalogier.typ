= Analogies

Requirements for the part of the project concerning analogies:

1. Investigate and describe when it can be said that there is an analogy between two physical domains.

== Question 1

There is an analogy between two physical domains when there is a connection between their physical properties, so they can be described using the same mathematical model. A physical domain is an area of physics that deals with certain types of physical quantities. For example, mechanics is a domain where forces and motion are studied, while electricity is a domain where voltage, current, and electric charge are studied.

Even though two systems belong to different physical domains, they can still behave in a similar way. This does not mean that they work in exactly the same way, but that there can be common connections between the physical quantities that describe them. To investigate whether there is an analogy between two systems, it is therefore necessary to look at how the different physical quantities affect each other and whether their mathematical descriptions have the same structure.

An example is a mechanical oscillating system and an electrical circuit. In a mechanical system, a mass or a pendulum can be set into oscillation, while an electrical circuit can have oscillations in current and voltage. Even though the movements are different, both systems can have properties such as oscillations, damping, and resonance. If the mathematical relationships between the physical quantities are similar, the systems can therefore be considered analogues.

An analogy between two physical domains is useful because knowledge of one system can be used to better understand the other. If two systems can be described using the same mathematical model, the same calculation methods can, for example, be used to investigate their behaviour. This makes it possible to compare systems, even though they are based on different physical principles.

== Question 2

=== Differences Between the Systems

The two systems studied in the project are a mechanical torsion pendulum and an electrical RLC circuit. Although both systems can produce oscillations, there are major differences in how they work physically.

The torsion pendulum is a mechanical system where a metal disc rotates around a fixed axis. The disc is connected to two springs, which create a torque that tries to bring the disc back to its equilibrium position. When the disc is turned and released, it will start to rotate back and forth. The motion can be observed directly by measuring the angle of the disc over time.

The RLC circuit, on the other hand, is an electrical system where the oscillations do not involve physical movement, but changes in electric charge, current, and voltage. The capacitor stores energy in an electric field, while the coil stores energy in a magnetic field. Energy is transferred between these two components, which creates electrical oscillations. These oscillations cannot be seen directly, but can be studied by measuring the voltage and current in the circuit.

Another difference is how the systems lose energy. In the torsion pendulum, energy is lost through friction and air resistance. In the RLC circuit, energy is mainly lost through the resistor, where electrical energy is converted into heat. The systems therefore lose energy in different physical ways, even though the result in both cases is damped oscillations.

=== Similarities Between the Systems

Although the systems work differently, they have several important similarities. Both systems can have free and driven oscillations. In free oscillations, the system is first set in motion or given an initial input. After this, it is allowed to oscillate without any further external influence. In the torsion pendulum, this happens when the motor first sets the disc in motion and is then turned off. In the RLC circuit, free oscillations can occur when the capacitor is charged and then allowed to discharge through the coil and the resistor.

In driven oscillations, both systems are affected by a periodic external force. In the torsion pendulum, this happens with the help of the motor, which affects the disc through the string. In the RLC circuit, this happens by applying an alternating voltage to the circuit. In both cases, it is possible to examine how the oscillations of the system depend on the frequency of the external input.

Another important similarity is that both systems have damping. This means that the amplitude of the oscillations becomes smaller over time during free oscillations because the systems lose energy. If the systems are affected by a suitable frequency, resonance can also occur. In this case, the amplitude becomes especially large because the external frequency is close to the natural frequency of the system. Resonance can therefore be studied in both systems by changing the frequency of the external input and measuring how the system responds.

=== Comparison at Component Level

It is also possible to compare the two systems at component level. Although the components work in different physical ways, several of them have similar functions in the systems. For example, the moment of inertia of the metal disc in the torsion pendulum has a similar role to the inductance of the coil in the RLC circuit. In the same way, the torsional stiffness of the springs can be compared to the capacitance of the capacitor, while the mechanical damping corresponds to the resistance in the circuit.

The connection between the components can be seen in the table below, where the components are compared based on their functions in the systems.

#block[
  #set text(size: 9pt)
  #figure(
    table(
      columns: (1.1fr, 1fr, 1.6fr),
      align: (left, left, left),
      inset: 5pt,
      [*Torsion pendulum*], [*RLC circuit*], [*Similarity in function*],
      [Moment of inertia of the metal disc], [Inductance of the coil], [Resists rapid changes in motion or current],
      [Torsional stiffness of the springs], [Capacitance of the capacitor], [Contributes to the oscillations and natural frequency of the system],
      [Mechanical damping], [Electrical resistance], [Causes energy loss and damping],
      [Angle of the disc], [Electric charge], [Describes the current state of the system],
      [Torque from the motors], [Applied voltage], [Provides the external input to the system],
    ),
    caption: [Your table caption.],
    kind: table,
  ) <tab-analogy-components>
]

As shown in the table, there is a connection between the functions of the individual components. However, this does not mean that the components are physically the same. Instead, they have similar roles in the mathematical descriptions of the systems. For example, the metal disc and the coil store energy in different ways, but both resist rapid changes in the system.

It is therefore possible to compare the analogy down to component level, since the individual components can be compared based on their functions and their place in the mathematical models.

== Question 3

Describe the influence of the individual components' parameters on the two systems.

*Torsion pendulum*

In the torsion pendulum, there are three main parameters that affect the oscillations of the system: the moment of inertia, the stiffness of the springs, and the damping.

*The moment of inertia ($I$)* describes how much the disc resists changes in its rotational motion. If the moment of inertia increases, it becomes harder to change the rotational speed of the disc. This means that the disc oscillates more slowly, and the natural frequency of the system decreases. If the moment of inertia decreases, the disc can change its rotational motion more easily, and the natural frequency increases.

*The stiffness of the springs ($kappa$)* determines how much restoring torque the springs create when the disc is rotated away from its equilibrium position. If the springs become stiffer, they pull harder towards the equilibrium position. This causes the disc to oscillate faster, and the natural frequency increases. If the springs are less stiff, the restoring torque becomes smaller, and the disc oscillates more slowly.

*The damping ($b$)* describes how much energy the system loses during oscillations. Damping can be caused by friction and air resistance, among other things. If the damping increases, the amplitude of the oscillations decreases faster because the system loses more energy. If the damping decreases, the oscillations will continue for a longer time before they stop. Damping also affects resonance, as greater damping results in a lower resonance amplitude.

*RLC circuit*

In the RLC circuit, the main parameters that affect the oscillations of the system are the inductance of the coil, the capacitance of the capacitor, and the resistance.

*The inductance ($L$)* describes the coil's ability to resist changes in the current. If the inductance increases, it becomes harder to change the current quickly. This means that the natural frequency of the circuit decreases. If the inductance decreases, the current can change more quickly, and the natural frequency increases.

*The capacitance ($C$)* describes the capacitor's ability to store electrical charge. If the capacitance increases, the capacitor can store more charge at the same voltage. This causes the natural frequency of the circuit to decrease. If the capacitance decreases, the natural frequency increases.

*The resistance ($R$)* determines how much electrical energy is converted into heat in the circuit. If the resistance increases, the damping also increases, and the oscillations disappear faster. If the resistance decreases, the damping becomes smaller, and the oscillations can continue for a longer time. Resistance also affects resonance, as a higher resistance results in a lower resonance amplitude.

== Question 4

Explain whether it is equally easy in practice to shape a damped second-order oscillation in the two systems.

Both the torsion pendulum and the RLC circuit can be described as damped second-order oscillating systems. In practice, however, there is a difference in how easily the parameters of the systems can be changed and how their oscillations can therefore be controlled.

In the torsion pendulum, the oscillations depend on the moment of inertia of the disc, the stiffness of the springs, and the damping, among other things. The stiffness of the springs and the moment of inertia of the disc affect the natural frequency of the system, while the damping determines how quickly the oscillations decrease. However, it can be difficult to control the damping precisely, as it depends on friction and air resistance, among other things. These factors can be difficult to change in a controlled way. In addition, the position and tension of the springs can also affect the oscillations, which means that small changes in the setup can lead to different results.

In the RLC circuit, it is easier to change some of the system's parameters because the resistor, capacitor, and coil are separate components. For example, if the aim is to change the damping, the resistor can be replaced with one of a different value. A higher resistance results in greater damping, while a lower resistance results in less damping. This makes it possible to investigate how different resistance values affect the oscillations of the circuit and whether the circuit becomes underdamped, critically damped, or overdamped.

An important difference between the two systems is therefore that the damping in the torsion pendulum depends more on the physical conditions of the setup, while the damping in the RLC circuit can be changed more easily by replacing a component. However, this does not mean that the RLC circuit is completely without limitations, since the internal resistance of the coil and the actual values of the components can also affect the results.

== Question 5

Compare experimental data and theoretical results, and explain in detail any sources of error not included in the mathematical models.

The experimental results are not yet ready; the error analysis below has been drafted and still needs revision.

One possible source of error in the experiment is that the two springs may not have had exactly the same tension and were not placed symmetrically on each side of the disc. This can affect the total restoring torque from the springs and therefore change the oscillation of the disc. If the springs do not apply the same force, the equilibrium position of the disc may shift, and the oscillations may become less symmetrical than expected in the theoretical model.

Another possible source of error is that the string connecting the springs to the disc may have changed position or slipped slightly during the experiment. This can change the point where the force acts and the distance from the axis of rotation. Since torque depends on both the size of the force and this distance, even small changes can affect the force acting on the disc. This may especially affect the measurements of the period and amplitude of the oscillations.

Another possible source of error is changes in the motor speed during the experiment. When investigating the driven oscillations, the frequency was changed by lowering the voltage supplied to the motor. However, the motor speed may not have changed evenly with the voltage. This may have caused uncertainty in the actual driving frequency. This can affect the determination of the resonance frequency, since the measured amplitude depends on the relationship between the driving frequency of the motor and the natural frequency of the pendulum.

Finally, there may be some uncertainty in the measurements from the rotation sensor. The sensor measures the angle of the disc as a function of time, but the measurements have limited accuracy and may be affected by friction in the sensor's axis. This friction can cause additional damping of the oscillations, which may not be fully included in the theoretical model. Overall, these sources of error may cause differences between the experimental measurements and the theoretical results.

One possible source of error in the RLC circuit experiment is the internal resistance of the coil. An ideal coil is often assumed to only have inductance, but a real coil consists of a wire with a certain electrical resistance. This resistance adds to the total resistance of the circuit and therefore also increases the damping of the oscillations. If the internal resistance of the coil is not included in the theoretical model, the actual damping will be greater than the calculated damping. It can also affect the resonance of the circuit and cause a difference between the measured and calculated response. This means that the total resistance of the circuit does not only come from the separate resistor connected to the circuit.

Another possible source of error is that the actual components may have slightly different values from the ones given. Resistors, capacitors, and coils all have a certain tolerance, which means that their actual values may be slightly different from the values used in the calculations. Since the resonance frequency depends on both inductance and capacitance, even small differences in these values can cause the measured resonance frequency to differ from the theoretical value. There may also be small amounts of electrical noise or measurement errors from the measuring equipment and the connections in the circuit. These factors can affect the measured voltage signals and make it more difficult to determine the amplitude and phase accurately. It is therefore important to remember that the theoretical model describes an ideal RLC circuit, while the real circuit is also affected by the actual properties of the components and the limitations of the measuring equipment.

== Question 6

Investigate and describe in general what the concept of "analogy" in physics can be used for.
