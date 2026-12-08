= Common Fourier Transforms

- A pure sine wave becomes two impulses at its $f$ and $-f$.
- A box becomes a sinc.
- A Gaussian becomes another Gaussian. If $g$ is a wide gaussian, then it's thin in frequency space, and vice versa.
- A triangle becomes a sinc squared.
- A comb with distance $d$ becomes another comb with distance $1/d$.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/common-fourier-transforms/pairs.html",
    title: "Common Fourier pairs",
    style: "width: 100%; height: 720px; border: 1px solid #ddd; border-radius: 8px;",
))
