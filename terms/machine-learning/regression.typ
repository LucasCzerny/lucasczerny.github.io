= Regression

Given continuous input data $bold(x) = (x_1, ..., x_N)$ and continous target values $bold(t) = (t_1, ..., t_N)$, we would like to find a good interpolating of
the training data (but without #link("overfitting.html")[overfitting] that shit).

Many real world observations follow an underlying pattern/function.

Due to imprecise measuring equipment, noise is often introduced, like in the following example:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/regression/training-data.html",
    title: "Training data",
    style: "width: 100%; height: 420px; border: 1px solid #ddd; border-radius: 8px;",
))

The ten observations are noisy samples of $sin(2 pi x)$. The green curve is the true function; the model only sees the blue points.

Say you have a *linear model* with a fixed number of parameters $bold(w) = (w_0, ..., w_M)$:

$ y(x, bold(w)) = w_0 + w_1 x + w_2 x^2 + dots + w_M x^M = sum_(j=0)^M w_j x^j . $

Note that, even though $y$ is not linear with respect to the training data $bold(x)$, it is linear with respect to the model weights $bold(w)$.

You need to define some error function, such as the mean squared error:

$ E(bold(w)) = 1/2 sum_(n=1)^N {y(x_n, bold(w)) - t_n}^2 . $

If that error were reduced to $0$, then $y$ would pass exactly through the training data, and our model would be #link("overfitting.html")[overfitted].
With such a simple model, the error function can be minimized by hand, and the optimal weights $bold(w)^*$ can be found.
For different choices of $M$, the following models are evaluated:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/regression/polynomial-fits.html",
    title: "Polynomial fits",
    style: "width: 100%; height: 560px; border: 1px solid #ddd; border-radius: 8px;",
))

For more complex problems, use one of the following regression methods:
- #link("maximum-likelihood.html")[Maximum Likelihood]
- #link("epsilon-svr.html")[#sym.epsilon Support Vector Regression]

== Further Reading

- link("https://www.microsoft.com/en-us/research/wp-content/uploads/2006/01/Bishop-Pattern-Recognition-and-Machine-Learning-2006.pdf")[Bishop 1.1]
