= Sampling and Reconstruction

A continuous signal $f(x)$ can be sampled by multiplying it with a comb filter, which is a sum of equally-spaced dirac impulses.

Due to the #link("convolution-theorem.html")[convolution theorem], multiplying those functions results in their frequencies being convolved. The comb filter creates replicas of the original signal's frequency.
To get rid of them, you need to multiply the frequency space with a box filter (low-pass filter).
#link("common-fourier-transforms.html")[The fourier transform of a box is a sinc.] This means that the discrete signal ($= f(x) * "comb filter"$) is interpolated with a sinc.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/sampling-and-reconstruction/sampling.html",
    title: "Sampling and reconstruction",
    style: "width: 100%; height: 720px; border: 1px solid #ddd; border-radius: 8px;",
))

In practice, a Gaussian is used in space instead of a sinc.

If the frequency band of the signal is small enough, then the signal can be reconstructed precisely. Applying the box filter in the last step produces the same function in frequency space that we had at the beginning, and the frequency spectrum of the signal is unique.

However, aliasing occurs when:
- the comb filter is spaced too far apart -> the combs in frequency space get closer -> the replicas overlap
- the frequency spectrum of the signal is very wide -> the replicas may overlap even with a higher sampling frequency

In a video game, aliasing can occur when a high-resolution texture is far away and is only sampled a couple of times. In that case, you can either increase the sampling frequency (see #link("#")[texture filtering], #link("#")[anti-aliasing]) or decrese the texture resolution when the tree is far away (see #link("#")[mip-mapping]).
