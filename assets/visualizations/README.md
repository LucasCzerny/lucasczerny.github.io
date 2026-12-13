# Visualizations

Each term gets its own folder, named after the term slug:

```
assets/visualizations/
  shared/
    viz.css
    viz.js
  convolution/
    box.html
    box-wide.html
    three-boxes.html
    ten-boxes.html
    filtering-box.html
    convolution.svg        # original reference image
  bayes-theorem/
    probability-tree.html
    probability-tree-flipped.html
    probability-tree-diagram.webp
  laplacian-pyramid/
    pyramid.html
    laplacian-pyramid.jpg
  frequency-spectrum/
    natural-vs-rendered.html
    box-fourier.html
    mandrill.png
    rendered.png
    natural-vs-rendered-image-spectrum.png
    box-fourier-transform.webp
  fourier-transform/
    winding.html
    sampling-center-of-mass.html
  complex-number-rotation/
    rotation.html
  common-fourier-transforms/
    pairs.html
  sampling-and-reconstruction/
    sampling.html
    sampling-that-bish.png
  covariance/
    covariance.html
  gaussian-distribution/
    gaussian-1d.html
    gaussian-2d.html
    gaussian-slice.html
  regression/
    training-data.html
    polynomial-fits.html
  maximum-likelihood/
    conditional.html
  linear-basis-function-models/
    polynomial.html
  bayesian-linear-regression/
    sequential-learning.html
    predictive-uncertainty.html
  gaussian-processes/
    posterior.html
  maximum-margin-classifiers/
    separating.html
    epsilon-tube.html
```

## Adding a new visualization

1. Create `assets/visualizations/<term-slug>/`.
2. Put the graph HTML there. Name it after what it shows, not the term name.
3. Link the shared assets with `../shared/viz.css` and `../shared/viz.js`.
4. Put a copy of the original reference image next to the graph if one exists.
5. Embed it from the term source with:

```typst
#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/<term-slug>/<graph>.html",
    title: "Short descriptive title",
    style: "width: 100%; height: 560px; border: 1px solid #ddd; border-radius: 8px;",
))
```

The shared stylesheet gives every graph the site palette, light/dark support, flat colors, and common chart classes. The shared script supplies `Viz.makePlot`, `Viz.buildAxes`, `Viz.boxPath`, `Viz.pathFromPoints`, and small helpers.

Do not add gradients. Prefer static or user-started interaction; do not autoplay animations.
