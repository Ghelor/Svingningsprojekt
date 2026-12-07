// Simple numbering for non-book documents
#let equation-numbering = "(1)"
#let callout-numbering = "1"
#let subfloat-numbering(n-super, subfloat-idx) = {
  numbering("1a", n-super, subfloat-idx)
}

// Theorem configuration for theorion
// Simple numbering for non-book documents (no heading inheritance)
#let theorem-inherited-levels = 0

// Theorem numbering format (can be overridden by extensions for appendix support)
// This function returns the numbering pattern to use
#let theorem-numbering(loc) = "1.1"

// Default theorem render function
#let theorem-render(prefix: none, title: "", full-title: auto, body) = {
  if full-title != "" and full-title != auto and full-title != none {
    strong[#full-title.]
    h(0.5em)
  }
  body
}
// Some definitions presupposed by pandoc's typst output.
#let content-to-string(content) = {
  if content.has("text") {
    content.text
  } else if content.has("children") {
    content.children.map(content-to-string).join("")
  } else if content.has("body") {
    content-to-string(content.body)
  } else if content == [ ] {
    " "
  }
}

#let horizontalrule = line(start: (25%,0%), end: (75%,0%))

#let endnote(num, contents) = [
  #stack(dir: ltr, spacing: 3pt, super[#num], contents)
]

#show terms.item: it => block(breakable: false)[
  #text(weight: "bold")[#it.term]
  #block(inset: (left: 1.5em, top: -0.4em))[#it.description]
]

// Some quarto-specific definitions.

#show raw.where(block: true): set block(
    fill: luma(230),
    width: 100%,
    inset: 8pt,
    radius: 2pt
  )

#let block_with_new_content(old_block, new_content) = {
  let fields = old_block.fields()
  let _ = fields.remove("body")
  if fields.at("below", default: none) != none {
    // TODO: this is a hack because below is a "synthesized element"
    // according to the experts in the typst discord...
    fields.below = fields.below.abs
  }
  block.with(..fields)(new_content)
}

#let empty(v) = {
  if type(v) == str {
    // two dollar signs here because we're technically inside
    // a Pandoc template :grimace:
    v.matches(regex("^\\s*$")).at(0, default: none) != none
  } else if type(v) == content {
    if v.at("text", default: none) != none {
      return empty(v.text)
    }
    for child in v.at("children", default: ()) {
      if not empty(child) {
        return false
      }
    }
    return true
  }

}

// Subfloats
// This is a technique that we adapted from https://github.com/tingerrr/subpar/
#let quartosubfloatcounter = counter("quartosubfloatcounter")

#let quarto_super(
  kind: str,
  caption: none,
  label: none,
  supplement: str,
  position: none,
  subcapnumbering: "(a)",
  body,
) = {
  context {
    let figcounter = counter(figure.where(kind: kind))
    let n-super = figcounter.get().first() + 1
    set figure.caption(position: position)
    [#figure(
      kind: kind,
      supplement: supplement,
      caption: caption,
      {
        show figure.where(kind: kind): set figure(numbering: _ => {
          let subfloat-idx = quartosubfloatcounter.get().first() + 1
          subfloat-numbering(n-super, subfloat-idx)
        })
        show figure.where(kind: kind): set figure.caption(position: position)
        show figure.where(kind: kind): set figure(outlined: false)

        show figure: it => {
          let num = numbering(subcapnumbering, n-super, quartosubfloatcounter.get().first() + 1)
          show figure.caption: it => block({
            num.slice(2) // I don't understand why the numbering contains output that it really shouldn't, but this fixes it shrug?
            [ ]
            it.body
          })

          quartosubfloatcounter.step()
          it
          counter(figure.where(kind: it.kind)).update(n => n - 1)
        }

        quartosubfloatcounter.update(0)
        body
      }
    )#label]
  }
}

// callout rendering
// this is a figure show rule because callouts are crossreferenceable
#show figure: it => {
  if type(it.kind) != str {
    return it
  }
  let kind_match = it.kind.matches(regex("^quarto-callout-(.*)")).at(0, default: none)
  if kind_match == none {
    return it
  }
  let kind = kind_match.captures.at(0, default: "other")
  kind = upper(kind.first()) + kind.slice(1)
  // now we pull apart the callout and reassemble it with the crossref name and counter

  // when we cleanup pandoc's emitted code to avoid spaces this will have to change
  let old_callout = it.body.children.at(1).body.children.at(1)
  let old_title_block = old_callout.body.children.at(0)
  let children = old_title_block.body.body.children
  let old_title = if children.len() == 1 {
    children.at(0)  // no icon: title at index 0
  } else {
    children.at(1)  // with icon: title at index 1
  }

  // TODO use custom separator if available
  // Use the figure's counter display which handles chapter-based numbering
  // (when numbering is a function that includes the heading counter)
  let callout_num = it.counter.display(it.numbering)
  let new_title = if empty(old_title) {
    [#kind #callout_num]
  } else {
    [#kind #callout_num: #old_title]
  }

  let new_title_block = block_with_new_content(
    old_title_block,
    block_with_new_content(
      old_title_block.body,
      if children.len() == 1 {
        new_title  // no icon: just the title
      } else {
        children.at(0) + new_title  // with icon: preserve icon block + new title
      }))

  align(left, block_with_new_content(old_callout,
    block(below: 0pt, new_title_block) +
    old_callout.body.children.at(1)))
}

// 2023-10-09: #fa-icon("fa-info") is not working, so we'll eval "#fa-info()" instead
#let callout(body: [], title: "Callout", background_color: rgb("#dddddd"), icon: none, icon_color: black, body_background_color: white) = {
  block(
    breakable: false, 
    fill: background_color, 
    stroke: (paint: icon_color, thickness: 0.5pt, cap: "round"), 
    width: 100%, 
    radius: 2pt,
    block(
      inset: 1pt,
      width: 100%, 
      below: 0pt, 
      block(
        fill: background_color,
        width: 100%,
        inset: 8pt)[#if icon != none [#text(icon_color, weight: 900)[#icon] ]#title]) +
      if(body != []){
        block(
          inset: 1pt, 
          width: 100%, 
          block(fill: body_background_color, width: 100%, inset: 8pt, body))
      }
    )
}




#let article(
  title: none,
  subtitle: none,
  authors: none,
  keywords: (),
  date: none,
  abstract-title: none,
  abstract: none,
  thanks: none,
  cols: 1,
  lang: "en",
  region: "US",
  font: none,
  fontsize: 11pt,
  title-size: 1.5em,
  subtitle-size: 1.25em,
  heading-family: none,
  heading-weight: "bold",
  heading-style: "normal",
  heading-color: black,
  heading-line-height: 0.65em,
  mathfont: none,
  codefont: none,
  linestretch: 1,
  sectionnumbering: none,
  linkcolor: none,
  citecolor: none,
  filecolor: none,
  toc: false,
  toc_title: none,
  toc_depth: none,
  toc_indent: 1.5em,
  lof: false,
  lof-title: none,
  lot: false,
  lot-title: none,
  doc,
) = {
  // Set document metadata for PDF accessibility
  set document(title: title, keywords: keywords)
  set document(
    author: authors.map(author => content-to-string(author.name)).join(", ", last: " & "),
  ) if authors != none and authors != ()
  set par(
    justify: true,
    leading: linestretch * 0.65em
  )
  set text(lang: lang,
           region: region,
           size: fontsize)
  set text(font: font) if font != none
  show math.equation: set text(font: mathfont) if mathfont != none
  show raw: set text(font: codefont) if codefont != none

  set heading(numbering: sectionnumbering)

  show link: set text(fill: rgb(content-to-string(linkcolor))) if linkcolor != none
  show ref: set text(fill: rgb(content-to-string(citecolor))) if citecolor != none
  show link: this => {
    if filecolor != none and type(this.dest) == label {
      text(this, fill: rgb(content-to-string(filecolor)))
    } else {
      text(this)
    }
   }

  let has-title-block = title != none or (authors != none and authors != ()) or date != none or abstract != none
  if has-title-block {
    place(
      top,
      float: true,
      scope: "parent",
      clearance: 4mm,
      block(below: 1em, width: 100%)[

        #if title != none {
          align(center, block(inset: 2em)[
            #set par(leading: heading-line-height) if heading-line-height != none
            #set text(font: heading-family) if heading-family != none
            #set text(weight: heading-weight)
            #set text(style: heading-style) if heading-style != "normal"
            #set text(fill: heading-color) if heading-color != black

            #text(size: title-size)[#title #if thanks != none {
              footnote(thanks, numbering: "*")
              counter(footnote).update(n => n - 1)
            }]
            #(if subtitle != none {
              parbreak()
              text(size: subtitle-size)[#subtitle]
            })
          ])
        }

        #if authors != none and authors != () {
          let count = authors.len()
          let ncols = calc.min(count, 3)
          grid(
            columns: (1fr,) * ncols,
            row-gutter: 1.5em,
            ..authors.map(author =>
                align(center)[
                  #author.name \
                  #author.affiliation \
                  #author.email
                ]
            )
          )
        }

        #if date != none {
          align(center)[#block(inset: 1em)[
            #date
          ]]
        }

        #if abstract != none {
          block(inset: 2em)[
          #text(weight: "semibold")[#abstract-title] #h(1em) #abstract
          ]
        }
      ]
    )
  }

  if toc {
    let title = if toc_title == none {
      auto
    } else {
      toc_title
    }
    block(above: 0em, below: 2em)[
    #outline(
      title: title,
      depth: toc_depth,
      indent: toc_indent
    );
    ]
  }

  if lof {
    block(above: 0em, below: 2em)[
    #outline(title: lof-title, target: figure.where(kind: "quarto-float-fig"));
    ]
  }

  if lot {
    block(above: 0em, below: 2em)[
    #outline(title: lot-title, target: figure.where(kind: "quarto-float-tbl"));
    ]
  }

  doc
}

#set table(
  inset: 6pt,
  stroke: none
)
#let brand-color = (:)
#let brand-color-background = (:)
#let brand-logo = (:)

#set page(
  paper: "a4",
  margin: (bottom: 3cm,left: 3cm,right: 3cm,top: 3cm,),
  numbering: "1",
  columns: 1,
)

#show: doc => article(
  lang: "en",
  font: ("Libertinus Serif",),
  fontsize: 10pt,
  sectionnumbering: "1.1",
  linestretch: 1.5,
  linkcolor: [\#00468c],
  citecolor: [\#00468c],
  filecolor: [\#00468c],
  toc_title: [Table of contents],
  toc_depth: 3,
  doc,
)

#set page(
  footer: context align(center)[#counter(page).display()],
)
#set text(font: "Libertinus Serif", size: 10pt, lang: "en")
#set par(justify: true)
#set math.equation(numbering: "(1)")

#align(center)[
  #v(1cm)
  #image("Latex Projektrapport/Figurer/SDU_logo.png", width: 35%)
  #v(2cm)
  #text(size: 28pt, weight: "bold")[Svingninger]
  #v(0.8cm)
  #text(size: 15pt)[Elektriske svingnunger i et RCL kredsløb og Mekanisk torsionspendul]
  #v(2cm)
  #table(
    columns: (auto, auto),
    align: (right, left),
    stroke: none,
    [Kursus:], [Første Semester Projekt],
    [Semester:], [1],
    [Vejleder:], [Volodymyr Zenin],
    [Aflevering:], [15/12/2026],
  )
  #v(1fr)
  #text(size: 14pt)[Gruppemedlemmer]
  #v(0.5cm)
  [Holger \ Sebastian \ Liv \ Casper \ Nicole]
  #v(1fr)
  [SDU]
]
#pagebreak()
#set page(numbering: "i")
#outline(title: [Contents], depth: 3)
#pagebreak()
#outline(title: [List of figures], target: figure)
#pagebreak()
#outline(title: [List of tables], target: figure.where(kind: table))
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)
#pagebreak()
= Introduction
<introduction>
Vi oplever svingninger over alt omkring os i vores hverdag, fra den lyd som vi udsender og opfanger til de bølger vi oplever på havet og det lys vi ser. Nærmest alt i fysikken kan beskrives ud fra de teoretiske udledninger for svingninger, da alt i verden altid vil opleve en form for oscillation og bevægelse uanset størrelse og til en hver tid. Når vi kører bil og vi oplever hjulet kører over en sten, vil fjedre i bilens hjul og støddæmpere sikre at den svingning som der bliver dannet i fjedren langtsomt blive dæmpet i bilen. Ligeledes kan man for et torsionspendul og et elektrisk kredsløb opleve svingninger både i bevægelse, spænding og strømstyrke, over tid. Disse mere eksperimentielle svingninger følger ofte karakteriserbare formler for harmoniske svingninger som følger en karakteristisk sinuskurve. For torsionspendullet, kan der for den karakteristiske harmonisk svingning opstilles udtryk og formler, som kombinere både newtons love for rotation, og inertimomenter for skiverne til at opstille den harmoniske svingning og bestemme Amplitude, vinkelfrekvens og fase. Man kan ligeledes ud fra torsionspendullet, opsætte et modmoment som kan skabe den dæmpede harmoniske svingning i systemet. Herefter kan man også danne en dæmpet harmonisk svingning for torsionspendullet når denne ikke er udsat for en kraft som danner den harmoniske svingning.

Ligeledes dannes der for den oscillerende elektriske kredsløb, en form for harmonisk svingning når vi forbinder en modstand, kondensator og induktor, som ved kontinuerligt tilførelse af en spænding fra en spændingskilde vil forblive ved med at oscillere ud fra den intuitive harmoniske svingning. Når spændingskilden fjernes, vil systemet opleve en dæmpning, som langtsomt føre til at vores harmoniske svingning dør ud og amplituden bliver lavere og lavere.

#pagebreak()
= Theory
<theory>
== The General harmoinic Oscillasion
<the-general-harmoinic-oscillasion>
Damped Harmonic Oscillation in a system can in general be descriped from the relation between the different motions descriped from the second order differental equation \(Wikipedia contributors 2026):

#math.equation(block: true, numbering: equation-numbering, [ $ frac(d^2 x, d t^2) + 2 zeta omega_0 frac(d x, d t) + omega_0^2 x = f $ ])<eq-generalsecond>

Here $zeta$ is the damping ratio for our system, and $omega_0$ is the natural frequency of the oscillation \(Zenin 2026).

When descriping the harmonic oscillation the value of damping ratio varies from:

- Underdamped $zeta < 1$
- Critical damped $zeta = 1$
- Overdamped $zeta > 1$

Solving the second order differential equation leads to different solutions depending on the damping of the system and also the forced responce the input function $f$ drives the equation #ref(<eq-generalsecond>, supplement: [Equation]) towards.

For the general solution you first determine the homogeunus solution given by setting equation #ref(<eq-generalsecond>, supplement: [Equation]) equal to zero. And determening the roots of the second order polynominom that fulfills #ref(<eq-generalsecond>, supplement: [Equation])

$ frac(d^2 x, d t^2) + 2 zeta omega_0 frac(d x, d t) + omega_0^2 x = 0\
arrow.b.double\
r^2 + 2 zeta omega_0 r + omega_0^2 = 0 $

Therafter you determine the particular solution wich also depend on the damping, amplitude ($A$) and phase ($phi$) of the driven oscillation.

== Harmonic oscillation in a torsion pendulum
<harmonic-oscillation-in-a-torsion-pendulum>
From Newton's second law for rotation, the net torque acting on the disc is $ sum tau = I dot.double(theta)\, $ where $I$ is the moment of inertia and $dot.double(theta)$ is the angular acceleration. The restoring torque from the springs is $ tau_(upright(k)) = - k theta\, $ where $k$ is the torsional spring constant. The damping torque is $ tau_(upright(d)) = - b dot(theta)\, $ where $b$ is the damping coefficient. With the motor switched off, the equation of motion is $ I dot.double(theta) + b dot(theta) + k theta = 0 . $ Dividing by $I$ gives the standard second-order equation $ dot.double(theta) + 2 zeta omega_0 dot(theta) + omega_0^2 theta = 0\, $ where $ 2 zeta omega_0 = b / I\,#h(2em) omega_0^2 = k / I . $

We seek a solution of the form $theta\(t\)= C upright(e)^(r t)$. Substitution into the differential equation gives the characteristic equation $ r^2 + 2 zeta omega_0 r + omega_0^2 = 0\, $ with roots $ r = - zeta omega_0 plus.minus omega_0 sqrt(zeta^2 - 1) = - frac(b, 2 I) plus.minus sqrt((frac(b, 2 I))^2 - k / I) . $

For an underdamped system, $zeta < 1$, and the solution is $ theta\(t\)= A upright(e)^(- zeta omega_0 t) cos (omega_(upright(d)) t + phi)\, $ where $ omega_(upright(d)) = omega_0 sqrt(1 - zeta^2) = sqrt(k / I - (frac(b, 2 I))^2) . $ The amplitude $A$ and phase $phi$ are determined by the initial conditions.

=== Forced oscillations
<forced-oscillations>
When the motor is on, the pendulum is driven by an external torque $tau_(upright(m o t o r))\(t\)$, and its equation of motion becomes $ I dot.double(theta) + b dot(theta) + k theta = tau_(upright(m o t o r))\(t\). $ For a sinusoidal driving torque $tau_(upright(m o t o r))\(t\)= T_0 cos\(omega t\)$, the steady-state solution can be found by using a complex trial solution $theta_(upright(p))\(t\)= C upright(e)^(upright(i) omega t)$. Substitution gives $ C = frac(T_0, k - I omega^2 + upright(i) b omega) . $ The denominator has magnitude $ Z = sqrt(\(k - I omega^2\)^2+\(b omega\)^2) $ and phase $ phi = "atan2"\(b omega\,k - I omega^2\). $ The steady-state angular displacement is therefore $ theta_(upright(p))\(t\)= T_0 / Z cos\(omega t - phi\). $

=== Resonance frequency
<resonance-frequency>
The amplitude is largest when $Z$ is smallest. Differentiating $ Z^2 =\(k - I omega^2\)^2+ b^2 omega^2 $ with respect to $omega^2$ and setting the result equal to zero gives $ omega_(upright(r))^2 = k / I - frac(b^2, 2 I^2) = omega_0^2 - (frac(b, 2 I))^2 . $ Thus, $ omega_(upright(r)) = sqrt(omega_0^2 - (frac(b, 2 I))^2) . $

=== Torsion-pendulum setup
<torsion-pendulum-setup>
The two springs act on the disc at a radius $R$, with tensions $T_1$ and $T_2$. Their combined torque, including damping, is $ \(T_1 - T_2\)R - b dot(theta) = I dot.double(theta) . $

== Electrical harmonic Oscillation in RCL Curcuit
<electrical-harmonic-oscillation-in-rcl-curcuit>
When speaking about an RCL Circuit we primarily see that this circuit is build up of the three components, as seen in figure #ref(<fig-screenshot002>, supplement: [Figure])

#figure([
#box(image("Latex Projektrapport/Figurer/screenshot002.png", width: 70.0%))
], caption: figure.caption(
position: bottom, 
[
https:/\/www.electronics-tutorials.ws/accircuits/series-circuit.html
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-screenshot002>


- A resistor
- A Inductor
- A Capacitor

Along the Circuit the voltage drop over each of the three components \(Trench, n.d.) can be calculated separately, for the first component the resistor, the given voltage drop over the circuit are given by \(Author(s), n.d.):

$ V_r = I R $

Where I is the current through the system and R are the respective resistance for the resistor.

For the next component the Inductor the voltage drop can be found by using the general definition of voltage drop over the conductor given by \(Halliday et al., n.d.):

$ V_I = L frac(d i, d t) $

Where L is the inductance of the coil and $frac(d i, d t)$ are the change in current through the system.

For the Last component the capacitor we find that the voltage over this capacitor can be seen as the change in stored electrical charge over the capacitance of the capacitor:

$ V_c = Q / C $

The given change in charge over the time interval that the capacitor charges are given as:

$ Q\(t\)= Q_0 + integral_0^t I\(tau\)d tau $

If we follow the Kirchhoff Voltage law over the whole closed system we get that the systems combined voltage drop are given by the equation:

$ L frac(d i, d t) + R I + 1 / C Q = 0 $

When having an voltage source delivering the voltage to the system we se that for the Kirchsoffs voltage law the whole closed systems voltage are equal to \(Storr, n.d.):

$ V_s - V_R - V_L - V_C = 0 $

And when we rearrange terms for the equation we see that we get:

$ v_s = L frac(d i, d t) + R I + 1 / C Q = 0 $

For the whole system we see that we can substitute $I = frac(d Q, d t)$ and then we get the equation:

#math.equation(block: true, numbering: equation-numbering, [ $ V_s = L frac(d^2 Q, d t^2) + R frac(d Q, d t) + 1 / C Q $ ])<eq-andenordens>

Since we are measuring the voltage over the capacitor, we want to calculate the differential equation for voltage, this we do by substituting $V_c = Q\/C$

By this substitution and dividing it by $L C$, we get:

#math.equation(block: true, numbering: equation-numbering, [ $ frac(V_s, L C) = frac(d^2 V_c, d t^2) + R / L frac(d V_c, d t) + frac(V_c, L C) $ ])<eq-rigtigandenordens>

We now see that we have created a inhomogones second order differental equation. Where we have the general homogenous characterical equation that should be forfilled for this type of equation should be:

#math.equation(block: true, numbering: equation-numbering, [ $ r^2 + R / L r + frac(1, L C) = 0 $ ])<eq-Andengrads>

Here we can use the general formula for finding roots for the equation that are equal to:

$ r = frac(- R / L plus.minus sqrt(\(R / L\)^2- 4\/L C), 2) $

== Damped Oscillation
<damped-oscillation>
#figure([
#box(image("Latex Projektrapport/Figurer/Dampingfigur.png", width: 70.0%))
], caption: figure.caption(
position: bottom, 
[
Det skal lige rettes til det er godt nok forvirrende med det om man skal bruge spænding eller ladning alt efter kilde \(Physics Bootcamp, n.d.)
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-dampingfigur>


When charactericisng the motion of the RCL Curcuit there are typicaly three types of oscillations depending on the damping of the system. These are characatories from our root with the different dampings leading to different relacions for the value of \(Physics Bootcamp, n.d.)

$ alpha = frac(R, 2 L) $

and

$ omega_0 = 1 / sqrt(L C) $ \(Author(s), n.d.)

=== Underdamped Oscillation
<underdamped-oscillation>
From the roots of the general solution of the second order equation, we firstly can expericence an underdamped motion, descriped as when the discriminant $alpha < omega_0$ and the damping ratio:

$ zeta = alpha / omega_0 < 1 $

Under these curcumstances the general solution for the homogenous part of the equation are given by the complex solution characterized by the complex conjugate of our roots: #ref(<eq-Andengrads>, supplement: [Equation])

$ V_c\(t\)= e^(- alpha t)\(A c o s\(omega_d t\)\)+ B s i n\(omega_d t\) $

where $omega_d = sqrt(omega_0^2 - alpha^2)$ \(Halliday et al., n.d.) #strong[Det skal jeg lige skrive om ved ligningen]

=== Critical damping
<critical-damping>
Under the expericence of critical damping the motion of the RLC-Curcuit decay as seen in figure exponentialy #ref(<fig-dampingfigur>, supplement: [Figure])

At the critical damping point the discriminant of the equation #ref(<eq-Andengrads>, supplement: [Equation]) are equal to $alpha = omega_0\,$ and $zeta = 1$since this are the case we have a double root at this specific damping given as:

$ r_1 = r_2 = - alpha $

The general solution for equation #ref(<eq-Andengrads>, supplement: [Equation]) are equal to:

$ V_c\(t\)= A e^(- alpha t) + B t e^(- alpha t) $

=== Overdamping
<overdamping>
When a system experiences overdamping, the effect of the harmonic oscillation are more abrupt than at critical damping, that leads to the damping being created by the resistance of the RLC circuit are so large that it no longer experiences oscillation when coming to rest. The damping are so large that it takes more time for the system to come to rest than at critical damping. At overdamping the damping ratio are $zeta > 1$ that leads to the real general homogenous solution to the second order differential equation #ref(<eq-andenordens>, supplement: [Equation]) being equal to: $r_(1\,2) = - alpha plus.minus sqrt(alpha^2 - omega_0^2)$

$ V_c\(t\)= A e^(r_1 t) + B e^(r_2 t) $

== Forced response
<sec-forced-response>
Depending on the forced oscillation created from the voltage source the particular solution depends on the generated wave function. For the driven oscillation, if we have a direct DC signal given to the system the value: $V_s$ will be a constant value, not dependent on time, and the particular general solution will take into account that the inhomogeneus part is a polynominum of degree 0, so the solution will be equal to some constant value: $V_p = A$

Since we for the whole setup on the RLC curcuit are dependent on the driven oscillation from the voltage supply we have the equation from the earlier chapter: #ref(<eq-rigtigandenordens>, supplement: [Equation])

$ frac(V_s, L C) = frac(d^2 V_c, d t^2) + R / L frac(d V_c, d t) + frac(V_c, L C) $

If the generated inhomogeneus equation are equal to a forced oscillation from the voltage source that are equal to sine wave function

$ V_s\(t\)= frac(V_0, L C) c o s\(omega\(t\)t\) $

The second order differental equation will equal:

$ frac(d^2 v_c, d t^2) + 2 zeta omega_0 frac(d v_c, d t) + omega_0^2 V_c = frac(V_0, L^2 C^2) c o s\(omega t\) $

The particular solution for the steady state inhomogeunus wave will be equal to:

$ v_c\(t\)= frac(V_0, omega C Z) c o s\(omega t + phi\) $

Where $Z$ are the impedance of the system given by

$ Z = sqrt(R^2 +\(omega L - frac(1, omega C)\)^2) $

And $phi$ are the phase shift of our sinus wave function, given by:

$ phi = tan^(- 1) (frac(R, omega L - frac(1, omega C))) + n pi $

Maybe not correct

#pagebreak()
= Experiment 1: torsion pendulum
<experiment-1-torsion-pendulum>
== beskrivelse af forsøg
<beskrivelse-af-forsøg>
The purpose of this experiment is to examine the oscillatory motion in a mechanical torsion pendulum. A torsion pendulum consists of a disc that can rotate around a fixed axis, where a wire creates a turning force that works against the rotation when the disc is turned. The experiment aims to investigate the oscillations of the pendulum and examine how they are affected by factors such as damping and external forces. By measuring the angle of the pendulum as a function of time, the motion of the oscillations can be analysed and compared with the theoretical model of harmonic and damped oscillations.

== forsøgsopstilling
<forsøgsopstilling>
The experimental setup consists of a round metal disc mounted on a rotary motion sensor at the top of a stand. On each side of the disc, there is a spring connected to the disc with some strings. The strings are wrapped around the disc, so the springs hang vertically on each side. At the bottom of the setup, a motor is mounted. The motor pulls a string, which causes the disc to rotate. The motor is used to apply an external force to the system, allowing the oscillations of the disc to be investigated. The rotation sensor measures the angle of the disc as a function of time, and the measurements are transferred to a computer, where the motion can be analysed.

== Forsøgsprocedure
<forsøgsprocedure>
The experimental setup used for both the free and driven oscillations is shown in figure x. When investigating the free oscillations, the motor was first turned on to set the disc in motion using the string. The motor was allowed to run for a period of time and was then turned off. After this, the disc could continue to oscillate without the periodic influence from the motor. The rotation sensor recorded the angle of the disc as a function of time, making it possible to investigate the period and damping of the oscillations. When investigating the driven oscillations, the motor was used to influence the disc through the string. The motor created a periodic external force, which caused the disc to oscillate. During the experiment, the driving frequency was continuously changed by slowly lowering the voltage supplied to the motor. This made it possible to observe and measure how the oscillations of the disc responded across a range of frequencies. It was especially relevant to investigate how the amplitude of the oscillations changed with the frequency, and whether resonance occurred, where the amplitude became particularly large.

#pagebreak()
= Experiment 2: Series RLC Oscillation
<experiment-2-series-rlc-oscillation>
== Damping
<damping>
When speaking about oscillation from the RCL circuit, you can disintegrate the different oscillations into three main grupped depending on the damping for the oscillation

#strong[Underdamping]

When having an underdamping characterized as $R^2 lt.double 4 L\/C$, The system will experience a slow but steadily increasing damping and lowering and amplitude.

#strong[Critical damping]

Under critical damping, as shown in Figure #ref(<fig-dampingfigur>, supplement: [Figure]), the response decays without oscillation. This occurs when the relationship between resistance and capacitance is:

$ R^2 = 4 L\/C $

#strong[Overdamping]

== Forsøgsbeskrivelse
<forsøgsbeskrivelse>
The purpose of this experiment is to examine the oscillatory motion in a mechanical torsion pendulum. A torsion pendulum consists of a disc that can rotate around a fixed axis, where a wire creates a turning force that works against the rotation when the disc is turned. The experiment aims to investigate the oscillations of the pendulum and examine how they are affected by factors such as damping and external forces. By measuring the angle of the pendulum as a function of time, the motion of the oscillations can be analyzed and compared with the theoretical model of harmonic and damped oscillations

== forsøgsopstilling
<forsøgsopstilling-1>
The experimental setup consists of a round metal disc mounted on a rotary motion sensor at the top of a stand. On each side of the disc, there is a spring connected to the disc with some strings. The strings are wrapped around the disc, so the springs hang vertically on each side. At the bottom of the setup, a motor is mounted. The motor pulls a string, which causes the disc to rotate. The motor is used to apply an external force to the system, allowing the oscillations of the disc to be investigated. The rotation sensor measures the angle of the disc as a function of time, and the measurements are transferred to a computer, where the motion can be analyzed.

== Forsøgsprocedure
<forsøgsprocedure-1>
The experimental setup shown in figure x was used to investigate both free and driven oscillations. During the measurements, one channel of the measurement unit recorded the amplified input voltage supplied to the circuit, while a second channel measured the voltage across a specific component, such as the resistor or capacitor to observe the system's response. To examine driven oscillations, matlab was used to sweep through a range of driving frequencies, making it possible to measure how the amplitude and phase angle changed and to identify the resonant frequency. Additionally, by changing the values of the resistor, capacitor, and inductor in the circuit, different damping regimes could be realized and recorded for comparison with the theoretical model.

- Noget elektrisk noget

== Result
<result>
After empirically measuring and collecting data for the RLC experiment, we obtained measured data points for the different damping regimes and transient responses of the circuit. For the first measurements, we kept the capacitance and inductance constant at $C = 1 thin upright(mu F)$ and $L = 4.7 thin upright(m H)$, and changed only the resistance to create the different damping regimes. For these values we get that the $omega_0$ are equal to:

$ omega_0 = 1 / sqrt(L C) = 1 / sqrt(1 thin upright(mu F) dot.op 4.7 thin upright(m H)) = 14586.50 thin upright(r a d thin s^(- 1)) $

From the formula for the damping factor $zeta$ we find that the critical damping for the specific components, are given as:

$ R_(upright(c r i t i c a l)) = 2 sqrt(L / C) = 2 sqrt(frac(4.7 thin upright(m H), 1 thin upright(mu F))) = 137.11 thin upright(Omega) $

=== Underdamped response
<underdamped-response>
For each transient-response plot, the measured resistance is used as the resistance in the theoretical model. The model parameters below use $R = 10 thin upright(Omega)$ and $R = 100 thin upright(Omega)$, respectively.

#strong[Nominal measurement values]

- $C = 1 thin upright(mu F)$
- $L = 4\,7 thin upright(m H)$
- $R = 10 thin upright(Omega)$
- $R = 100 thin upright(Omega)$

$ alpha_(10 Omega) = frac(R, 2 L) = frac(10 thin upright(Omega), 2 dot.op 4.7 thin upright(m H)) = 1063.83 thin upright(s^(- 1))\,#h(2em) zeta_(10 Omega) = alpha_(10 Omega) / omega_0 = 0.07293 $

$ alpha_(100 Omega) = frac(R, 2 L) = frac(100 thin upright(Omega), 2 dot.op 4.7 thin upright(m H)) = 10638.30 thin upright(s^(- 1)) $

$ zeta_(100 Omega) = alpha_(100 Omega) / omega_0 = 0.729 $

$ Q_(10 Omega) = frac(1, 2 zeta_(10 Omega)) = 6.856\,#h(2em) Q_(100 Omega) = frac(1, 2 zeta_(100 Omega)) = 0.686 $

$ V_C\(t\)= e^(- alpha t) (A cos \( omega_d t \) + B sin \( omega_d t \))\,#h(2em) omega_d = sqrt(omega_0^2 - alpha^2) $

$ omega_(d\,10 Omega) = 14547.65 thin upright(r a d thin s^(- 1))\,#h(2em) omega_(d\,100 Omega) = 9979.61 thin upright(r a d thin s^(- 1)) $

The exponential envelope has decay time constant $tau_(upright(d)) = 1\/alpha = 2 L\/R$. Thus the $10 thin upright(Omega)$ and $100 thin upright(Omega)$ plots have $tau_(upright(d)) = 0.940 thin upright(m s)$ and $0.0940 thin upright(m s)$, respectively. Here $t$ is in seconds. The plots use the decay rates and frequencies listed in the theoretical models, rather than recalculating them from the displayed model resistance. The coefficients $A$ and $B$ are least-squares fits to the measured capacitor voltage after the input transition, with $t = 0$ at the start of the plotted transient. Values are rounded to six significant figures.

#figure([
#table(
  columns: (33.33%, 33.33%, 33.33%),
  align: (left,right,left,),
  table.header([Measured/model $R$], [$omega_d #h(0em)\(upright(r a d thin s^(- 1))\)$], [$V_C\(t\)#h(0em)\(upright(V)\)$],),
  table.hline(),
  [$10 thin upright(Omega)$], [$14547.65$], [$upright(e)^(- 1063.83 t) (0.922827 cos \( 14547.65 t \) - 0.131786 sin \( 14547.65 t \))$],
  [$100 thin upright(Omega)$], [$9979.61$], [$upright(e)^(- 10638.30 t) (- 1.78712 cos \( 9979.61 t \) + 1.53865 sin \( 9979.61 t \))$],
)
], caption: figure.caption(
position: top, 
[
Underdamped models using the measured resistance as the model resistance.
]), 
kind: "quarto-float-tbl", 
supplement: "Table", 
)
<tbl-underdamped-transient>


#grid(
columns: (1fr, 1fr), gutter: 1em, rows: 1,
  rect(stroke: none, width: 100%)[
#figure([
#box(image("Målinger til svingningsprojektet/RCL kredsløbet/plots/22_transient_response_R10.pdf", width: 100.0%))
], caption: figure.caption(
position: bottom, 
[
Measured transient response and theoretical model using the measured and model resistance $R = 10 thin upright(Omega)$.
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-transient-r10>


],
  rect(stroke: none, width: 100%)[
#figure([
#box(image("Målinger til svingningsprojektet/RCL kredsløbet/plots/20_transient_response_R100.pdf", width: 100.0%))
], caption: figure.caption(
position: bottom, 
[
Measured transient response for nominal $R = 100 thin upright(Omega)$, with $R_(upright(m o d e l)) = 100 thin upright(Omega)$.
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-transient-r100>


],
)
=== Critical damping
<critical-damping-1>
For the critical damping, we tried to get as close as possible in the resistance regime to the theoretically calculated critical resistance of $R = 137.11 thin upright(Omega)$. To do this and with the components available in the component stock, we measured the free damped oscillation at $130 Omega$ and $136\,8 Omega$. To create the $136\,8 Omega$ resistance, we solded a $130 Omega$ and a $6\,8 Omega$ resistor together. The coefficients $A$ and $B$ in the measured rows are fitted by least squares to the measured capacitor voltage after the input transition; the decay rates and damped frequencies are taken directly from the table.

#figure([
#table(
  columns: (33.33%, 33.33%, 33.33%),
  align: (left,right,left,),
  table.header([$R_(upright(m o d e l))$], [$omega_d #h(0em)\(upright(r a d thin s^(- 1))\)$], [Theoretical $V_C\(t\)$],),
  table.hline(),
  [$130 thin upright(Omega)$], [$4637.13$], [$upright(e)^(- 13829.79 t)\(1.75661 cos\(4637.13 t\)- 4.50695 sin\(4637.13 t\)\)$],
  [$136.8 thin upright(Omega)$], [$985.18$], [$upright(e)^(- 14553.19 t)\(- 1.85916 cos\(985.18 t\)+ 23.1251 sin\(985.18 t\)\)$],
  [$R_(upright(c r i t i c a l)) = 137.11 thin upright(Omega)$], [$0$], [$\(A + B t\)upright(e)^(- 14586.50 t)$],
)
], caption: figure.caption(
position: top, 
[
Near-critical measured models and the exact critical solution.
]), 
kind: "quarto-float-tbl", 
supplement: "Table", 
)
<tbl-critical-transient>


#grid(
columns: (1fr, 1fr), gutter: 1em, rows: 1,
  rect(stroke: none, width: 100%)[
#figure([
#box(image("Målinger til svingningsprojektet/RCL kredsløbet/plots/21_transient_response_R130.pdf", width: 100.0%))
], caption: figure.caption(
position: bottom, 
[
Earlier measured transient response for nominal $R = 130 thin upright(Omega)$, with $R_(upright(m o d e l)) = 130 thin upright(Omega)$.
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-transient-r130>


],
  rect(stroke: none, width: 100%)[
#figure([
#box(image("Målinger til svingningsprojektet/RCL kredsløbet/plots/23_transient_response_R136_8.pdf", width: 100.0%))
], caption: figure.caption(
position: bottom, 
[
Measured transient response using measured and model resistance $R = 136.8 thin upright(Omega)$, $L = 4.7 thin upright(m H)$, and $C = 1 thin upright(mu F)$.
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-transient-r136>


],
)
=== Overdamped response
<overdamped-response>
For the measured overdamped transients, the two characteristic decay rates are taken directly from the table, while $A$ and $B$ are least-squares fits to the measured capacitor voltage after the input transition.

#figure([
#table(
  columns: (25%, 25%, 25%, 25%),
  align: (left,right,right,left,),
  table.header([$R$], [$alpha #h(0em)\(upright(s^(- 1))\)$], [$zeta$], [Theoretical $V_C\(t\)$],),
  table.hline(),
  [$150 thin upright(Omega)$], [$19893.62$], [$1.364$], [$0.316956 upright(e)^(- 6366.24 t) - 2.38457 upright(e)^(- 33421.00 t)$],
  [$200 thin upright(Omega)$], [$19148.94$], [$1.313$], [$0.312903 upright(e)^(- 6742.66 t) - 2.06320 upright(e)^(- 31555.22 t)$],
  [$1000 thin upright(Omega)$], [$109574.47$], [$7.512$], [$0.0132971 upright(e)^(- 975.21 t) + 1.91782 upright(e)^(- 218173.72 t)$],
)
], caption: figure.caption(
position: top, 
[
Overdamped models; each row uses the model resistance in parentheses.
]), 
kind: "quarto-float-tbl", 
supplement: "Table", 
)
<tbl-overdamped>


#grid(
columns: (1fr, 1fr, 1fr), gutter: 1em, rows: 1,
  rect(stroke: none, width: 100%)[
#figure([
#box(image("Målinger til svingningsprojektet/RCL kredsløbet/plots/17_transient_response_R1000.pdf", width: 100.0%))
], caption: figure.caption(
position: bottom, 
[
Measured transient response for nominal $R = 1000 thin upright(Omega)$, with $R_(upright(m o d e l)) = 1030 thin upright(Omega)$.
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-transient-r1000>


],
  rect(stroke: none, width: 100%)[
#figure([
#box(image("Målinger til svingningsprojektet/RCL kredsløbet/plots/18_transient_response_R150.pdf", width: 100.0%))
], caption: figure.caption(
position: bottom, 
[
Measured transient response for nominal $R = 150 thin upright(Omega)$, with $R_(upright(m o d e l)) = 187 thin upright(Omega)$.
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-transient-r150>


],
  rect(stroke: none, width: 100%)[
#figure([
#box(image("Målinger til svingningsprojektet/RCL kredsløbet/plots/19_transient_response_R200.pdf", width: 100.0%))
], caption: figure.caption(
position: bottom, 
[
Measured transient response for nominal $R = 200 thin upright(Omega)$, with $R_(upright(m o d e l)) = 180 thin upright(Omega)$.
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-transient-r200>


],
)
=== Forced-response frequency measurement
<forced-response-frequency-measurement>
For the value of the particular solution for the driven oscillation as described in the theory section #ref(<sec-forced-response>, supplement: [Section])

$ V_c\(t\)= frac(V_0, omega C Z) cos\(omega t + phi\)\, $

$ Z = sqrt(R^2 +\(omega L - frac(1, omega C)\)^2)\, $

$ phi = arctan (frac(omega L - frac(1, omega C), R)) . $

Here we calculate the theoretical values for Z and $phi$ at reconance frequency $omega_0$ for the different resistances used in the experiment:

#figure([
#table(
  columns: (20%, 20%, 20%, 20%, 20%),
  align: (left,left,right,right,left,),
  table.header([R], [$Omega_0$], [Z], [$phi$], [$V_c\(t\)$],),
  table.hline(),
  [$10 thin upright(Omega)$], [14586,5 rad/s], [10], [0], [$frac(V_0, omega_0 C 10) cos\(omega_0 t\)$],
)
], caption: figure.caption(
position: top, 
[
Theoretical values for the forced response.
]), 
kind: "quarto-float-tbl", 
supplement: "Table", 
)
<tbl-forced-response-theoretical>


For the driven oscillation, we made for our digilent measuring tool, a network analysis, where we measured the magnitude and phase response for the RCL circuit,

#figure([
#box(image("Målinger til svingningsprojektet/RCL kredsløbet/plots/10_bode_magnitude_R10_channel_comparison.pdf", width: 90.0%))
], caption: figure.caption(
position: bottom, 
[
Measured channel ratios and theoretical capacitor-voltage gain for $R = 10 thin upright(Omega)$, $L = 4.7 thin upright(m H)$, $C = 1 thin upright(mu F)$. The legend reports fit statistics for each ratio.
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-bode-r10>


#figure([
#box(image("Målinger til svingningsprojektet/RCL kredsløbet/plots/11_phase_response_R10_with_theory.pdf", width: 90.0%))
], caption: figure.caption(
position: bottom, 
[
Measured and theoretical phase response for $R = 10 thin upright(Omega)$, $L = 4.7 thin upright(m H)$, $C = 1 thin upright(mu F)$, using the analyzer's phase convention.
]), 
kind: "quarto-float-fig", 
supplement: "Figure", 
)
<fig-phase-r10>


#pagebreak()
= Analogier
<analogier>
Krav til den del af projektet der handler om analogier:

+ Undersøg og beskriv hvornår der kan siges at være analogi mellem to fysiske domæner.

== question 1
<question-1>
There is an analogy between two physical domains when there is a connection between their physical properties, so they can be described using the same mathematical model. A physical domain is an area of physics that deals with certain types of physical quantities. For example, mechanics is a domain where forces and motion are studied, while electricity is a domain where voltage, current and electric charge are studied. Even though two systems belong to different physical domains, they can still behave in a similar way. This does not mean that they work in exactly the same way, but that there can be some common connections between the physical quantities that describe them. To investigate whether there is an analogy between two systems, it is therefore necessary to look at how the different physical quantities affect each other and whether their mathematical descriptions have the same structure. An example is a mechanical oscillating system and an electrical circuit. In a mechanical system, a mass or a pendulum can be set into oscillation, while an electrical circuit can have oscillations in current and voltage. Even though the movements are different, both systems can have properties such as oscillations, damping and resonance. If the mathematical relationships between the physical quantities are similar, the systems can therefore be considered analogues. An analogy between two physical domains is useful because knowledge of one system can be used to better understand the other. If two systems can be described using the same mathematical model, the same calculation methods can, for example, be used to investigate their behaviour. This makes it possible to compare systems, even though they are based on different physical principles.

== question 2
<question-2>
=== Differences between the systems
<differences-between-the-systems>
The two systems studied in the project are a mechanical torsion pendulum and an electrical RLC circuit. Although both systems can produce oscillations, there are major differences in how they work physically. The torsion pendulum is a mechanical system where a metal disc rotates around a fixed axis. The disc is connected to two springs, which create a torque that tries to bring the disc back to its equilibrium position. When the disc is turned and released, it will start to rotate back and forth. The motion can be observed directly by measuring the angle of the disc over time. The RLC circuit, on the other hand, is an electrical system where the oscillations do not involve physical movement, but changes in electric charge, current and voltage. The capacitor stores energy in an electric field, while the coil stores energy in a magnetic field. Energy is transferred between these two components, which creates electrical oscillations. These oscillations cannot be seen directly, but can be studied by measuring the voltage and current in the circuit. Another difference is how the systems lose energy. In the torsion pendulum, energy is lost through friction and air resistance. In the RLC circuit, energy is mainly lost through the resistor, where electrical energy is converted into heat. The systems therefore lose energy in different physical ways, even though the result in both cases is damped oscillations.

=== Similarities between the systems
<similarities-between-the-systems>
Similarities between the systems Although the systems work differently, they have several important similarities. Both systems can have free and driven oscillations. In free oscillations, the system is first set in motion or given an initial input. After this, it is allowed to oscillate without any further external influence. In the torsion pendulum, this happens when the motor first sets the disc in motion and is then turned off. In the RLC circuit, free oscillations can occur when the capacitor is charged and then allowed to discharge through the coil and the resistor. In driven oscillations, both systems are affected by a periodic external force. In the torsion pendulum, this happens with the help of the motor, which affects the disc through the string. In the RLC circuit, this happens by applying an alternating voltage to the circuit. In both cases, it is possible to examine how the oscillations of the system depend on the frequency of the external input. Another important similarity is that both systems have damping. This means that the amplitude of the oscillations becomes smaller over time during free oscillations because the systems lose energy. If the systems are affected by a suitable frequency, resonance can also occur. In this case, the amplitude becomes especially large because the external frequency is close to the natural frequency of the system. Resonance can therefore be studied in both systems by changing the frequency of the external input and measuring how the system responds.

=== Comparison at component level
<comparison-at-component-level>
Comparison at component level It is also possible to compare the two systems at component level. Although the components work in different physical ways, several of them have similar functions in the systems. For example, the moment of inertia of the metal disc in the torsion pendulum has a similar role to the inductance of the coil in the RLC circuit. In the same way, the torsional stiffness of the springs can be compared to the capacitance of the capacitor, while the mechanical damping corresponds to the resistance in the circuit. The connection between the components can be seen in the table below, where the different components are compared based on their functions in the systems.

#figure([
#table(
  columns: (33.33%, 33.33%, 33.33%),
  align: (left,left,left,),
  table.header([Torsion pendulum], [RLC circuit], [Similarity in function],),
  table.hline(),
  [Moment of inertia of the metal disc], [Inductance of the coil], [Resists rapid changes in motion or current],
  [Torsional stiffness of the springs], [Capacitance of the capacitor], [Contributes to the oscillations and natural frequency of the system],
  [Mechanical damping], [Electrical resistance], [Causes energy loss and damping],
  [Angle of the disc], [Electric charge], [Describes the current state of the system],
  [Torque from the motors], [Applied voltage], [Provides the external input to the system],
)
], caption: figure.caption(
position: top, 
[
Your table caption
]), 
kind: "quarto-float-tbl", 
supplement: "Table", 
)
<tbl-your-label>


As shown in the table, there is a connection between the functions of the individual components. However, this does not mean that the components are physically the same. Instead, they have similar roles in the mathematical descriptions of the systems. For example, the metal disc and the coil store energy in different ways, but both resist rapid changes in the system. It is therefore possible to compare the analogy down to component level, since the individual components can be compared based on their functions and their place in the mathematical models.

== question 3
<question-3>
#block[
#set enum(numbering: "1.", start: 3)
+ Beskriv hvilken indflydelse de enkelte komponenters parametre har på de to systemer.
]

== question 4
<question-4>
#block[
#set enum(numbering: "1.", start: 4)
+ Redegør for om det i praksis er lige enkelt at forme en dæmpet 2. ordens svingning i de to systemer?
]

== question 5
<question-5>
#block[
#set enum(numbering: "1.", start: 5)
+ Sammenlign eksperimentelle data og teoretiske resultater - og redegør i detaljer for eventuelle fejlkilder, som ikke er medtaget i jeres matematiske modeller.
]

Mangler bare at gutterne bliver færdig med forsøgende, redegørelsen er lavet, den skal bare rettes.

One possible source of error in the experiment is that the two springs may not have had exactly the same tension and were not placed symmetrically on each side of the disc. This can affect the total restoring torque from the springs and therefore change the oscillation of the disc. If the springs do not apply the same force, the equilibrium position of the disc may shift, and the oscillations may become less symmetrical than expected in the theoretical model. Another possible source of error is that the string connecting the springs to the disc may have changed position or slipped slightly during the experiment. This can change the point where the force acts and the distance from the axis of rotation. Since torque depends on both the size of the force and this distance, even small changes can affect the force acting on the disc. This may especially affect the measurements of the period and amplitude of the oscillations. Another possible source of error is changes in the motor speed during the experiment. When investigating the driven oscillations, the frequency was changed by lowering the voltage supplied to the motor. However, the motor speed may not have changed evenly with the voltage. This may have caused uncertainty in the actual driving frequency. This can affect the determination of the resonance frequency, since the measured amplitude depends on the relationship between the driving frequency of the motor and the natural frequency of the pendulum. Finally, there may be some uncertainty in the measurements from the rotation sensor. The sensor measures the angle of the disc as a function of time, but the measurements have limited accuracy and may be affected by friction in the sensor's axis. This friction can cause additional damping of the oscillations, which may not be fully included in the theoretical model. Overall, these sources of error may cause differences between the experimental measurements and the theoretical results.

One possible source of error in the RLC circuit experiment is the internal resistance of the coil. An ideal coil is often assumed to only have inductance, but a real coil consists of a wire with a certain electrical resistance. This resistance adds to the total resistance of the circuit and therefore also increases the damping of the oscillations. If the internal resistance of the coil is not included in the theoretical model, the actual damping will be greater than the calculated damping. It can also affect the resonance of the circuit and cause a difference between the measured and calculated response. This means that the total resistance of the circuit does not only come from the separate resistor connected to the circuit. Another possible source of error is that the actual components may have slightly different values from the ones given. Resistors, capacitors and coils all have a certain tolerance, which means that their actual values may be slightly different from the values used in the calculations. Since the resonance frequency depends on both inductance and capacitance, even small differences in these values can cause the measured resonance frequency to differ from the theoretical value. There may also be small amounts of electrical noise or measurement errors from the measuring equipment and the connections in the circuit. These factors can affect the measured voltage signals and make it more difficult to determine the amplitude and phase accurately. It is therefore important to remember that the theoretical model describes an ideal RLC circuit, while the real circuit is also affected by the actual properties of the components and the limitations of the measuring equipment.

== question 6
<question-6>
#block[
#set enum(numbering: "1.", start: 6)
+ Undersøg og beskriv overordnet hvad begrebet "analogi" i fysikkens verden kan anvendes til.
]

#pagebreak()
= konklusion
<konklusion>
#pagebreak()
= References
<references>
#block[
#block[
Author(s). n.d. "Transient Analysis." Chap. 4 in #emph[Electrical Engineering].

] <ref-electrical_engineering_transient>
#block[
Halliday, David, Robert Resnick, and Jearl Walker. n.d. "Damped Oscillations in an RLC Circuit." 31.2 in #emph[Principles of Physics]. Wiley.

] <ref-halliday_damped_rlc>
#block[
Physics Bootcamp. n.d. "Damping by Resistance." Accessed November 13, 2026. #link("https://www.physicsbootcamp.org/Damping-by-Resistance").

] <ref-physicsbootcamp_damping_resistance>
#block[
Storr, Wayne. n.d. "Series RLC Circuit Analysis." Electronics Tutorials. Accessed November 4, 2026. #link("https://www.electronics-tutorials.ws/accircuits/series-circuit.html").

] <ref-storr_series_rlc>
#block[
Trench, William F. n.d. "6.3: The RLC Circuit." Elementary Differential Equations with Boundary Value Problems, Mathematics LibreTexts. Accessed November 4, 2026. #link("https://math.libretexts.org/Bookshelves/Differential_Equations/Elementary_Differential_Equations_with_Boundary_Value_Problems_(Trench)/06:_Applications_of_Linear_Second_Order_Equations/6.03:_The_RLC_Circuit").

] <ref-trench_rlc_circuit>
#block[
Wikipedia contributors. 2026. "Harmonic Oscillator." #link("https://en.wikipedia.org/wiki/Harmonic_oscillator").

] <ref-wikipedia_harmonic_oscillator>
#block[
Zenin, Vladimir. 2026. #emph[Supervisor].

] <ref-teacher_lecture>
] <refs>



