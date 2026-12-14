# Report projects

This folder contains three separate document projects:

- **LaTeX report:** `main.tex` is the report entry point. `appendix.tex` is a separate appendix document with its own table of contents. Their chapters, front matter, figures, and bibliography are in `kapitler/`, `frontmatter/`, `bilag/`, `Figurer/`, and `references.bib`.
- **Typst report:** `Typst Projektrapport/main.typ` mirrors the current LaTeX report content, with split sources and its own bibliography.
- **Presentation:** `Presentation_Mitvejsevaluering/presentation.tex` is a separate presentation project.

Run `latexmk -pdf main.tex` from this folder to build the report PDF at `build/Harmonic Oscillations - First-Semester Project Report.pdf`. Run `latexmk -pdf appendix.tex` to build the appendix PDF at `build/appendix.pdf`. Auxiliary files are kept in `build/`. Run `latexmk -pdf presentation.tex` from `Presentation_Mitvejsevaluering/` to build the presentation. For Typst, run `typst compile --root ../.. main.typ build/main.pdf` from `Typst Projektrapport/`; the wider root is needed because the report shares figures and plots outside that subfolder.

`archive/` holds superseded source drafts and legacy build artifacts; it is not part of the current LaTeX build. RCL measurement files and plotting code are organized in the sibling `Målinger til svingningsprojektet/RCL kredsløbet/` folder: raw data is in `data/`, MATLAB/Python scripts are in `scripts/`, figure files are in `figures/`, and exported PDFs are in `plots/`. The LaTeX and Typst reports reference graphs from `plots/`.
