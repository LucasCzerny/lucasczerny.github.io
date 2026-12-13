= Overview of Classical Machine Learning

== Basic Methods

Linear Regression fits a linear function to a dataset by minimizing the sum of squared errors. It outputs the parameters $w_0$ and $w_1$, where $w_0$ is the y-intercept.
The weight vector $bold(w)$ is a point.

== Advanced Regression

#link("linear-basis-function-models.html")[Linear Basis Function Models] introduces the idea of transforming the input space in order to use simple regression models
on complex datasets. Again, $bold(w)$ is just a point.

#link("maximum-likelihood.html")[Maximum Likelihood and Maximum Posterior] provide a way of choosing the $bold(w)$ (still just a point) optimally using statistical methods.

#link("bayesian-linear-regression.html")[Bayesian Linear Regression] places a normal distribution over the weights instead of just returning a single point for $bold(w)$.

#link("gaussian-processes.html")[Gaussian Processes] has the advantage of not requiring you to calculate a weight vector $bold(w)$, instead just allowing you to directly calculate $p(t_(N+1) | ...)$ for a new training point.

#link("maximum-margin-classifiers.html")[Maximum Margin Classifiers] are sparse kernel machines, which need the entire data set only during the training. It can be discareded later.
In the case of SVM, we only need the support vectors for prediction.
