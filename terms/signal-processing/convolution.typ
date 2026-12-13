= Convolution

A convolution is an operation where one function is shifted across another function.

$f$ usually stays in place while $g$ moves across the $x$-axis. At each $t$, the integral of their product is calculated from $-∞$ to $+∞$.

$ (f * g)(t) := integral_(-oo)^(+oo) f(tau) g(t - tau) dif tau . $

The order doesn't matter; $(f * g)(t) = (g * f)(t)$.

The convolution of two boxes is a triangle shape:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/convolution/box.html",
    title: "Convolution of two boxes",
    style: "width: 100%; height: 720px; border: 1px solid #ddd; border-radius: 8px;",
))

If the boxes are not the same size, then the result is this wedge shape:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/convolution/box-wide.html",
    title: "Convolution of two boxes",
    style: "width: 100%; height: 720px; border: 1px solid #ddd; border-radius: 8px;",
))

When two boxes of equal size are convolved to a triangle and then that triangle is convolved with another box, the results is a Gaussian-like shape:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/convolution/three-boxes.html",
    title: "Convolution of three boxes",
    style: "width: 100%; height: 720px; border: 1px solid #ddd; border-radius: 8px;",
))

The more this process is repeated, the closer the result gets to a normal distribution! This is the #link("../probability/central-limit-theorem.html")[central limit theorem] in action.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/convolution/ten-boxes.html",
    title: "Convolution of ten boxes",
    style: "width: 100%; height: 720px; border: 1px solid #ddd; border-radius: 8px;",
))

Note: we have to rescale the x-axis such that the standard deviation stays 1.

Actually, if any function is iteratively convolved with itself, it will approach a bell curve. A box filter just starts looking like a bell curve sooner.

In the above examples (and in many other applications), a box filter ($g$) can be used to filter a function $f$. This is equivalent to taking a moving average of $f$.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/convolution/filtering-box.html",
    title: "Filtering an arbitrary function with a box",
    style: "width: 100%; height: 720px; border: 1px solid #ddd; border-radius: 8px;",
))

The interpretation of this result is that the normal distribution is somehow the "smoothest possible function".

== Further Resources

- #link("https://www.youtube.com/watch?v=IaSGqQa5O-M")[Convolutions | Why X+Y in probability is such as beautiful mess]
