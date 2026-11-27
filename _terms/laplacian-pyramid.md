---
title: Laplacian Pyramid
tags: [computer-vision, image-processing]
---

A Laplacian pyramid is an optimization of the [Gaussian pyramid]({{ '/terms/gaussian-pyramid/' | relative_url }}). It reduces storage demands by only storing the lowest level fully. Then, on the other levels, it just stores the differences.

Say the lowest level is level 3. To get the full resolution image (level 0), you would have to expand level 3 to the size of level 2, then reconstruct the level 2 image using the difference. Then expand that image to the size of level 1, ... all the way until level 0.

![The Laplacian pyramid: Gaussian levels and their Laplacian differences](/assets/images/laplacian-pyramid.jpg)
