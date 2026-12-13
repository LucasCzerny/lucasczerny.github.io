= Maximum Margin Classifiers

Maximum margin classifiers are sparse kernel machines. #link("kernel-methods.html")[Kernel methods] evaluate the kernel function
$k(x_n, x_m)$ at all possible pairs $x_n, x_m$. Those results are stored in the kernel gram matrix $K$.
When calculating the target value for an unseen data point, the entire $K$ is required.

Sparse kernel machines don't require knowledge of $K$ in the prediction stage.
Maximum margin classifiers look similar to #link("linear-basis-funciton-models")[linear function basis models] (the bias is explicit here):

$ y(bold(x)) = bold(w)^T bold(Phi)(bold(x)) + b , $

but now we're trying to solve the problem of classification, not regression.
The target values are therefor either $-1$ or $1$, and new a data point $x_*$ is classified based on the sign of $y(x_*)$.

Consider the following dataset:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/maximum-margin-classifiers/separating.html",
    title: "Linearly separable data",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

Many linear functions separate both classes perfectly, such as:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/maximum-margin-classifiers/separating.html?lines=1",
    title: "Many separating lines",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

But we want to find the best one. This is done by choosing the linear function with the largest margin to both clusters of classes.
Intuitively, it makes sense that this would _somewhat_ minimize the generalization error (it's not mathematically guaranteed to be the exact minimum, though).

With the previous example, it would look like this:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/maximum-margin-classifiers/separating.html?margin=1",
    title: "Maximum margin classifier",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

First, the distance of a point $x$, defined by a hyperplane $y(x)$, is given by

$ frac(|y(x)|, norm(bold(w))) . $

For now, let's focus on solutions where all points are correctly classified, i.e. $t_n y(x_n) > 0 med forall n$.

$ frac(y(x), norm(bold(w))) = frac(bold(w)^T bold(Phi)(bold(x)) + b, norm(bold(w))) $
$ arrow.l.r.double frac(t_n * y(x), norm(bold(w))) = frac(t_n * (bold(w)^T bold(Phi)(bold(x)) + b), norm(bold(w))) . $

We need to find the parameters $bold(w)$ and $b$ that maximize this margin:

$ arg max_(w,b) quad { frac(1, norm(bold(w))) * min_n [t_n * (bold(w)^T bold(Phi)(x_n) + b)] } , $

where $n$ is the index of the point with the closest distance (the closest distance should be maximized).

This is very hard to solve. There is an easier formulation, though. First, note that rescaling both $bold(w)$ and $b$ by the same factor $kappa$ doesn't change
the distance for any data point.

$ frac(t_n y(bold(x)_n), norm(bold(w))) = frac(t_n (bold(w)^T bold(Phi)(bold(x)_n) + b), norm(bold(w))) $

is unchanged, since

$ frac(t_n (kappa bold(w)^T bold(Phi)(bold(x)_n) + kappa b), norm(kappa bold(w))) $
$ = frac(kappa t_n (bold(w)^T bold(Phi)(bold(x)_n) + b), kappa norm(bold(w))) $
$ = frac(t_n (bold(w)^T bold(Phi)(bold(x)_n) + b), norm(bold(w))) . $

Using this, we define the distance to the closest point to be $1$ (if it isn't, just rescale $bold(w)$ such that it is. This works because the norm of $bold(w)$ was used in the distance equation above).
The closest point is the solution of

$ t_n (bold(w)^T Phi(x_n) + b) = 1 . $

By extension, for all $n = 1, dots, N$:

$ t_n (bold(w)^T Phi(x_n) + b) >= 1 . $

We have two constraints now: the first one is called *active*, because it contains an equality. The second one is called *inactive*, because it contains an inequality.

After our rescaling of $bold(w)$, the numerator in

$ frac(bold(w)^T bold(Phi)(bold(x)) + b, norm(bold(w))) $

is always $1$, so we just have to maximize $norm(bold(w))^(-1)$. Because inverses are not handy in practice, we minimize $norm(bold(w))^(2)$ instead.

$ arg min_(bold(w), b) 1/2 norm(bold(w))^(2) , $

where $1/2$ is included for later convenience.
The optimization of $bold(w)$ also requires us to consider $b$, even though it doesn't who up in the term above.

TODO: show how to compute this using Lagrange multipliers.

== Overlapping Class Distributions

So far, we have assumed that the training data points are linearly separable in the feature space $Phi(x)$. Even if that's not the case,
our previous method will still try to find an optimal solution. We should cut it some slack.

Let's introduce *slack variables* $xi_n >= 0$, where each $x_n$ gets one $xi_n$. They are defined by $xi_n = 0$ if the corresponding data point is on the correct side of the decision boundary (distance is greater than the margin),
and $xi_n = | t_n - y(x_n) |$ otherwise.
A point on the decision boundary (still classified correctly, but distance equals the margin) will have $xi_n = 1$. A misclassified point has $xi_n > 1$.

The inactive classification constraint is replaced with

$ t_n y(x_n) >= 1 - xi_n, $

with the additional constraint

$ xi_n >= 0 . $

Now, our *hard margin* turned into a *soft margin*.

Our new goal is to maximize the margin while penalizing points on the wrong side of the decision boundary:

$ C sum_(n=1)^N xi_n + 1/2 norm(bold(w))^2 , $

where $C > 0$ is a hyperparameter controlling how "forgiving" we are.

TODO: show how to compute this using Lagrange multipliers.

== SVMs for Regression

In typical linear regression problems, we minimize the error function

$ frac(1, 2) sum_(n=1)^N {y_n - t_n}^2 frac(lambda, 2) norm(bold(w))^2 . $

In order to keep the property of sparseness, we need replace the quadratic error function. The regularization term can stay.

We will use $epsilon$-SVR. It defines the error function as

$ E_e (y(x) - t) =
  cases(
    0 & "if" quad abs(y(x) - t) < epsilon,
    abs(y(x) - t) - epsilon & "otherwise"
  ) , $

where $epsilon$ defines the size of the "insensitive" region, where the error is just set to $0$. Otherwise, it's just the absolute difference (shifted down by $epsilon$ s.t. it starts at $0$o).

We now minimize the regularized, $epsilon$-insensitive error function

$ C sum_(n=1)^N E_e (y(x_n) - t_n) frac(1, 2) norm(bold(w))^2 , $

where $C > 0$ is the inverse regularization parameter, which denotes the strength of the regularization.

Let's introduce slack variables again. We need two per data point this time:
- $xi_n >= 0 med forall n$. If $t_n <= y(x_n) + epsilon$, then it is equal to zero.
- $hat(xi)_n >= 0 med forall n$. If $t_n <= y(x_n) - epsilon$, then it is equal to zero.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/maximum-margin-classifiers/epsilon-tube.html",
    title: "Epsilon-insensitive tube",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

The blue dot is a training observation outside the tube. Its vertical distance to the tube is the slack, so it contributes the corresponding slack term to the loss.

The error function can now be rewritten as

$ C sum_(n=1)^N (xi_n + hat(xi)_n) frac(1, 2) norm(bold(w))^2 , $

which must be minimized subject to the constraints

- $xi_n >= 0$
- $hat(xi)_n >= 0$
- $t_n <= y(x_n) + epsilon + xi_n$
- $t_n <= y(x_n) - epsilon - xi_n$

TODO: show how to compute this using Lagrange multipliers.
