= Laplacian Pyramid

A Laplacian pyramid is an optimization of the #link("gaussian-pyramid.html")[Gaussian pyramid]. It reduces storage demands by only storing the lowest level fully. Then, on the other levels, it just stores the differences.

Say the lowest level is level 3. To get the full resolution image (level 0), you would have to expand level 3 to the size of level 2, then reconstruct the level 2 image using the difference. Then expand that image to the size of level 1, ... all the way until level 0.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/laplacian-pyramid/pyramid.html",
    title: "The Laplacian pyramid",
    style: "width: 100%; height: 560px; border: 1px solid #ddd; border-radius: 8px;",
))
