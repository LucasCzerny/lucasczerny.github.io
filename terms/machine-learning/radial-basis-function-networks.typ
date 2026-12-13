= Radial Basis Function Networks

Radial basis function networks are similar to #link("linear-basis-function-models.html")[linear basis function models]. They use radial basis functions, which are #link("kernel-methods.html")[homogeneous kernels].

A model $f(bold(x))$ is given by

$ f(bold(x)) = sum_(n=1)^N w_n h(||bold(x) - bold(x)_n||) . $

$h(||bold(x) - bold(x)_n||)$ corresponds to the $N$#super[th] entry of the feature vector:

$ bold(phi)(bold(x)) =
  (h(||bold(x) - bold(x)_1||), ..., h(||bold(x) - bold(x)_N||))^T . $

Thus, $f(bold(x))$ can be rewritten in vector form:

$ f(bold(x)) = bold(w)^T bold(Phi)(bold(x)) $

The basis functions are normalized, so that

$ sum_N h(bold(x) - bold(x)_N) = 1 . $
