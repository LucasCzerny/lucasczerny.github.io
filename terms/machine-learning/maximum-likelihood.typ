= Maximum Likelihood, Maximum Posterior

== Maximum Likelihood

Maximum likelihood is a regression method. In regression, due to noise, we can never be 100% certain that an observation follows the ground truth.
Maximum likelihood expresses the uncertainty over a certain target value using a Gaussian distribution, where the mean is the predicition of our model
$y(x, bold(w))$ (one predicition per $x$/target value) and the variance is defined by a global precision parameter $beta$. $beta$ is simply $1 / sigma^2$.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/maximum-likelihood/conditional.html",
    title: "Gaussian conditional model",
    style: "width: 100%; height: 460px; border: 1px solid #ddd; border-radius: 8px;",
))

The red curve is the mean $y(x, bold(w))$ for all $x$. The blue density is $p(t | x, bold(w), beta)$.

Say we have a set of observations $bold(t) = {t_1, ..., t_N}$ and a weight parameter $bold(w)$ that we wish to optimize.
The certainty of observing a target value $t$ given our parameters is given by:

$ p(t | x, bold(w), beta) = cal(N)(t | y(x, bold(w)), beta^(-1)) . $

Note that $beta^(-1)$ is also a learnable parameter. More on that later.

Assuming that the observations are independent, the certainty for observing all $bold(t)$ given our parameters is:

$ p(bold(t) | bold(x), bold(w), beta) = product_(n=1)^N cal(N)(t_n | y(x_n, bold(w)), beta^(-1)) . $

$beta$ is not a vector. This is known as the *likelihood function*.

Say we want to maximize the likelihood with respect to the weights $bold(w)$. This is equivalent to minimizing the $log$ of the likelihood function, which "simplifies" to the formula

$ ln p(bold(t) | bold(x), bold(w), beta) = - beta/2 sum_(n=1)^N {y(x_n, bold(w)) - t_n}^2 + N/2 ln beta - N/2 ln(2 pi) . $

By omitting both terms that don't depend on $bold(w)$ and replacing $beta / 2$ with $1 / 2$ (as $beta$ is just a constant, anyway), the remaining term is just the squared error.

$ E(bold(w)) = 1/2 sum_(n=1)^N {y(x_n, bold(w)) - t_n}^2 . $

Solving for $beta$ is a bit easier as it's a global parameter. The solution is:

$ 1/beta_("ML") = 1/N sum_(n=1)^N {y(x_n, bold(w)_("ML")) - t_n}^2 . $

Let's call the parameters that maximize the likelihood $bold(w)_("ML")$ and $beta_"ML"$. We can now classify unseen data using these parameters. Unlike normal regression, we don't return
a simple point estimate for $t$, but rather a predictive distribution, due to our previous assumption that the target values are noisy:

$ p(t | x, bold(w)_("ML"), beta_("ML")) = cal(N)(t | y(x, bold(w)_("ML")), beta_("ML")^(-1)) . $

In the language of bayesian probability, $p(t | x, bold(w), beta)$ is a posterior probability.

== Maximum Posterior

A variation of ML, called maximum posterior (MAP), tries to find $bold(w)$ from the following posterior:

$ p(bold(w) | bold(x), bold(t), alpha, beta) . $

As we have no information about $bold(w)$, we will assume its mean is $bold(0)$. Let it follow a multivariate Gaussian that is only specified by a scalar $alpha$:

$ p(bold(w) | alpha) = cal(N)(bold(w) | bold(0), alpha^(-1) bold(I)) = (alpha / (2 pi))^((M + 1) / 2) exp(-alpha / 2 bold(w)^top bold(w)) . $

Due to the #link("../probability/bayes-theorem.html")[Bayes theorem] ($bold(x), alpha, beta$ is the context that the likelihoods below are conditioned on; see "Conditional Bayes' theorem" under "More Useful Formulas" on the Bayes theorem page):

$ p(bold(w) | bold(t), bold(x), alpha, beta) = (p(bold(t) | bold(w), bold(x), alpha, beta) p(bold(w) | bold(x), alpha, beta)) / p(bold(t) | bold(x), alpha, beta) $
$ arrow.r.double p(bold(w) | bold(t), bold(x), alpha, beta) prop p(bold(t) | bold(w), bold(x), beta) p(bold(w) | alpha) . $

We can ignore the denominator, because it does not depend on $bold(w)$:

$ p(bold(t) | bold(w), bold(x), alpha, beta) = p(bold(t) | bold(w), bold(x), beta) $
$ p(bold(w) | bold(x), alpha, beta) = p(bold(w) | alpha) $
$ p(bold(w) | bold(t), bold(x), alpha, beta) = (p(bold(t) | bold(w), bold(x), beta) p(bold(w) | alpha)) / p(bold(t) | bold(x), alpha, beta) . $
$ p(bold(t) | bold(x), alpha, beta) = integral p(bold(t) | bold(w), bold(x), beta) p(bold(w) | alpha) dif bold(w) . $

By taking the negative logarithm of the above equation, we can find the optimal $bold(w)_"MAP"$:

$ bold(w)_"MAP" = arg max_(bold(w)) p(bold(w) | bold(t), bold(x), alpha, beta) , $

$ bold(w)_"MAP" = arg min_(bold(w)) (-ln p(bold(w) | bold(t), bold(x), alpha, beta)) , $

$ bold(w)_"MAP" = arg min_(bold(w)) (1 / 2 sum_(n=1)^N (y(bold(x)_n, bold(w)) - t_n)^2 + alpha / (2 beta) bold(w)^top bold(w)) , $

which is similar to minimizing the sum of squared errors again.

== Further Reading

- #link("https://www.microsoft.com/en-us/research/wp-content/uploads/2006/01/Bishop-Pattern-Recognition-and-Machine-Learning-2006.pdf")[Bishop 1.2.5]
