= Bayes Theorem

Say the #link("random-variable.html")[random variables] `A` and `B` describe the outcome of two independent coin flips:

$ P(A=0)=P(A=1)=P(B=0)=P(B=1)=0.5 . $

The joint probability is then always equal to 0.25.

$ P(A=a) * P(B=b)=0.5 * 0.5=0.25 . $

The following graph shows the possible probability space of both coin flips:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/bayes-theorem/probability-tree.html",
    title: "Probability tree for two coin flips",
    style: "width: 100%; height: 560px; border: 1px solid #ddd; border-radius: 8px;",
))

#block(fill: rgb("#f6f8fa"), inset: 10pt, radius: 5pt)[
  $P(A ∩ B)=P(A,B)$
]

$P(B=b | A=a)$ denotes the probability of the outcome `b` given that the outcome `a` occured previously. It is commonly called *likelihood*. Since `A` and `B` are independent, this is equal to $P(B=b)$; but that's not true in the general case.

We can also flip the graph by swapping $A$ and $B$. The same four joint outcomes appear, but the conditioning is reversed:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/bayes-theorem/probability-tree-flipped.html",
    title: "Probability tree with A and B swapped",
    style: "width: 100%; height: 560px; border: 1px solid #ddd; border-radius: 8px;",
))

Here, we can calculate $P(A=a | B=b)$.

The leave nodes of both graphs are the same ($P(A,B)=P(B,A)$). We can derive the formulas

- From the first graph: $P(A,B) = P(A) * P(B | A)$
- From the second graph: $P(A,B) = P(B) * P(A | B)$

Thus, if we want to calculate $P(B | A)$ or $P(A | B)$:

$ P(B | A) = frac(P(A,B), P(A)) , $

$ P(B | A) = frac(P(B) * P(A | B), P(A)) , $

$ P(A | B) = frac(P(A,B), P(B)) , $

$ P(A | B) = frac(P(A) * P(B | A), P(B)) . $

$P(A)$ (the marginal probability) is often called the _prior_ in this context and $P(B | A)$ the _posterior_.

If $A$ and $B$ are independent, then $P(A | B) = P(A)$ and $P(B | A) = P(B)$. From this, it also follows that $P(A, B) = P(A) * P(B)$.

== More Useful Formulas

- *Marginalizing out a variable:*
  $ P(A) = sum_B P(A | B) P(B) . $
  For continuous $B$:
  $ p(A) = integral p(A | B) p(B) dif B . $

- *Order of conditioning:* The order of conditions does not matter:
  $P(A | B, C) = P(A | C, B)$.

- *Conditional probability:*
  $P(A | B, C) = frac(P(A, B, C), P(B, C))$
  For example, if $D = (B, C)$, this is the familiar formula
  $P(A | D) = frac(P(A, D), P(D))$.

- *Conditional Bayes' theorem:* If $C$ is fixed context, such as a set of
  hyperparameters, condition every term on $C$:
  $P(A | B, C) = frac(P(A | C) P(B | A, C), P(B | C))$.
  Note that $C$ will always stay on the right.

- *Chain rule for three events:* The joint probability can be factored in
  any order:
  - $P(A, B, C) = P(A) P(B, C | A) = P(A) P(B | A) P(C | A, B)$
  - $P(A, B, C) = P(A) P(B, C | A) = P(A) P(C | A) P(B | A, C)$
  - $P(A, B, C) = P(B) P(A, C | B) = P(B) P(A | B) P(C | A, B)$
  - $P(A, B, C) = P(B) P(A, C | B) = P(B) P(C | B) P(A | B, C)$
  - $P(A, B, C) = P(C) P(A, B | C) = P(C) P(A | C) P(B | A, C)$
  - $P(A, B, C) = P(C) P(A, B | C) = P(C) P(B | C) P(A | B, C)$
