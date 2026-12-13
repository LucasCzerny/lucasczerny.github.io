= Random Variable (RV)

A random variable stores the outcome of an event (such as a coin flip). Using the following syntax, we can calculate the associated probability for each outcome:

$ P(X=0)=0.5 , $

$ P(X=1)=0.5 . $

It must hold that the sum of the probabilities over all possible outcomes must equal one (given that the outcomes are mutually exclusive!).

Random variables can also store continuous values (see #link("probability-densities.html")[Probability Densities]). The notation is the same:

$ P(X ∈ [a,b]) . $

It's also possible to calculate the probabilty of a certain inequality, such as:

$ P(X ≤ a) , $

$ P(X > a) , $

$ ⋯ $

In general, the above is called _marginal probability_ as we are only checking one RV. The _joint probability_ can be used if the probability of the realization of multiple RVs should be calculated:

$ P(X=x_i,Y=y_i) . $

If X and y are independent, the joint probability is the product of the inidividual marginal probabilities:

$ P(X=x_i,Y=y_i)=P(X=x_i) * P(Y=y_i) . $

Even if X and Y are not independent, it also holds that

$ P(X=x_i)=sum_(j=1)^L p(X=x_i,Y=y_j) . $
