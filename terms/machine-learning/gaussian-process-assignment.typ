= Gaussian Process in MLVC Assigment 2

This note maps the code from assignment 2 to the theory in #link("gaussian-process.html")[Gaussian Process].

== Fitting

We start out by calculating the kernel gram matrix, which is equivalent to

$ "cov"(t_n, t_m) = "cov"(y(x_n) + epsilon_n, y(x_m) + epsilon_m) $
$ = "cov"(y(x_n), y(x_m)) + "cov"(epsilon_n, epsilon_m) $

(the covariance of $y_i$ and $epsilon_i$ is zero as they are independent)

$ = k(x_n, x_m) + beta^(-1) delta_(n m) $

(the covariance of $epsilon_n$ and $epsilon_m$ is only zero when $n eq.not m$ as the noise terms are independent).

```python
K = self.kernel(X, X)
K += self.noise_variance * np.eye(n)
```

Next, it solves $bold(alpha) = K^(-1) bold(y)$. $bold(y)$ are the target function values (called $bold(t)$ in the theory note), including noise. This product solves the mean of the distribution used for new
target function values:

$ p(t_* | x_*, bold(x), bold(t), beta) = cal(N)(t_* | m(x_*), sigma^2(x_*)) y $

with

$ m(x_*) = bold(k)^T bold(C)_N^(-1) bold(t) , $

$ sigma^2(x_*) = c - bold(k)^T bold(C)_N^(-1) bold(k) . $

The entries of $bold(alpha)$ are the entries of $bold(C)_N^(-1) bold(t)$. The covariance matrix $C$ is equal to $K$, $bold(t)$ corresponds to $bold(y)$.

== Predicting

To finish the equation for $m(x_*)$, we need to calculate $bold(k)$. $k(x_n, x_*)$ is the covariance between two points, where $x_n$ is an arbitrary training point and $x_*$ is an unseen data point.
All combinations of those results can be stored in a matrix:

```py
K = self.kernel(self.X_train_, X)
```

where one column of $K$ corresponds to the $bold(k)$ for the $i$#super[th] $x_*$ in the unseen data $X$.

The variance calculations use an optimized formula to get

$ sigma^2(x_*) = c - bold(k)^T bold(C)_N^(-1) bold(k) . $

This avoids having to calculate $C^(-1)$.

== Entire Solution

```py
# ---------- epsilon_svr.py ----------
import cvxopt
import numpy as np

########### TO-DO ###########
# Implement the methods marked with "BEGINNING OF YOUR CODE" and "END OF YOUR CODE":
# fit(), predict()
# Do not change the function signatures
# Do not change any other code
#############################

class EpsilonSVR:
    """
    ε-Support Vector Regression (dual form).

    This implementation works only with sklearn-compatible kernels.
    The kernel must be a callable with signature
        K(X, Y) -> ndarray of shape (len(X), len(Y)),
    e.g. an instance from sklearn.gaussian_process.kernels (RBF, Matern, etc.).

    Dual optimization problem
    -------------------------
    Given training data {(x_i, y_i)}_{i=1..n}, we solve for alpha, alpha* ∈ R^n:

        minimize   1/2 (alpha - alpha*)^T K (alpha - alpha*) + epsilon 1^T (alpha + alpha*) - y^T (alpha - alpha*)
        subject to 0 ≤ alpha_i ≤ C,
                   0 ≤ alpha*_i ≤ C,
                   1^T (alpha - alpha*) = 0.

    Here K is the kernel Gram matrix. The solution defines coefficients
    (alpha - alpha*) that weight support vectors in the prediction.

    Prediction
    ----------
    For a test point x,
        f(x) = Σ_i (alpha_i - alpha*_i) K(x_i, x) + b.

    Notes
    -----
    * C > 0 is the box constraint (upper bound on alpha, alpha*): larger C penalizes
      errors outside the epsilon-tube more strongly, i.e. weaker regularization.
    * epsilon ≥ 0 defines the “epsilon-insensitive” zone around targets y_i where
      deviations incur no loss.
    * Input normalization (scaling by max norm) can be enabled for
      numerical stability.
    """

    def __init__(self, C=1.0, epsilon=0.1, kernel=None, normalize=True):
        if kernel is None:
            raise ValueError("Provide an sklearn-compatible kernel instance (callable K(X, Y)).")
        self.C = float(C)
        self.epsilon = float(epsilon)
        self.__sk_kernel = kernel
        self.__normalize = bool(normalize)

        # Learned params
        self.__a = None             # a
        self.__a_star = None        # a*
        self.__coef = None          # (a - a*)
        self.__bias = 0.0
        self.__training_X = None    # numpy, scaled if normalize=True
        self.__norm = 1.0
        self.__support_mask = None  # boolean mask over training samples

    # ---- Sklearn-kernel bridge ----
    def _kernel(self, X1_np, X2_np):
        return self.__sk_kernel(X1_np, X2_np)

    def fit(self, X, y):
        """
        Fit ε-SVR in the dual form using quadratic programming.

        Parameters
        ----------
        X : array-like of shape (n_samples, n_features)
            Training input vectors.
        y : array-like of shape (n_samples,)
            Training target values.

        Task
        ----
        * Optionally normalize X for stability.
        * Build the kernel Gram matrix K(X, X).
        * Formulate the dual quadratic program in variables z = [alpha; alpha*].
        * Solve with a QP solver (e.g. cvxopt).
        * Extract alpha, alpha*, coefficients (alpha - alpha*), and identify support vectors.
        * Compute bias b from KKT conditions using near-margin samples.

        Returns
        -------
        self : EpsilonSVR
            Fitted model with dual variables and bias stored.
        """
        X = np.asarray(X, dtype=np.float64)
        y = np.asarray(y, dtype=np.float64).ravel()
        n, _ = X.shape

        # *****BEGINNING OF YOUR CODE (DO NOT DELETE THIS LINE)*****
        X_train = X

        if self.__normalize:
            self.__norm = np.max(np.linalg.norm(X, axis=1))
            if self.__norm > 0:
                X_train = X_train / self.__norm

        self.__training_X = X_train

        (
            """
                [K(x1, x1) ... K(x1, xn)]
            K = [  ...     ...    ...   ]
                [K(xn, x1) ... K(xn, xn)]
            """
        )

        K = self._kernel(X_train, X_train) # or just self.__sk_kernel(X)

        # https://cvxopt.org/userguide/coneprog.html

        (
            """
            First part: cxopt wants to minimize 1/2 xᵀ P x + qᵀ x given the constraints:
            - Gx ≤ h
            - Ax = b

            We're given:
            n = 2 variables (α, α*)
            m = 3 constraints
            - 0 <= α_i <= C
            - 0 <= α*_i <= C
            - 1^T (α - α*) = 0

            Equality constraint:
            Say z = [α, α*] (vstack, z € R^(2n))
            Say A = [1, ..., 1, -1, ..., -1] € R^(2n)
                     ^^^^^^^^^ n times each
            Then Az = 0 is equivalent to the third constraint

            Inequality constraint:
            Gz ≤ h (component-wise inequality)
            needs to encode 0 <= z <= C
            Only -z <= 0: G would be -identity, h would be 0 vector
            Both conditions:
            G = [-I I] (vstack, G € R^(4n x 2n)
            Then, G @ z = [-α0, ..., -αn, -α*0, ..., -α*n, α0, ..., αn, α*0, ..., α*n]
            And h = [0, ..., 0, C, ..., C]
            """
        )

        A = np.concatenate([np.ones(n), -np.ones(n)]).reshape(1, -1)
        b = np.array([0])

        G = np.vstack([-np.eye(2 * n), np.eye(2 * n)])
        h = np.concatenate([np.zeros(2 * n), self.C * np.ones(2 * n)])

        (
            """
            Second part: cxopt minimizes
            1/2 xᵀ P x + qᵀ x

            First, 1/2 zᵀ P z should equal 1/2 (α - α*)ᵀ K (α - α*)
            (α - α*)ᵀ K (α - α*) = (α - α*)ᵀ (K α - K α*) = (αᵀ - α*ᵀ) (K α - K α*) = αᵀ K α - αᵀ K α* - α*ᵀ K α + α*ᵀ K α*
                                                                                            ^^^^^^^   ^^^^^^^ equal because K is symmetric (irrelevant?)

            If top-left block of P = K: P z = [Kα 0] (vstack), and zᵀ P z = αᵀ K α
            If bottom-right block of P = K: zᵀ P z = α*ᵀ K α*
            If top-right block of P = K: P z = [Kα* 0] and zᵀ P z = αᵀ K α*
            If bottom-left block of P = K: P z = [0 Kα] and zᵀ P z = α*ᵀ K α
            So: P = [K -K]
                    [-K K]

            Now, qᵀ z = ε 1ᵀ (α + α*) - yᵀ (α - α*)
            If q1 = ε 1: q1ᵀ z = ε 1ᵀ (α + α*)
            If q2 = [y -y] (vstack): q2ᵀ z = yᵀ (α - α*)
            So: q = ε 1ᵀ - [y -y]: qᵀ z = (q1 - q2)ᵀ z = q1ᵀ z - q2ᵀ z = ε 1ᵀ (α + α*) - yᵀ (α - α*)
            """
        )

        P = np.block([[K, -K], [-K, K]])
        q = np.concatenate([
            self.epsilon * np.ones(n) - y,
            self.epsilon * np.ones(n) + y
        ])

        solution = cvxopt.solvers.qp(
            cvxopt.matrix(P, tc="d"),
            cvxopt.matrix(q, tc="d"),
            cvxopt.matrix(G, tc="d"),
            cvxopt.matrix(h, tc="d"),
            cvxopt.matrix(A, tc="d"),
            cvxopt.matrix(b, tc="d")
        )

        z = np.asarray(solution["x"]).ravel()
        self.__a = z[:n]
        self.__a_star = z[n:]
        self.__coef = self.__a - self.__a_star
        self.__bias = float(solution["y"][0])
        # *****END OF YOUR CODE (DO NOT DELETE THIS LINE)*****

        return self

    def _k_train_test(self, Xtest_scaled):
        return self._kernel(self.__training_X, Xtest_scaled)  # (n_train, n_test)

    def predict(self, X):
        """
        Predict regression outputs for new data using the dual form.

        For each test point x, compute:
            f(x) = Σ_i (alpha_i - alpha*_i) K(x_i, x) + b,
        where the sum runs over support vectors.

        Parameters
        ----------
        X : array-like of shape (m, n_features)
            Test input vectors.

        Returns
        -------
        y_pred : np.ndarray of shape (m,)
            Predicted target values.
        """

        if self.__coef is None:
            raise RuntimeError("Model is not fit yet.")

        X = np.asarray(X, dtype=np.float64)

        # *****BEGINNING OF YOUR CODE (DO NOT DELETE THIS LINE)*****
        X_val = X
        if self.__norm > 0:
            X_val = X_val / self.__norm

        K = self._kernel(self.__training_X, X_val)
        y_pred = self.__coef @ K + self.__bias
        # *****END OF YOUR CODE (DO NOT DELETE THIS LINE)*****

        return y_pred
```
