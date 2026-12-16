# Named and unnamed components in MyST

By name, as `calkit.yaml` declares it:
the fit's slope is {ckvalue}`fit-slope .3f`,
its intercept {ckvalue}`fit-intercept .3f`,
and $R^2 =$ {ckvalue}`r2 .3f`,
from {ckvalue}`n-points ,d` points.

By result name and key:
the RMS error is {ckvalue}`fit-results rmse .2f`.

By path and key:
the RMS error is {ckvalue}`results/fit.json rmse .2f`,
and the slope {ckvalue}`results/fit.json fit.slope .3f`.

:::{ckfigure} fit
:label: fig-fit
By name.
:::

:::{ckfigure} figures/sine.png
:label: fig-sine
By path.
:::

:::{cktable} calibration
:label: tbl-calibration
By name.
:::

:::{cktable} data/calibration.csv
:label: tbl-calibration-path
By path.
:::
