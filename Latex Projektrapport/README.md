# Typst report projects

The report is authored in `main.typ`; the separate midterm presentation is
in `Presentation_Mitvejsevaluering/presentation.typ`. Both documents retain
the source text and figures from the former LaTeX projects.

Build the report from this folder:

```sh
typst compile --root .. main.typ main.pdf
```

Build the presentation from `Presentation_Mitvejsevaluering/`:

```sh
typst compile --root ../.. presentation.typ presentation.pdf
```

The report uses the images in `Figurer/`, the group-contract signature image
in the repository root, and the RLC plots in the sibling measurement folder.
The appendix's MATLAB listings are included in `main.typ`.
