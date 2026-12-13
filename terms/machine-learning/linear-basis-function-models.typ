= Linear Basis Function Models

Linear regression is defined as

$ y(bold(x), bold(w)) = w_o + w_1 x_1 + ... + w_D x_D , $

This model struggles with complex training data. Take a look at this polynomial training set:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/linear-basis-function-models/polynomial.html?fit=linear",
    title: "Polynomial training data",
    style: "width: 100%; height: 420px; border: 1px solid #ddd; border-radius: 8px;",
))

Using an appropiate transformation of the input space, a *basis function*, this problem can be solved using a linear basis function model.
In general, they are defined as

$ y(bold(x), bold(w)) = w_0 + sum_(j=1)^(M-1) w_j Phi_j (bold(x)) , $

where the basis function $Phi_j (bold(x))$ returns the transformed value of the j#super[th] dimension of $bold(x)$.

This is the vectorized version. The notation is a bit simpler when only considering a simple input value, $x_n$:

$ y(x_n, bold(w)) = w_0 + sum_(j=1)^(M-1) w_j Phi_j (x_n) . $

$Phi_j (x_n)$ returns the $j$#super[th] feature of the basis function $Phi$.

If we define a dummy basis function $Phi_0(bold(x)) = 1$, we can simplify the notation:

$ y(bold(x), bold(w)) = bold(w)^T Phi(bold(x)) . $

Note that a linear model is linear with respect to the parameters, not necessarily the inputs $bold(x)$ (see #link("regression.html")[regression]). So the model is still linear.

Back to our polynomial:
Say we have $N$ observations $bold(x)$ ($N$ scalars) and target values $bold(t)$ (also $N$ scalars).
Our training data looks like a polynomial of degree 3, so we need 4 features ($M=4$). Our feature mapping can convert each input $x$ to the following vector:

$ bold(Phi)(x_n) = (1, x_n, x_n^2, x_n^3)^T $

For clarification: $Phi_2 (x_n) = x_n^2$ (for example).

Then, our linear basis function evaluates to:

$ y(bold(x), bold(w)) = bold(w)^T Phi(bold(x)) $
$ =  w_0 + w_1 x + w_2 x^2 + w_3 x^3 $

and the model fits the input data!

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/linear-basis-function-models/polynomial.html?fit=cubic",
    title: "Cubic basis fit",
    style: "width: 100%; height: 420px; border: 1px solid #ddd; border-radius: 8px;",
))
