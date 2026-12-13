= Decision Theory

Decision theory allows us to make optimal decisions for classification problems involving uncertainty. If a closed-form/analytical solution exists, it doesn't make sense to apply decision theory.

We are given some training data $x$, the associated target values $t$, and class labels ${cal(C)_1, cal(C)_2, ...}$. Many problems just have two labels ($cal(C)_1, cal(C)_2$, or $0, 1$).
For example, $x$ could represent x-ray scans, $t$ is either $0$ (the patient doesn't have cancer) or $1$ (he does :( ).

In order to to perform a prediction, such as (but not limited to)

$ p(bold(t) | bold(x)) = p(bold(x), bold(t)) / p(bold(x)) , $

we need the joint probability

$ p(bold(x), bold(t)) . $

The training process is called *inference* in this context. A reasonable goal would be to minmize the misclassification rate. Let's divide the input space into $k$ regions $cal(R)_k$, such that each region corresponds to
exactly one class $cal(C)_k$.

The misclassification rate is given as:

$ p("mistake") = p(bold(x) in cal(R)_1, cal(C)_2) + p(bold(x) in cal(R)_2, cal(C)_1) $
$ = integral_(cal(R)_1) p(bold(x), cal(C)_2) dif x + integral_(cal(R)_2) p(bold(x), cal(C)_1) dif x $

For any given $x$, we should calculate both $p(x, cal(C)_1)$ and $p(x, cal(C)_2)$, and assign it to the class with the higher probability.
This minimized both integrals.

Because

$ p(x, cal(C)_k) = p(x) * p(cal(C)_k | x) , $

we choose the higher value of $p(cal(C)_1 | x)$ and $p(cal(C)_2 | x)$.

For many applications, minimizing the misclassification rate may not be optimal. Consider the cancer example again: it would be better to predict a score in $[0, 1]$, rather than a full yes/no. If a patient does have cancer,
but is classified as not having cancer, the consequences are tragic. However, if the prediction is around $0.48$ (low enough to be considered not having cancer if binary labels are used), the practitioner can see that the model
was not very certain in its prediction (this is not exactly what we are doing, but just for intuition).

In such a case, a loss function makes more sense. The loss is non-zero iff the predicted class doesn't match the true class. You can build a loss matrix $L_(k j)$, where the element $k$ corresponds to the true class, $cal(C)_k$,
and $j$ corresponds to the false class $cal(C)_j$:

$ L_(k j) =
mat(
  "True ↓ / Assigned →", "Normal", "Cancer";
  "Normal", 0, 1;
  "Cancer", 1000, 0
) . $

An optimal solution obviously minmizes the loss function. We can calculate the expected value of the loss:

$ E[L] = sum_k sum_j integral_(cal(R)_j) L_(k j) p(bold(x), cal(C)_k) dif bold(x) $

Again, $p(bold(x), cal(C)_k)$ can be replaced by $p(cal(C)_k | bold(x))$.

It makes sense to assess the model's confidence and leave the classification to a human expert whenever the model is uncertain. This is called the *reject option*.
This happens when the joint distributions $p(bold(x), cal(C)_k)$ are all about equal (same (un)certainty for all classes). This is avoided if one class has a large $p(cal(C)_k | bold(x)$.
Thus, we reject all predictions where the probability of the predicted class is less than a threshold $theta$ (the predicted class has the highest probability out of all classes).

More advanced decision theory models can merge the inference and decision stages into one! Such a function is called a *discriminant function*. To summarize all methods to solve a decision theory problem:
- Solve the inference problem $p(bold(x) | cal(C)_k)$ for each class $cal(C)_k$, then use the bayes theorem to get $p(cal(C)_k | bold(x))$. Use either the misclassification rate or loss matrix to evaluate the decisions.
  The advantage of this method is that we can marginalize out the probability $p(bold(x))$, which allows us to judge whether an unseen data point makes sense given our model. It is the most expensive, though.
  This approach is called *generative*.
- Solve the posterior $p(cal(C)_k | bold(x))$ directly. Use either the misclassification rate or loss matrix to evaluate the decisions. This approach is simpler and less powerful, but often sufficient.
  It's called *discriminative*.
- Find a discriminant function $f(x)$, which maps each input $x$ to a class label. For example, in a binary classification problem, this is often by finding a decision boundary which separates the training data
  and can also be used to classify unseen data. A neural network is an example of a discriminant function.

Discriminant functions have the disadvantage of not evaluating $p(cal(C)_k | bold(x))$. If such a discriminant model outputs a confidence score (e.g. softmax), then it is a very powerful and efficient way of solving
a decision theory problem. The only issue is that we can't calculate $p(bold(x))$ to judge new data.

== Further Reading

- #link("https://www.microsoft.com/en-us/research/wp-content/uploads/2006/01/Bishop-Pattern-Recognition-and-Machine-Learning-2006.pdf")[Bishop 1.5]
