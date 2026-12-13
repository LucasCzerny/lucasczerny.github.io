= Fourier Transform

The fourier transform takes an arbitrary signal as its input and deconstructs it into a sum of sine waves with different frequences.
It returns a #link("frequency-spectrum.html")[frequency spectrum], which shows the frequency on the x-axis and the intensity on the y-axis.

You can think of the fourier transform as wrapping the signal around a circle (the frequency corresponds to the cycles per second).
The rotation around the circle represents the passing of time, and the distance of that graph from the origin of the circle corresponds to the intensity of the signal.

Then, the frequency graph on the bottom can be calculated as follows:
- Calculate the center of mass of the graph wrapped around the circle
- Plot the x value of the center of mass on the y axis of the frequency graph

Note: the actual fourier transform is _slightly_ different, but just by a constant factor, see below.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/fourier-transform/winding.html",
    title: "Winding a signal around a circle",
    style: "width: 100%; height: 720px; border: 1px solid #ddd; border-radius: 8px;",
))

You can see that the spikes correspond to the frequencies of the sine waves given in the input signal (here, the input signal is always a sum of perfect sine waves).

The inverse of this "almost fourier transform" is the "almost fourier transform" itself. If you wanted to remove a frequency from a signal, you can calculate its fourier transform, remove the spike in the frequency graph, then apply the fourier transform to the altered frequency graph to get something close to the original signal, just without that one frequency (TODO: why "close to"?).

This operation can be written mathematically by using the formula $e^(i t)$ for #link("../cool-math-stuff/complex-number-rotation.html")[rotation in the complex plane]. Typically, $t = 2 pi$ for a full rotation, but we will add $2 pi$ as a multiplicative factor to the exponent such that a full rotation is done at $t = 1$.
Then, we will also add the frequency $f$, which controls the winding speed. If $f = 1/10$, then we will do $1$ full rotation in 10 seconds.
Also, the convention is to rotate clockwise, so we will need to invert the exponent.

$ e^(-2 pi i f t) . $

Now, given the input signal $g(t)$, the wound-up function with winding frequency $f$ is simply:

$ g(t) * e^(-2 pi i f t) . $

But how do you calculate the center of mass? If you take a certain number of samples of $g(t)$ and observe where they end up on the wound-up graph, you can approximate the center of mass:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/fourier-transform/sampling-center-of-mass.html",
    title: "Sampling the center of mass",
    style: "width: 100%; height: 600px; border: 1px solid #ddd; border-radius: 8px;",
))

This yields:

$ 1/N * sum_k=1^N g(t_k) * e^(-2 pi i f t_k) . $

Even better: let $N -> inf$:

$ accent(g, hat) (f) = 1 / (t_2 - t_1) integral_(t_1)^(t_2) g(t_k) * e^(-2 pi i f t_k) . $

Now, here's how this "almost fourier transform" differs from the real one: in practice, $1 / t_2 - t_1$ is omitted. So if our original signal spanned $4$ seconds ($t_1 = 0, t_2 = 4$), then the center of mass vector would be scaled by a factor of $4$.

$ accent(g, hat) (f) = integral_(t_1)^(t_2) g(t_k) * e^(-2 pi i f t_k) . $

Note: often, $t_1 = -inf and t_2 = inf$

And here's some real fucking shit: up until now, we've only plotted the x-axis of the center of mass. This corresponds to the real part of the frequency response $f$. But the full response is a 2-dimensional complex number.
Thus, you commonly plot the magnitude of the fourier transform.

== Further Resources

- #link("https://www.youtube.com/watch?v=spUNpyF58BY")[But what is the Fourier Transform? A visual introduction.]
