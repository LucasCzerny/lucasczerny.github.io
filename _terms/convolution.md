---
title: Convolution
tags: [signal-processing, computer-graphics, computer-vision, multimedia]
---

A convolution is an operation where one function is moved along another function.

f usually stays in place while g moves across the x-axis. At each t, the integral of their product is calculated from -∞ to +∞.

![Convolution](/assets/images/convolution.svg)

{% include visualization.html name="convolution" title="Interactive convolution of two boxes" height="620" caption="Drag the slider or the plot to move *g*. Both boxes are one unit tall, so the shaded area equals the convolution value at each shift." %}
