# RLC measurement files

- `data/` contains the CSV measurements and native `.dwf3work` measurement sessions.
- `scripts/` contains the MATLAB analysis scripts and a Python plotting script.
- `plots/` contains exported PDFs used by the LaTeX and Typst reports.

Transient model decay rates, damped frequencies, and overdamped roots are
specified directly from the report tables; they are not recalculated from the
displayed model resistance. The coefficients \(A\) and \(B\) are fitted by
least squares to the selected measured transient.
- `figures/` contains MATLAB figure files.

## Recommended report workflow

Run `scripts/Matlabscript.m` in MATLAB to generate the report figures. It is a
self-contained entry point with clearly separated transient, network-analyzer,
and forced-response sections; it does not depend on the other plotting scripts.
Paths are resolved relative to the script, and the exported PDFs are written to
`plots/`. The 136.8 Ohm CSV is read from `data/` when present, otherwise from
the OneDrive measurement folder.

The script generates transient plots 17–23, the network-analyzer comparison
plots 06 and 12–14, the forced-response plots 10, 11, and 15, and the four
measurement plots `01_measured_sweep_signals_R10.pdf` and the three
`*_without_theory.pdf` plots for the R = 10 and 1000 Ohm sweeps. Transient
plots show the measured input, measured capacitor voltage, and theoretical
model together, with fit details below the graph. The forced-response plots
plot the channel marked `Relative: yes` in each CSV as exported, rather than
dividing the two channel magnitudes again. They compare that relative magnitude
with the theoretical capacitor-voltage transfer magnitude and report
comparison statistics. The CSVs do not identify whether magnitudes are peak
or RMS or which probe was across the capacitor, so no peak/RMS conversion is
applied and the overlays are diagnostic. The PDF names and `plots/` paths
match the references in the LaTeX and Typst reports.

The component scripts can still be run on their own for inspection or
one-off analyses:

- `Plot_RCL_Transient_Theory.m` generates the measured transient-response fits.
- `Plot_RCL_NetworkAnalyzer_Theory.m` generates supplementary network-analyzer
  comparisons for R = 10 and 0 Ohm.
- `Plot_RCL_Forced_Response.m` generates the forced-response magnitude plots
  for R = 10 and 1000 Ohm, plus the R = 10 Ohm phase plot and fit statistics.
- `Plot_all_RCL_CSV.m` plots all CSV measurements and overlays a theoretical
  response when the circuit values can be identified from the filename.
- `Plot_all_RCL_CSV_Without_Theory.m` plots all CSV measurements without theory.
- `Plot_Selected_RCL_CSV_Without_Theory.m` plots a selected subset without theory.
- `Plot_critical_damping_136_8Ohm.m` independently regenerates the near-critical
  136.8 Ohm transient plot.
- `Grafer for målinger men nu i python.py` contains a Python version of the
  exploratory R = 10 Ohm plots.
