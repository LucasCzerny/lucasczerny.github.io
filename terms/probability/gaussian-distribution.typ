= Gaussian Distribution

The Gaussian distribution is a #link("probability-densities")[probability density function] and is defined by its mean $mu$ and variance $sigma^2$:

$ cal(N)(x | mu, sigma^2) = frac(1, sigma sqrt(2 pi)) exp(- frac((x - mu)^2, 2 sigma^2)) $

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/gaussian-distribution/gaussian-1d.html",
    title: "Univariate Gaussian",
    style: "width: 100%; height: 420px; border: 1px solid #ddd; border-radius: 8px;",
))

The shaded bands cover one and two standard deviations around the mean.

The multivariate Gaussian distribution for a $D$-dimensional input vector $bold(x)$ is given by:

$ cal(N)(bold(x) | bold(mu), Sigma) = frac(1, sqrt((2 pi)^D det(Sigma))) exp(- 1/2 (bold(x) - bold(mu))^T Sigma^(-1) (bold(x) - bold(mu))) $

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/gaussian-distribution/gaussian-2d.html",
    title: "Bivariate Gaussian",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

$Sigma$ is the covariance matrix. Each entry $Sigma_(i j)$ is equal to the #link("covariance.html")[covariance] between $X_i$ and $X_j$ $"cov"(X_i, X_j)$. It is also positive definite.

If $D = 1$, then $Sigma = [sigma^2]$. Then, $det(Sigma) = sigma^2$ and $Sigma^(-1) = 1 / sigma^2$. The formula is equivalent to the 1D Gaussian.

If all dimensions of $bold(x)$ except one are fixed, the slice is a normal 1D Gaussian.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/gaussian-distribution/gaussian-slice.html",
    title: "Slicing a Gaussian",
    style: "width: 100%; height: 440px; border: 1px solid #ddd; border-radius: 8px;",
))
