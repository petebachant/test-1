// COMMENT id=d69681c6 resolved=true
//   Pete Bachant <petebachant@gmail.com> (2026-12-17 01:21):
//     Where does this go?
#import "calkit.typ": ckvalue, ckfigure, cktable

#set page(width: 24in, height: 36in, margin: 1in)
#set text(size: 28pt)

// COMMENT id=da89478f
//   Pete Bachant <petebachant@gmail.com> (2026-12-17 16:41):
//     sup
#align(center, text(72pt, weight: "bold")[Fitting a line to noisy data])
#v(1em)

#columns(2, gutter: 1in)[
  = Method
  #ckvalue("n-points", format: ",d") points with noise of
  #ckvalue("noise", format: ".1f"), fit by least squares.

  #cktable("calibration", caption: [Calibration offsets.])

  #colbreak()

  = Result
  Slope #ckvalue("fit-slope", format: ".3f") by name, and
  #ckvalue("results/fit.json", "fit.slope", format: ".3f") by path;
  $R^2 = #ckvalue("r2", format: ".3f")$; RMS error
  #ckvalue("fit-results", "rmse", format: ".2f") by result name.

  #ckfigure("fit", caption: [The fit.], width: 100%)
]
