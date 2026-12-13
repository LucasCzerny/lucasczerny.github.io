= Laplacian of Gaussian (LoG)

Laplacian filters are derivative filters: when an image is convolved with such a filter, the values at each pixel position correspond to the second derivative at that point:

$ L(x,y)=nabla^2 f(x,y)=frac(∂^2 f, ∂ x^2)+frac(∂^2 f, ∂ y^2) . $

It can be approximated using a filter like:

```text
 0  1  0
 1 -4  1
 0  1  0
```

This is a negative Laplacian, but it's also possible to invert it to get a positive Laplacian by inverting it. It doesn't make a difference.

Derivative filters are very sensitive to noise, which is why it makes sense to smooth the image using a Gaussian filter before applying it. This operation can be combined into a \~9×9 filter, like this one:

```text
   0   0   3   2   2   2   3   0   0
   0   2   3   5   5   5   3   2   0
   3   3   5   3   0   3   5   3   3
   2   5   3 -12 -23 -12   3   5   2
   2   5   0 -23 -40 -23   0   5   2
   2   5   3 -12 -23 -12   3   5   2
   3   3   5   3   0   3   5   3   3
   0   2   3   5   5   5   3   2   0
   0   0   3   2   2   2   3   0   0
```

The LoG operator will be \~0 at uniform areas. At an edge, it will also be 0, but on one side of the edge, it will be positive and negative on the other side.

== Further Resources

- #link("https://academic.mu.edu/phys/matthysd/web226/Lab02.htm")[Laplacian of Gaussian Filter]
