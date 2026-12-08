= Frequency Spectrum

A Fourier-Transform (or DCT, ...) takes a function as input and outputs another function that describes the extent to which various frequencies are present in the original function.

This works best for natural images (which is why JPG works best on natural images). In the graph below, you can see the decomposition of a natural image and a rendered image. The red graphs show the intensities along the line (if the image was RGB, there would be 3 separate graphs for each color channel). This graph can be decomposed into a weighted sum of (co)sine waves. The frequencies of those waves are shown in the blue graphs.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/frequency-spectrum/natural-vs-rendered.html",
    title: "Natural vs rendered image",
    style: "width: 100%; height: 560px; border: 1px solid #ddd; border-radius: 8px;",
))

The natural spectrum stops at the sensor's resolution limit. The rendered image is made of hard edges, so its spectrum keeps producing high-frequency structure all the way out.

It's not possible to perfectly represent the box graph present in the artificial image. You can add as many high frequency sine waves as you like, and you will get a slightly better approximation with each one, but you will eventually hit a wall and the error will converge.

The fourier transform of a box is the sinc function. The amplitude approaches 0 the further we move away from 0 but never truly reaches 0.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/frequency-spectrum/box-fourier.html",
    title: "Box and sinc Fourier pair",
    style: "width: 100%; height: 720px; border: 1px solid #ddd; border-radius: 8px;",
))

Also, the width of the function in space is inversely proportional to its width in the frequency spectrum. See #link("fourier-transform.html")[Fourier Transform] for more details.

== Further Resources

- #link("https://www.youtube.com/shorts/as6zfjb2_og")[How SINC(X) is a SQUARE WAVE!?]
