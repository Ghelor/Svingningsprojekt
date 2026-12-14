# RCL measurement files

- `data/` contains the CSV measurements and native `.dwf3work` measurement sessions.
- `scripts/` contains the MATLAB analysis scripts and a Python plotting script.
- `plots/` contains exported PDFs used by the LaTeX and Typst reports.

Transient model decay rates, damped frequencies, and overdamped roots are
calculated from the resistance recorded for each measurement, using
\(L=4.7\,\mathrm{mH}\) and \(C=1\,\mathrm{\mu F}\). The coefficients \(A\) and
\(B\) are fitted by least squares to the selected measured transient.
- `figures/` contains MATLAB figure files.

## Recommended report workflow

Run `scripts/Matlabscript.m` in MATLAB to generate the report figures. It is the
entry point for the transient, network-analyzer, and forced-response sections;
transient plots use the shared `generateTransientResponseFigures.m` helper.
Paths are resolved relative to the scripts, and the exported PDFs are written
to `plots/`. The 136.8 Ohm CSV is read from `data/` when present, otherwise
from the OneDrive measurement folder.

The script generates grouped transient-response PDFs for the underdamped,
near-critical, and overdamped regimes, the network-analyzer comparison
plots 06 and 12–14, the forced-response plots 10, 11, 15, and 16, and the
measurement plots. The three R = 10 Ohm sweep plots overlay the nominal
time-domain capacitor response driven by the measured input and are saved with
the suffix `_with_theory.pdf`. The other measurement plots include
`01_measured_sweep_signals_R10.pdf` and the network-analyzer measurement plot
without a theoretical overlay. Each grouped transient PDF overlays all
measured capacitor-voltage traces and theoretical fits for that damping regime
on the same axes. Colors distinguish resistances, solid lines show measured
data, dashed lines show fits, and the legend reports fit statistics. The
forced-response plots use the channel marked `Relative: yes` directly as
the measured transfer ratio. The R = 10 Ohm plot compares this with the
capacitor-output particular solution. The measurement labelled R = 1000 Ohm
uses the analytical inductor-output transfer function because the measured
channel is the voltage across the inductor. Its nominal-resistance curve is
shown alongside a diagnostic fit that adjusts the effective resistance for
the magnitude response; this fitted value is not treated as the physical
resistance. The selected CSV marks Channel 1 as relative and Channel 2 as
absolute, while similarly named exports may reverse those flags. The CSVs do
not identify whether absolute magnitudes are peak or RMS, so no peak/RMS
conversion is applied. The PDF names and
`plots/` paths match the references in the LaTeX and Typst reports.

The component scripts can still be run on their own for inspection or
one-off analyses:

- `Plot_RCL_Transient_Theory.m` generates the grouped measured
  transient-response PDFs.
- `Plot_RCL_NetworkAnalyzer_Theory.m` generates supplementary network-analyzer
  comparisons for R = 10 and 0 Ohm.
- `Plot_RCL_Forced_Response.m` generates the R = 10 Ohm capacitor-response
  plots and the R = 1000 Ohm-labelled measurement's analytical
  inductor-output plots. It uses the measured resistance and reports the
  model-versus-measurement statistics without optimizing a fit parameter.
- `Plot_all_RCL_CSV.m` plots all CSV measurements and overlays a theoretical
  response when the circuit values can be identified from the filename.
- `Plot_all_RCL_CSV_Without_Theory.m` plots all CSV measurements without theory.
- `Plot_Selected_RCL_CSV_Without_Theory.m` plots a selected subset without theory.
- `Plot_critical_damping_136_8Ohm.m` regenerates the grouped near-critical
  transient-response PDF.
- `Grafer for målinger men nu i python.py` contains a Python version of the
  exploratory R = 10 Ohm plots.
