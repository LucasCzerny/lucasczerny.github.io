= Probability Densities

Probability densities are used for #link("random-variable.html")[random variables] defined over a continous set of outcomes.

First, it's important to know that, in this context, we always talk about the probability that the outcome falls in a given range, instead of it being one particular value.

$ P(X ∈ [a,b]) . $

This is usually calculated using the following integral:

$ P(X ∈ [a,b]) = ∫_a^b p(x) ⅆ x , $

where $p(x)$ is the _probability density function_ (PDF) over $x$.

Choosing the PDF s.t. the above equality holds is the hard part. The following conditions must be satisfied:

$ p(x) ≥ 0 quad ∀ x , $

$ ∫_(-∞)^∞ p(x) ⅆ x = 1 . $

The cumulative distribution function is equal to $P(X ≤ z)$

$ P(z) = P(X ≤ z) = ∫_(-∞)^z p(x) ⅆ x , $

and it holds that $P'(x)=p(x)$.

The sum and product rules from the discrete case carry over:

$ p(x) ≥ 0 , $

$ ∫ p(x) ⅆ x . $

A common PDF is the _normal distribution_:

$ X ∼ cal(N)(mu, sigma^2) . $

As an example, the distribution of IQ follows a normal distribution. If one wants to calculate the probability that a random person has an IQ of less or equal 50:

$ P(z) = P(X ≤ z) = ∫_(-∞)^z p(x) ⅆ x . $
