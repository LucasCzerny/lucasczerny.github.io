= Marginal and Conditional Gaussians

TODO: derive this

Given a marginal Gaussian distribution for $bold(x)$ and a conditional Gaussian
distribution for $bold(y)$ given $bold(x)$ in the form

$ p(bold(x)) = cal(N)(bold(x) | bold(mu), bold(Lambda)^(-1)) $

$ p(bold(y) | bold(x)) = cal(N)(bold(y) | bold(A) bold(x) + bold(b), bold(L)^(-1)) $

the marginal distribution of $bold(y)$ and the conditional distribution of
$bold(x)$ given $bold(y)$ are given by

$ p(bold(y)) = cal(N)(
  bold(y) |
  bold(A) bold(mu) + bold(b),
  bold(L)^(-1) + bold(A) bold(Lambda)^(-1) bold(A)^T
) $

$ p(bold(x) | bold(y)) = cal(N)(
  bold(x) |
  bold(Sigma) {
    bold(A)^T bold(L) (bold(y) - bold(b))
    + bold(Lambda) bold(mu)
  },
  bold(Sigma)
) $

where

$ bold(Sigma) = (bold(Lambda) + bold(A)^T bold(L) bold(A))^(-1) $