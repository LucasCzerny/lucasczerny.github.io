= Signed Distance Fields

The following is an implementation of signed distance fields for rounded rectangles.

Here, the rectangles will use the following vertex data:

```slang
struct Vertex_Data {
    float2 pos;
    float2 uv;
    float4 color;
    uint image_index;
    float4 corner_radius;
    float4 border_width;
    float2 half_size;
    float2 center;
}
```

Using:

```slang
const int LEFT = 0;
const int RIGHT = 1;
const int TOP = 2;
const int BOTTOM = 3;
```

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/signed-distance-fields/rect.html",
    title: "Rectangle parameters",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

Note: The `corner_radius` field will be explained later.

All positions/sizes are in pixels.

In the vertex shader, we:
- Compute NDC coordinates
- Shift the `local_pos` such that the center of the rect is $(0, 0)$ (still in pixels)
- Pass data to our fragment shader

```slang
[shader("vertex")]
Fragment_Data vertex_main(Vertex_Data input) {
    float2 ndc = (input.pos.xy / screen_size) * 2.0 - 1.0;

    Fragment_Data output;
    output.pos = float4(ndc, 0.0, 1.0);
    output.local_pos = input.pos.xy - center;
    output.uv = input.uv;
    output.color = input.color;
    output.image_index = input.image_index;
    output.corner_radius = input.corner_radius;
    output.border_width = input.border_width;
    output.half_size = input.half_size;

    return output;
}
```

Now, it's very easy to figure out which quadrant we're in:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/signed-distance-fields/rect.html?quadrant=1",
    title: "Rectangle quadrant vector",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

Now that we know which quadrant we're in, we will optimize our code by taking the absolute value of our direction vector. This will cause it to always be in the top right quadrant.
If we didn't do this, we would have four cases (top right, top left, bottom left, bottom right), but the calculations in those quadrants would be almost identical, except for some signs.
It's cleaner if we keep only one case. We still need to know which quadrant we're _actually in_ so that we can get the correct border radius and corner radius.

In the fragment shader:

```slang
float2 local_pos = abs(input.local_pos);
```

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/signed-distance-fields/rect.html?quadrant=2",
    title: "Reflected direction in the top-right quadrant",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

The size of the top-right quadrant is `half_size`. Now, we should introduce `corner_radius`. Think about drawing a circle in each corner of the rectangle. The circle should touch the outer border of our rectangle. Here,
the blue "band" is the border of the rectangle. If there is no border, it should just touch the edges of the rectangle. For now, while we talk about the `corner_radius`, we will assume there is no border around the rectangle, such that
we just get a rounded rect without a border.

Obviously, if `corner_radius` is set, the corner should not be a 90 degree angle anymore. It will instead follow the circle segment, as shown in red:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/signed-distance-fields/rect.html?corners=1",
    title: "Corner radius circles in each quadrant",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

With:

```slang
const int TOP_LEFT = 0;
const int TOP_RIGHT = 1;
const int BOTTOM_LEFT = 2;
const int BOTTOM_RIGHT = 3;
```

For the top right quadrant, we only care about the top right segment of the circle. For the bottom left quadrant, we only care about the bottom left segment of the circle. Etc.

Where is the center of the circle? It is simply at `half_size - corner_radius`. For example, if `local_pos` pointed to top left (as in the second visualization), we would calculate `corner_center[TOP_LEFT] = half_size - corner_radius[TOP_LEFT]`.

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/signed-distance-fields/rect.html?centers=1",
    title: "Corner circle centers",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

To simplify the formulas, the following notation will be used from now on:
- `local_pos` is actually `abs(local_pos)` (so, in the code, there would be a line `float2 local_pos = abs(input.local_pos)`)
- `corner_center` is the center of the circle we will draw in the top right
- `corner_radius` is the associated radius
This way, we can just focus on the top right quadrant.

Let's now calculate the vector from the center of the circle to `local_pos`. In code, this is:

```slang
float2 center_to_pos = local_pos - circle_center;
```

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/signed-distance-fields/rect.html?vector=1",
    title: "Vector from abs(local_pos) to the top-right corner center",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

Note that, if either the x or y component of that direction is negative, we are inside of the rectangle and can simply color the fragment.
It gets interesting when both are $> 0$. This means our fragment is to the top-right compared to the center of the circle. But we still don't know if we are inside of the circle or outside.

As we require both x and y of `center_pos` to be $> 0$, we can use the max function:

```slang
center_to_pos = max(center_to_pos, 0.0);
```

We can use the length of that arrow to check if we are inside or outside:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/signed-distance-fields/clamped-vector.html",
    title: "Length of max(q, 0)",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

By subtracing the corner radius from the length of the `center_to_pos` vector, we also know how far outside/inside we are. This is useful for antialiasing:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/signed-distance-fields/final-sdf.html",
    title: "Rounded rectangle smoothness",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

Drawing a border is not too hard now. Basically just create an inner rectangle by subtracting the border_width from the `half_size` and also from the `corner_radius`. The rest of the calculations are the same:

```slang
float2 inner_half_size = max(input.half_size - border_width, 0.0);
float inner_corner_radius = max(corner_radius - border_width, 0.0);
float2 inner_circle_center = inner_half_size - inner_corner_radius;
// etc ...
```

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/signed-distance-fields/border.html",
    title: "Border from an inner rectangle",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

To be able to use antialising (smooth borders), we need to update our distance calculation. We already have the correct distance if we're at least one component of `center_to_pos` is positive. But when both are negative, the arrow points "inside", and we
need to know how far inside it points. Thus, we'll add the following term to the `distance`:

```slang
float distance = length(max(center_to_pos, 0.0)) + min(max(center_to_pos.x, center_to_pos.y), 0.0);
```

The white arrow in the visualization below is `center_to_pos`:

#html.elem("iframe", attrs: (
    src: "../../../assets/visualizations/signed-distance-fields/center-offset-term.html",
    title: "Center offset term",
    style: "width: 100%; height: 520px; border: 1px solid #ddd; border-radius: 8px;",
))

== Result

#image("../../assets/images/sdf.png", width: 100%)

== Full Shader

```slang
struct Vertex_Data {
    float2 pos;
    float2 uv;
    float4 color;
    float4 border_color;
    uint image_index;
    float4 corner_radius;
    float4 border_width;
    float2 half_size;
    float2 center;
}

struct Fragment_Data {
    float4 pos : SV_Position;
    float2 local_pos;
    float2 uv;
    float4 color;
    float4 border_color;
    uint image_index;
    float4 corner_radius;
    float4 border_width;
    float2 half_size;
};

[vk::constant_id(0)]
const uint NUM_IMAGES = 32;

const static float SMOOTHNESS = 1.0;

[[vk::binding(0, 0)]]
Sampler2D ui_images[NUM_IMAGES];

[[vk::push_constant]]
float2 screen_size;

[shader("vertex")]
Fragment_Data vertex_main(Vertex_Data input) {
    float2 ndc = (input.pos.xy / screen_size) * 2.0 - 1.0;

    Fragment_Data output;
    output.pos = float4(ndc, 0.0, 1.0);
    output.local_pos = input.pos.xy - input.center;
    output.uv = input.uv;
    output.color = input.color;
    output.border_color = input.border_color;
    output.image_index = input.image_index;
    output.corner_radius = input.corner_radius;
    output.border_width = input.border_width;
    output.half_size = input.half_size;

    return output;
}

[shader("pixel")]
float4 fragment_main(Fragment_Data input) : SV_Target0 {
    const int LEFT = 0;
    const int RIGHT = 1;
    const int TOP = 2;
    const int BOTTOM = 3;

    // const int TOP_LEFT = 0b00;
    // const int TOP_RIGHT = 0b01;
    // const int BOTTOM_LEFT = 0b10;
    // const int BOTTOM_RIGHT = 0b11;

    // no if's to avoid warp divergence
    int right = int(step(0.0, input.local_pos.x));
    int bottom = int(step(0.0, input.local_pos.y));
    int quadrant = right | bottom << 1;

    float2 local_pos = abs(input.local_pos);
    float corner_radius = input.corner_radius[quadrant];
    float2 circle_center = input.half_size - corner_radius;

    float2 center_to_pos = local_pos - circle_center;
    float distance = length(max(center_to_pos, 0.0)) + min(max(center_to_pos.x, center_to_pos.y), 0.0);
    float distance_from_border = distance - corner_radius;

    float border_x = lerp(
        input.border_width[LEFT],
        input.border_width[RIGHT],
        float(right)
    );
    float border_y = lerp(
        input.border_width[TOP],
        input.border_width[BOTTOM],
        float(bottom)
    );
    float2 border_width = float2(border_x, border_y);

    float2 inner_half_size = max(input.half_size - border_width, 0.0);

    float inner_corner_radius = max(corner_radius - max(border_x, border_y), 0.0);
    float2 inner_circle_center = inner_half_size - inner_corner_radius;

    float2 inner_center_to_pos = local_pos - inner_circle_center;
    float inner_distance = length(max(inner_center_to_pos, 0.0)) + min(max(inner_center_to_pos.x, inner_center_to_pos.y), 0.0);
    float inner_distance_from_border = inner_distance - inner_corner_radius;

    float outer_coverage = 1.0 - smoothstep(-SMOOTHNESS, SMOOTHNESS, distance_from_border);
    float inner_coverage = 1.0 - smoothstep(-SMOOTHNESS, SMOOTHNESS, inner_distance_from_border);
    float border_coverage = max(outer_coverage - inner_coverage, 0.0);

    float4 fill_color = ui_images[input.image_index].Sample(input.uv) * input.color;
    float4 color = fill_color * inner_coverage + input.border_color * border_coverage;

    return color;
}
```
