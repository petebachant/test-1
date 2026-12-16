#import "calkit.typ": ckvalue, ckfigure, cktable

#set document(title: "Fitting a line to noisy data")
#set page(paper: "us-letter", margin: 1in, numbering: "1")
#set text(font: "New Computer Modern", size: 11pt)
#set par(justify: true)
#set heading(numbering: "1.")
#show figure.caption: set text(size: 9pt)

#align(center)[
  #text(17pt, weight: "bold")[Fitting a line to noisy data]
  #v(0.5em)
  Pete Bachant
]

= Introduction

// COMMENT id=f4071a28
//   highlight={text: "comes from those stages' outputs, so it changes whenthey do. Most are shown by the names calkit.yaml gives"}
//   Pete Bachant <petebachant@gmail.com> (2026-12-16 16:51):
//     Yeah
The `simulate` stage draws
#ckvalue("n-points", format: ",d") points from a line with a
slope of #ckvalue("data/params.json", "slope", format: ".1f") and an
intercept of #ckvalue("data/params.json", "intercept", format: ".1f"),
adding Gaussian noise with a standard deviation of
#ckvalue("noise", format: ".1f").
The `fit` stage then recovers the line by least squares.
Every number in this document comes from those stages' outputs,
so it changes when they do.
Most are shown by the names `calkit.yaml` gives them, e.g.,
`#ckvalue("fit-slope")`, and the rest by their file and key, e.g.,
`#ckvalue("results/fit.json", "rmse")`, or a result's name and a key,
e.g., `#ckvalue("fit-results", "rmse")`.

= Results

Fitting all #ckvalue("results/fit.json", "n_samples", format: ",d")
samples gives a slope of
#ckvalue("fit-slope", format: ".3f") and an intercept
of #ckvalue("fit-intercept", format: ".3f"),
with $R^2 = #ckvalue("r2", format: ".3f")$ and an RMS
error of #ckvalue("fit-results", "rmse", format: ".2f"),
close to the noise put in.
@fig-fit shows the fit over the data.

#ckfigure(
  "fit",
  caption: [The simulated data and the least-squares fit.],
  width: 70%,
) <fig-fit>

The sensors' calibration offsets, in @tbl-calibration,
are applied before fitting.

#cktable(
  "calibration",
  caption: [Calibration offset for each sensor.],
) <tbl-calibration>

= A notebook's figure

Figures from notebooks work the same way.
@fig-sine comes from the Julia notebook's stage.

#ckfigure(
  "figures/sine.png",
  caption: [A sine wave, from `notebook-julia.ipynb`.],
  width: 60%,
) <fig-sine>
