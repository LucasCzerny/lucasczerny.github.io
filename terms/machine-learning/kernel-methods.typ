= Kernel Methods

Some learning methods, like neural networks, discard the training data after the model is fully trained and only use the learned parameters in the prediction step.
Kernel methods keep the training data (or at least a subset of them) around to use them in the prediction step. These techniques are called *memory-based methods*.
A simple example would be nearest neighbor classification, which requires the entire training data in the prediction step.

A kernel is defined as

$ k(bold(x), bold(x)') = Phi(bold(x))^T Phi(bold(x)') , $

where $Phi(x)$ is a basis function, such as in #link("linear-basis-function-models.html")[linear basis function models].

The simplest kernel is the linear kernel:

$ k(bold(x), bold(x)') = bold(x)^T bold(x)' . $

Stationary kernels have the additional property that they don't depend on $bold(x)$ and $bold(x)'$, but just on their distance:

$ k(bold(x) - bold(x)') . $

Homogeneous kernels depend on the magnitude of the distance (see #link("radial-basis-function-networks.html")[Radial Basis Function Networks]):

$ k(|| bold(x) - bold(x)' ||) . $

Now, things are going to get spicy with the *kernel trick*.

Consider the following feature mapping:

$ bold(phi)(bold(x)) =
  mat(
    x_1^2;
    sqrt(2) x_1 x_2;
    x_2^2
  ) . $

This has the convenient property that, when evaluating the kernel, you can use a simpler formula that doesn't even depend on $Phi$!
This means that we don't have to actually construct the higher-dimensional feature vectors to "use them".

$ k(bold(x), bold(x'))
  = bold(phi)(bold(x))^T bold(phi)(bold(x'))
  = (bold(x)^T bold(x'))^2
  = (x_1 x'_1 + x_2 x'_2)^2 . $

Such kernels are not easy to construct. Here are some examples:

- *Linear kernel:*
  $k(bold(x), bold(x')) = bold(x)^T bold(x')$

- *Polynomial kernel:*
  $k(bold(x), bold(x')) = (bold(x)^T bold(x') + c)^d$

- *Gaussian radial basis function (RBF) kernel:*
  $k(bold(x), bold(x')) =
    exp(-gamma ||bold(x) - bold(x')||^2)$

Here, $c >= 0$, $d$ is a positive integer, and $gamma > 0$.
