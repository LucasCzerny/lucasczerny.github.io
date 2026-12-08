= Bayes Theorem

Say the #link("random-variable.html")[random variables] `A` and `B` describe the outcome of two independent coin flips:

$ P(A=0)=P(A=1)=P(B=0)=P(B=1)=0.5 $

The joint probability is then always equal to 0.25

$ P(A=a) ⋅ P(B=b)=0.5 ⋅ 0.5=0.25 $

The following graph shows the possible probability space of both coin flips:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/bayes-theorem/probability-tree.html",
    title: "Probability tree for two coin flips",
    style: "width: 100%; height: 560px; border: 1px solid #ddd; border-radius: 8px;",
))

#block(fill: rgb("#f6f8fa"), inset: 10pt, radius: 5pt)[
  $P(A ∩ B)=P(A,B)$
]

$P(B=b | A=a)$ denotes the probability of the outcome `b` given that the outcome `a` occured previously. Since `A` and `B` are independent, this is equal to $P(B=b)$; but that's not true in the general case.

We can also flip the graph: I am too lazy to find/create the diagram for this so just imagine every occurence of A and B in the tree above are swapped. Here, we can calculate $P(A=a | B=b)$.

The leave nodes of both graphs are the same ($P(A,B)=P(B,A)$). We can derive the formulas

- From the first graph: $P(A,B)=P(A) ⋅ P(B | A)$
- From the second graph: $P(A,B)=P(B) ⋅ P(A | B)$

Thus, if we want to calculate $P(B | A)$ or $P(A | B)$:

$ P(B | A)=frac(P(A,B), P(A)) $

$ P(B | A)=frac(P(B) ⋅ P(A | B), P(A)) $

$ P(A | B)=frac(P(A,B), P(B)) $

$ P(A | B)=frac(P(A) ⋅ P(B | A), P(B)) $

$P(A)$ (the marginal probability) is often called the _prior_ in this context and $P(B | A)$ the _posterior_.
