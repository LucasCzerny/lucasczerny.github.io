= Bayesian Linear Regression

In #link("maximum-likelihood.html")[MAP], we defined a distribution
$p(bold(w) | alpha)$ for the weights, but still ended up calculaing
$bold(w)_"MAP"$, which is a single point.
Bayesian linear regression takes this idea further.

Let's define the prior of the weights as a normal distribution

$ p(bold(w) | alpha)
  = cal(N) (bold(w) | bold(m)_0, bold(S)_0) , $

where $bold(m)_0$ is the mean and $bold(S)_0$ are the covariances.

Next, we are interested in calculating the posterior

$ p(bold(w) | bold(t), bold(x), alpha, beta)
  = cal(N) (bold(w) | bold(m)_N, bold(S)_N) , $

so that we do inference based on the target values. Note that the
conditioning on $beta$ is often omitted for simplicity (but not in this
note 😉).

As the #link("../probability/marginal-and-conditional-gaussians.html")[Marginal and Conditional Gaussians] note shows, this can be calculated rather easily, because both
$p(bold(w) | alpha)$ and
$p(bold(t) | bold(x), alpha, beta)$ are Gaussian:

$ bold(m)_N = bold(S)_N (
  bold(S)_0^(-1) bold(m)_0 + beta bold(Phi)^T bold(t)
) $

$ bold(S)_N^(-1) =
  bold(S)_0^(-1) + beta bold(Phi)^T bold(Phi) $

Remember that in MAP, $bold(w)$ was calculated as:

$ bold(w)_"MAP" = arg max_(bold(w))
  p(bold(w) | bold(t), bold(x), alpha, beta) . $

Since we know the mean of
$p(bold(w) | bold(t), bold(x), alpha, beta)$, the $arg max$ is easy to
calculate: it is just the mean.

Let's motivate why it may be useful to have a certainty distribution for
$bold(w)$ instead of a point estimate.
Consider a simple straight line fitting example of the form
$y(x, bold(w)) = w_0 + w_1 * x$.
Our data set includes observations $x_1, dots, x_n$ with target values
$bold(t)$.

In the figure below:
- The left column shows the distribution
  $p(t_n | x_n, bold(w), beta)$, i.e. the likelihood of the new point,
  given our current weights.
- The middle column shows the posterior over all data observed _so far_:
  $p(bold(w) | bold(x)_(1:N), bold(t)_(1:N), alpha, beta)$.
- The right column shows all data points $x_n$ and which lines, with the
  current weights $bold(w)$, are predicted.

Any time we make a new observation, the center column posterior is
updated by multiplying the previous posterior with the current
likelihood (the entry above with the entry on the left).
The previous posterior is

$ p(bold(w) | bold(x)_(1:N-1), bold(t)_(1:N-1), alpha, beta) . $

$bold(w)$ is _conditioned_ on the previous training data. To simplify notation,
say $cal(D)_(N)$ are the first $N$ entries of the training data. So, the
previous posterior becomes

$ p(bold(w) | cal(D)_(N-1), alpha, beta) . $

The new posterior now adds the new observations $x_n, t_n$:

$ p(bold(w) | x_n, t_n, cal(D)_(N-1), alpha, beta) . $

Using #link("../probability/bayes-theorem.html")[conditional probability] (see "Conditional probability" under "More Useful Formulas"), we obtain:

$ p(bold(w) | x_n, t_n, cal(D)_(N-1), alpha, beta)
  = frac(
    p(bold(w), x_n, t_n | cal(D)_(N-1), alpha, beta),
    p(x_n, t_n | cal(D)_(N-1), alpha, beta)
  ) . $

Factor the numerator using the chain rule:

$ p(bold(w) | x_n, t_n, cal(D)_(N-1), alpha, beta)
= frac(
  p(bold(w) | cal(D)_(N-1), alpha, beta)
  p(x_n, t_n | bold(w), cal(D)_(N-1), alpha, beta),
  p(x_n, t_n | cal(D)_(N-1), alpha, beta)
) . $

Because $x_n$ is fixed, it can be treated as context and just move it to the right side.

$ p(bold(w) | x_n, t_n, cal(D)_(N-1), alpha, beta)
= frac(
  p(t_n | x_n, bold(w), beta)
  p(bold(w) | cal(D)_(N-1), alpha, beta),
  p(t_n | x_n, cal(D)_(N-1), alpha, beta)
) . $

The denominator is a normalizing constant: it does not depend on
$bold(w)$; it just ensures that the posterior integrates to $1$.
Therefore, we can ignore it:

$ p(bold(w) | x_n, t_n, cal(D)_(N-1), alpha, beta)
prop
p(t_n | x_n, bold(w), beta)
p(bold(w) | cal(D)_(N-1), alpha, beta) . $

The new posterior is therefore proportional to the product of the
likelihood (the entry to the left) and the previous posterior (the entry
above).
Let's walk through the example:

+ At the start, we have made no observations, so the left column is empty,
  the middle column posterior is actually just the prior
  $p(bold(w) | alpha)$, which resembles a Gaussian, and the predictions
  on the right are completely random.
+ After the first observation was made, we want to update $bold(w)$. The
  left column now shows the likelihood of observing our given $t_n$ given
  every possible combination of $w_0$ and $w_1$. The center column is now
  the posterior
  $p(bold(w) | x_1, t_1, alpha, beta)$. By choosing $bold(w)$ at the
  mean of that posterior, we receive the observations on the right.
+ In the following two steps, this process is repeated: the likelihood
  function always gives a range of possible $bold(w)$ values. Combined
  with the previous posterior, our current posterior converges to a
  $bold(w)$ value.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/bayesian-linear-regression/sequential-learning.html",
    title: "Sequential Bayesian learning",
    style: "width: 100%; height: 740px; border: 1px solid #ddd; border-radius: 8px;",
))

== Predictions

Predicting the certainty distribution for a new $t_*$ from a new observation $x_*$, can be done by marginalizing out the weights $bold(w)$:

$ p(t_* | x_*, bold(t), bold(x), alpha, beta) = integral p(t_* | x_*, bold(w), beta) p(bold(w) | bold(t), bold(x), alpha, beta) dif bold(w) . $

Both distributions on the right hand side are Gaussians and have already
been described. They can be evaluated with complex and scary multivariate
Gaussian formulas.

In the plots below, the green curve is the true function, the red curve is drawn through the mean of all distributions $p(t | ...)$,
and the red band is roughly two standard deviations of the distribution $p(t | ...)$ wide.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/bayesian-linear-regression/predictive-uncertainty.html",
    title: "Bayesian predictive uncertainty",
    style: "width: 100%; height: 480px; border: 1px solid #ddd; border-radius: 8px;",
))
