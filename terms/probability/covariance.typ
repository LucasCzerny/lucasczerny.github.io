= Covariance

Unlike the normal #link("variance.html")[variance], which measures the variability of a #link("random-variable.html")[random variable], the covariance measures the variability between two different #link("random-variable.html")[random variables].

It is defined as

$ "cov" (X, Y) = bb(E) [(X - bb(E) [X]) (Y - bb(E) [Y])] , $

or as

$ "cov"(X, Y) = bb(E)[(X - bb(E)[X]) (Y - bb(E)[Y])] $
$ = bb(E)["XY" - X bb(E)[Y] - bb(E)[X] Y + bb(E)[X] bb(E)[Y]] $
$ = bb(E)["XY"] - bb(E)[X] bb(E)[Y] - bb(E)[X] bb(E)[Y] + bb(E)[X] bb(E)[Y] $
$ = bb(E)["XY"] - bb(E)[X] bb(E)[Y] . $

Obviously, when $X = Y$, then $"cov"(X, Y) = "Var"[X]$.

- If $"cov"(X, Y) > 0$, then $X$ and $Y$ are _positively correlated_.
- If $"cov"(X, Y) < 0$, then $X$ and $Y$ are _negatively correlated_.
- If $"cov"(X, Y) = 0$, then $X$ and $Y$ are _uncorrelated_.

Example of a positively correlated distribution:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/covariance/covariance.html?case=positive",
    title: "Joint distribution",
    style: "width: 100%; height: 440px; border: 1px solid #ddd; border-radius: 8px;",
))

Example of a negatively correlated distribution:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/covariance/covariance.html?case=negative",
    title: "Joint distribution",
    style: "width: 100%; height: 440px; border: 1px solid #ddd; border-radius: 8px;",
))

Example of an uncorrelated distribution:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/covariance/covariance.html?case=uncorrelated",
    title: "Joint distribution",
    style: "width: 100%; height: 440px; border: 1px solid #ddd; border-radius: 8px;",
))

The lines at $bb(E) [X]$ and $bb(E) [Y]$ split the graph into quadrants. If the positive quadrants contain more values, then the graph is positively correlated, and vice versa (this is incredibly vague and there are likely counterexamples to this, but it's good intuition):

== More Useful Formulas

- When adding two variables in the input to the $"cov"$ function:
  $ "cov"(A + B, C + D) = "cov"(A, C) + "cov"(A, D) + "cov"(B, C) + "cov"(B, D) $

== Further Reading

- #link("https://en.wikipedia.org/wiki/Covariance")[Covariance on Wikipedia]
- #link("https://www.randomservices.org/random/expect/Covariance.html")[Covariance on randomservices.org]
