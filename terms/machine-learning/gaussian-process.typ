= Gaussian Process

Let's consider #link("linear-basis-function-models.html")[Linear Basis Function Models] again:

$ y(bold(x), bold(w)) = bold(w)^T Phi(bold(x)) . $

Like in #link("bayesian-linear-regression.html")[Bayesian Linear Regression], we will define a prior distribution over $bold(w)$:

$ p(bold(w) | alpha) = cal(N) (bold(w) | bold(0), alpha^(-1) bold(I)) . $

Let's denote all function values $y(x_1), dots, y(x_N)$ as $bold(y)$, which is now given by:

$ bold(y) = bold(Phi) bold(w) , $

where $bold(Phi)$ is the *design matrix* with elements $bold(Phi)_(n k) = Phi_k (x_n)$ and shape $N times M$, where $M$ is the number of parameters in $bold(w)$.
The rows of the design matrix corresponds to all results of the basis functions $Phi_1, dots, Phi_N$ for a single $x_n$.
Check that both formulas for $bold(y)$ are equivalent.

Note that $bold(y)$ has the shape $N times 1$, where each entry is a linear combination of Gaussians ($bold(w)$ is distributed according to a multivariate Gaussian, which means
that every parameter is distributed to a univariate Gaussian. The matrix multiplication is a linear combination of scalars from the design matrix with those Gaussian-distributed
entries of $bold(w)$). Hence, $bold(y)$ is distributed according to a multivariate Gaussian.

By definition, $bb(E) [bold(w)] = bold(0)$. Thus:

$ bb(E) [bold(y)] = bold(Phi) bb(E) [bold(w)] = bold(0) $

and

$ "cov"(bold(y)) = E[(bold(y) - E[bold(y)])(bold(y) - E[bold(y)])^T] $

$ = E[bold(y) bold(y)^T] - E[bold(y)] E[bold(y)]^T $

$ E[bold(y)] = bold(0) $

$ "therefore" quad "cov"(bold(y)) = E[bold(y) bold(y)^T] $

$ "cov"(bold(y)) = E[bold(y) bold(y)^T] $
$ = bold(Phi) E[bold(w) bold(w)^T] bold(Phi)^T $
$ = bold(Phi) "cov"(bold(w)) bold(Phi)^T $
$ = 1/alpha bold(Phi) bold(Phi)^T $
$ = bold(K) . $

See #link("../probability/covariance.html")[Covariance].

Given any two values of $bold(x)$,

$ bb(E) [bold(y)] = 0 arrow.r.double bb(E)[y(x_n)] = bb(E)[y(x_m)] = 0 $

$ "cov"(y(x_n), y(x_m)) = k(x_n, x_m)  $

$ "cov"(y(x_n), y(x_m)) = bb(E)[(y(x_n) - bb(E)[y(x_n)]) (y(x_m) - bb(E)[y(x_m)])] $

$ = bb(E)[y(x_n) y(x_m)] $

$ bb(E)[y(x_n) y(x_m)] = k(x_n, x_m) . $

== Gaussian Process for Regression

The target values $t_n$ are usually noisy. Let's say that noise is given by

$ t_n = y_n + epsilon_n . $

We will use a certainty distribution for the target values $bold(t)$:

$ p(bold(t) | bold(y)) = cal(N) (bold(t) | bold(y), beta^(-1) bold(I)_N) . $

As we previously derived, the marginal distribution $p(bold(y))$ is given by

$ p(bold(y)) = cal(N) (bold(y) | bold(0), bold(K)) , $

where $bold(K)$ is the *kernel gram matrix*, which corresponds to the covariance matrix. $p(bold(y))$ is a $N$-dimensional Gaussian, where $N$ is the number of elements in $bold(y)$.

We can get the marginal distribution $p(bold(t))$ using some #link("../probability/marginal-and-conditional-gaussians.html")[Marginal and Conditional Gaussians] magic:

$ p(bold(t)) = integral p(bold(t) | bold(y)) p(bold(y)) dif bold(y) = cal(N) (bold(t) | bold(0), bold(C)) , $

where the covariance matrix $bold(C)$ has the elements

$ C_(n m) = "cov"(t_n, t_m) = k(x_n, x_m) + beta^(-1) delta_(n m) , $

where (see #link("../probability/covariance.html")[Covariance, "More Useful Formulas"])

$ "cov"(t_n, t_m) = "cov"(y(x_n) + epsilon_n, y(x_m) + epsilon_m) $
$ = "cov"(y(x_n), y(x_m)) + "cov"(epsilon_n, epsilon_m) $

(the covariance of $y_i$ and $epsilon_i$ is zero as they are independent)

$ = k(x_n, x_m) + beta^(-1) delta_(n m) $

(the covariance of $epsilon_n$ and $epsilon_m$ is only zero when $n eq.not m$ as the noise terms are independent).

When observing a new input $x_*$, we want the predictive distribution
for its target $t_*$, given the training inputs $bold(x)$ and targets
$bold(t)$.

We first write the joint distribution of the $N$ observed targets and
the new target. To distinguish the new scalar target from the full
vector, let $bold(t)_(N+1) = (t_1, dots, t_N, t_*)^T$:

$ p(bold(t)_(N+1) | bold(x), x_*, beta)
  = cal(N)(bold(t)_(N+1) | bold(0), bold(C)_(N+1)) . $

The covariance matrix has the block form

$ bold(C)_(N+1) = mat(bold(C)_N & quad bold(k); bold(k)^T & quad c) , $

where $bold(C)_N$ is the covariance matrix of the observed targets.
The vector $bold(k)$ contains the covariances between the new target
and each observed target:

$ k_n = "Cov"(t_n, t_*) = k(x_n, x_*) , $

and the variance of the new target is

$ c = "Var"(t_*) = k(x_*, x_*) + beta^(-1) . $

The extra $beta^(-1)$ is the variance of the observation noise. The
cross-covariances have no noise term because the noise covariance of two different noise terms $epsilon_n$ and $epsilon_m$ is zero (see above).

Conditioning this joint Gaussian on the observed targets gives the
predictive distribution (scary #link("../probability/marginal-and-conditional-gaussians.html")[Marginal and Conditional Gaussians] again):

$ p(t_* | x_*, bold(x), bold(t), beta)
  = cal(N)(t_* | m(x_*), sigma^2(x_*)) y $

with

$ m(x_*) = bold(k)^T bold(C)_N^(-1) bold(t) , $

$ sigma^2(x_*) = c - bold(k)^T bold(C)_N^(-1) bold(k) . $

If instead we want to predict the function value $y(x_*)$, rather
than a noisy target $t_*$, use $c = k(x_*, x_*)$ and leave out the
observation-noise variance $beta^(-1)$.

The blue curve shows the underlying function, while the red curve shows the GP’s predictive mean. The red shaded band spans two standard deviations around the mean,
showing the model’s uncertainty; it narrows as more observations are added.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/gaussian-processes/posterior.html",
    title: "Gaussian process posterior",
    style: "width: 100%; height: 480px; border: 1px solid #ddd; border-radius: 8px;",
))
