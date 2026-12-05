# Referencia: visualize

## visualize/color.rs

The ICC profile used to convert from CMYK to RGB.

This is a minimal CMYK profile that only contains the necessary information
to convert from CMYK to RGB. It is based on the CGATS TR 001-1995
specification. See
<https://github.com/saucecontrol/Compact-ICC-Profiles#cmyk>.
    static CMYK_TO_XYZ: LazyLock<ColorProfile> = LazyLock::new(|| {

The target sRGB profile.
    static SRGB_PROFILE: LazyLock<ColorProfile> = LazyLock::new(ColorProfile::new_srgb);

A color in a specific color space.

Typst supports:
- sRGB through the @color.rgb[`rgb` function]
- Device CMYK through the @color.cmyk[`cmyk` function]
- D65 Gray through the @color.luma[`luma` function]
- Oklab through the @color.oklab[`oklab` function]
- Oklch through the @color.oklch[`oklch` function]
- Linear RGB through the @color.linear-rgb[`color.linear-rgb` function]
- HSL through the @color.hsl[`color.hsl` function]
- HSV through the @color.hsv[`color.hsv` function]
- Color spaces described by spot colorants through the
  @color.spot[`color.spot` type]

All color spaces except for CMYK and spot colorants have alpha channels.

Throughout the documentation, we use the term _process color_ for colors
that can be blended with each other (currently all colors other than spot
colors). In this term, _process_ signifies that the shade is being created
throughout the printing process instead of ahead of time.

= Example <example>
```example
#rect(fill: aqua)
```

= Predefined colors <predefined-colors>
Typst defines the following built-in colors:

#docs-table(
  table.header[Color][Definition],

  [`black`],
  [`{luma(0)}`],

  [`gray`],
  [`{luma(170)}`],

  [`silver`],
  [`{luma(221)}`],

  [`white`],
  [`{luma(255)}`],

  [`navy`],
  [`{rgb("#001f3f")}`],

  [`blue`],
  [`{rgb("#0074d9")}`],

  [`aqua`],
  [`{rgb("#7fdbff")}`],

  [`teal`],
  [`{rgb("#39cccc")}`],

  [`eastern`],
  [`{rgb("#239dad")}`],

  [`purple`],
  [`{rgb("#b10dc9")}`],

  [`fuchsia`],
  [`{rgb("#f012be")}`],

  [`maroon`],
  [`{rgb("#85144b")}`],

  [`red`],
  [`{rgb("#ff4136")}`],

  [`orange`],
  [`{rgb("#ff851b")}`],

  [`yellow`],
  [`{rgb("#ffdc00")}`],

  [`olive`],
  [`{rgb("#3d9970")}`],

  [`green`],
  [`{rgb("#2ecc40")}`],

  [`lime`],
  [`{rgb("#01ff70")}`],
)

The predefined colors and the most important color constructors are
available globally and also in the color type's scope, so you can write
either `color.red` or just `red`.

```preview
#let colors = (
  "black", "gray", "silver", "white",
  "navy", "blue", "aqua", "teal",
  "eastern", "purple", "fuchsia",
  "maroon", "red", "orange", "yellow",
  "olive", "green", "lime",
)

#set text(font: "PT Sans")
#set page(width: auto)
#grid(
  columns: 9,
  gutter: 10pt,
  ..colors.map(name => {
      let col = eval(name)
      let luminance = luma(col).components().first()
      set text(fill: white) if luminance < 50%
      set square(stroke: black) if col == white
      set align(center + horizon)
      square(size: 50pt,  fill: col, name)
  })
)
```

= Predefined color maps <predefined-color-maps>
Typst also includes a number of preset color maps that can be used for
@gradient:stops[gradients]. These are simply arrays of colors defined in the
module `color.map`.

```example
#circle(fill: gradient.linear(..color.map.crest))
```

#docs-table(
  table.header[Map][Details],

  [`turbo`],
  [
    A perceptually uniform rainbow-like color map. Read
    #link("https://ai.googleblog.com/2019/08/turbo-improved-rainbow-colormap-for.html")[this blog post]
    for more details.
  ],

  [`cividis`],
  [
    A blue to gray to yellow color map. See
    #link("https://bids.github.io/colormap/")[this blog post] for more
    details.
  ],

  [`rainbow`],
  [
    Cycles through the full color spectrum. This color map is best used by
    setting the interpolation color space to @color.hsl[HSL]. The rainbow
    gradient is *not suitable* for data visualization because it is not
    perceptually uniform, so the differences between values become unclear
    to your readers. It should only be used for decorative purposes.
  ],

  [`spectral`],
  [Red to yellow to blue color map.],

  [`viridis`],
  [A purple to teal to yellow color map.],

  [`inferno`],
  [A black to red to yellow color map.],

  [`magma`],
  [A black to purple to yellow color map.],

  [`plasma`],
  [A purple to pink to yellow color map.],

  [`rocket`],
  [A black to red to white color map.],

  [`mako`],
  [A black to teal to white color map.],

  [`coolwarm`],
  [A blue to white to red color map with smooth transitions.],

  [`vlag`],
  [A light blue to white to red color map.],

  [`icefire`],
  [A light teal to black to orange color map.],

  [`flare`],
  [A orange to purple color map that is perceptually uniform.],

  [`crest`],
  [A light green to blue color map.],
)

Some popular presets are not included because they are not available under a
free licence. Others, like
#link("https://jakevdp.github.io/blog/2014/10/16/how-bad-is-your-colormap/")[Jet],
are not included because they are not color blind friendly. Feel free to use
or create a package with other presets that are useful to you!

```preview
#set page(width: auto, height: auto)
#set text(font: "PT Sans", size: 8pt)

#let maps = (
  "turbo", "cividis", "rainbow", "spectral",
  "viridis", "inferno", "magma", "plasma",
  "rocket", "mako", "coolwarm", "vlag",
  "icefire", "flare", "crest",
)

#stack(dir: ltr, spacing: 3pt, ..maps.map((name) => {
  let map = eval("color.map." + name)
  stack(
    dir: ttb,
    block(
      width: 15pt,
      height: 100pt,
      fill: gradient.linear(..map, angle: 90deg),
    ),
    block(
      width: 15pt,
      height: 32pt,
      move(dy: 8pt, rotate(90deg, name)),
    ),
  )
}))
```
    #[ty(scope, cast)]
    #[derive(Clone, PartialEq, Eq, Hash)]
    pub enum Color {

A process color.
    Process(ProcessColor),

A spot color.
    Spot(SpotColor),

    #[scope]
The module of preset color maps.
    pub const MAP: fn() -> Module = || typst_utils::singleton!(Module, map()).clone();

Create a grayscale color.

A grayscale color is represented internally by a single `lightness`
component.

These components are also available using the
@color.components[`components`] method.

```example
#for x in range(250, step: 50) {
  box(square(fill: luma(x)))
}
```
    #[func]
    pub fn luma(

The lightness component.
    #[external]
    lightness: Component,

The alpha component.
    #[external]
    alpha: RatioComponent,

Alternatively: The color to convert to grayscale.

If this is given, the `lightness` should not be given.
    #[external]
    color: Color,

Create an #link("https://bottosson.github.io/posts/oklab/")[Oklab]
color.

This color space is well suited for the following use cases:
- Color manipulation such as saturating while keeping perceived hue
- Creating grayscale images with uniform perceived lightness
- Creating smooth and uniform color transition and gradients

A linear Oklab color is represented internally by an array of four
components:
- lightness (@ratio)
- a (@float or @ratio. Ratios are relative to `{0.4}`; meaning `{50%}`
  is equal to `{0.2}`)
- b (@float or @ratio. Ratios are relative to `{0.4}`; meaning `{50%}`
  is equal to `{0.2}`)
- alpha (@ratio)

These components are also available using the
@color.components[`components`] method.

```example
#square(
  fill: oklab(27%, 20%, -3%, 50%)
)
```
    #[func]
    pub fn oklab(

The lightness component.
    #[external]
    lightness: RatioComponent,

The a ("green/red") component.
    #[external]
    a: ChromaComponent,

The b ("blue/yellow") component.
    #[external]
    b: ChromaComponent,

The alpha component.
    #[external]
    alpha: RatioComponent,

Alternatively: The color to convert to Oklab.

If this is given, the individual components should not be given.
    #[external]
    color: Color,

Create an #link("https://bottosson.github.io/posts/oklab/")[Oklch]
color.

This color space is well suited for the following use cases:
- Color manipulation involving lightness, chroma, and hue
- Creating grayscale images with uniform perceived lightness
- Creating smooth and uniform color transition and gradients

A linear Oklch color is represented internally by an array of four
components:
- lightness (@ratio)
- chroma (@float or @ratio. Ratios are relative to `{0.4}`; meaning
  `{50%}` is equal to `{0.2}`)
- hue (@angle)
- alpha (@ratio)

These components are also available using the
@color.components[`components`] method.

```example
#square(
  fill: oklch(40%, 0.2, 160deg, 50%)
)
```
    #[func]
    pub fn oklch(

The lightness component.
    #[external]
    lightness: RatioComponent,

The chroma component.
    #[external]
    chroma: ChromaComponent,

The hue component.
    #[external]
    hue: Angle,

The alpha component.
    #[external]
    alpha: RatioComponent,

Alternatively: The color to convert to Oklch.

If this is given, the individual components should not be given.
    #[external]
    color: Color,

Create an RGB(A) color with linear luma.

This color space is similar to sRGB, but with the distinction that the
color component are not gamma corrected. This makes it easier to perform
color operations such as blending and interpolation. Although, you
should prefer to use the @color.oklab[`oklab` function] for these.

A linear RGB(A) color is represented internally by an array of four
components:
- red (@ratio)
- green (@ratio)
- blue (@ratio)
- alpha (@ratio)

These components are also available using the
@color.components[`components`] method.

```example
#square(fill: color.linear-rgb(
  30%, 50%, 10%,
))
```
    #[func(title = "Linear RGB")]
    pub fn linear_rgb(

The red component.
    #[external]
    red: Component,

The green component.
    #[external]
    green: Component,

The blue component.
    #[external]
    blue: Component,

The alpha component.
    #[external]
    alpha: Component,

Alternatively: The color to convert to linear RGB(A).

If this is given, the individual components should not be given.
    #[external]
    color: Color,

Create an RGB(A) color.

The color is specified in the sRGB color space.

An RGB(A) color is represented internally by an array of four
components:
- red (@ratio)
- green (@ratio)
- blue (@ratio)
- alpha (@ratio)

These components are also available using the
@color.components[`components`] method.

```example
#square(fill: rgb("#b1f2eb"))
#square(fill: rgb(87, 127, 230))
#square(fill: rgb(25%, 13%, 65%))
```
    #[func(title = "RGB")]
    pub fn rgb(

The red component.
    #[external]
    red: Component,

The green component.
    #[external]
    green: Component,

The blue component.
    #[external]
    blue: Component,

The alpha component.
    #[external]
    alpha: Component,

Alternatively: The color in hexadecimal notation.

Accepts three, four, six or eight hexadecimal digits and optionally
a leading hash.

If this is given, the individual components should not be given.

```example
#text(16pt, rgb("#239dad"))[
  *Typst*
]
```
    #[external]
    hex: Str,

Alternatively: The color to convert to RGB(a).

If this is given, the individual components should not be given.
    #[external]
    color: Color,

Create a CMYK color.

This is useful if you want to target a specific printer. The conversion
to RGB for display preview might differ from how your printer reproduces
the color.

A CMYK color is represented internally by an array of four components:
- cyan (@ratio)
- magenta (@ratio)
- yellow (@ratio)
- key (@ratio)

These components are also available using the
@color.components[`components`] method.

Note that CMYK colors are not currently supported when PDF/A output is
enabled.

```example
#square(
  fill: cmyk(27%, 0%, 3%, 5%)
)
```
    #[func(title = "CMYK")]
    pub fn cmyk(

The cyan component.
    #[external]
    cyan: RatioComponent,

The magenta component.
    #[external]
    magenta: RatioComponent,

The yellow component.
    #[external]
    yellow: RatioComponent,

The key component.
    #[external]
    key: RatioComponent,

Alternatively: The color to convert to CMYK.

If this is given, the individual components should not be given.
    #[external]
    color: Color,

Create an HSL color.

This color space is useful for specifying colors by hue, saturation and
lightness. It is also useful for color manipulation, such as saturating
while keeping perceived hue.

An HSL color is represented internally by an array of four components:
- hue (@angle)
- saturation (@ratio)
- lightness (@ratio)
- alpha (@ratio)

These components are also available using the
@color.components[`components`] method.

```example
#square(
  fill: color.hsl(30deg, 50%, 60%)
)
```
    #[func(title = "HSL")]
    pub fn hsl(

The hue angle.
    #[external]
    hue: Angle,

The saturation component.
    #[external]
    saturation: Component,

The lightness component.
    #[external]
    lightness: Component,

The alpha component.
    #[external]
    alpha: Component,

Alternatively: The color to convert to HSL.

If this is given, the individual components should not be given.
    #[external]
    color: Color,

Create an HSV color.

This color space is useful for specifying colors by hue, saturation and
value. It is also useful for color manipulation, such as saturating
while keeping perceived hue.

An HSV color is represented internally by an array of four components:
- hue (@angle)
- saturation (@ratio)
- value (@ratio)
- alpha (@ratio)

These components are also available using the
@color.components[`components`] method.

```example
#square(
  fill: color.hsv(30deg, 50%, 60%)
)
```
    #[func(title = "HSV")]
    pub fn hsv(

The hue angle.
    #[external]
    hue: Angle,

The saturation component.
    #[external]
    saturation: Component,

The value component.
    #[external]
    value: Component,

The alpha component.
    #[external]
    alpha: Component,

Alternatively: The color to convert to HSL.

If this is given, the individual components should not be given.
    #[external]
    color: Color,

Extracts the components of this color.

The size and values of this array depends on the color space. You can
obtain the color space using @color.space[`space`]. Below is a table of
the color spaces and their components:

#docs-table(
  table.header[Color space][C1][C2][C3][C4],

  [@color.luma[`luma`]],
  [Lightness],
  [],
  [],
  [],

  [@color.oklab[`oklab`]],
  [Lightness],
  [`a`],
  [`b`],
  [Alpha],

  [@color.oklch[`oklch`]],
  [Lightness],
  [Chroma],
  [Hue],
  [Alpha],

  [@color.linear-rgb[`linear-rgb`]],
  [Red],
  [Green],
  [Blue],
  [Alpha],

  [@color.rgb[`rgb`]],
  [Red],
  [Green],
  [Blue],
  [Alpha],

  [@color.cmyk[`cmyk`]],
  [Cyan],
  [Magenta],
  [Yellow],
  [Key],

  [@color.hsl[`hsl`]],
  [Hue],
  [Saturation],
  [Lightness],
  [Alpha],

  [@color.hsv[`hsv`]],
  [Hue],
  [Saturation],
  [Value],
  [Alpha],

  [@color.spot[`spot`]],
  [Tint],
  none,
  none,
  none,
)

For the meaning and type of each individual value, see the documentation
of the corresponding color space. The alpha component is optional and
only included if the `alpha` argument is `true`. The length of the
returned array depends on the number of components and whether the alpha
component is included.

```example
// note that the alpha component is included by default
#rgb(40%, 60%, 80%).components()
```
    #[func]
    pub fn components(

Whether to include the alpha component.
    #[named]
    #[default(true)]
    alpha: bool,

Returns the constructor function for this color's space.

Returns one of:
- @color.luma[`luma`]
- @color.oklab[`oklab`]
- @color.oklch[`oklch`]
- @color.linear-rgb[`linear-rgb`]
- @color.rgb[`rgb`]
- @color.cmyk[`cmyk`]
- @color.hsl[`hsl`]
- @color.hsv[`hsv`]

```example
#let color = cmyk(1%, 2%, 3%, 4%)
#(color.space() == cmyk)
```
    #[func]
    pub fn space(&self) -> ColorSpace {

Returns the color's RGB(A) hex representation (such as `#ffaa32` or
`#020304fe`). The alpha component (last two digits in `#020304fe`) is
omitted if it is equal to `ff` (255 / 100%).
    #[func]
    pub fn to_hex(&self) -> EcoString {

Lightens a color by a given factor.
    #[func]
    pub fn lighten(

The factor to lighten the color by.
    factor: Ratio,

Darkens a color by a given factor.
    #[func]
    pub fn darken(

The factor to darken the color by.
    factor: Ratio,

Increases the saturation of a color by a given factor.

Only process colors can be saturated. If you want to saturate a spot
color, convert it into a process color first.
    #[func]
    pub fn saturate(

The factor to saturate the color by.
    factor: Ratio,

Decreases the saturation of a color by a given factor.

Only process colors can be desaturated. If you want to desaturate a spot
color, convert it into a process color first.
    #[func]
    pub fn desaturate(

The factor to desaturate the color by.
    factor: Ratio,

Produces the complementary color using a provided color space. You can
think of it as the opposite side on a color wheel.

```example
#square(fill: yellow)
#square(fill: yellow.negate())
#square(fill: yellow.negate(space: rgb))
```
    #[func]
    pub fn negate(

The color space used for the transformation. By default, a
perceptual color space is used.
    #[named]
    #[default]
    space: Smart<ColorSpace>,

Rotates the hue of the color by a given angle.

This function only works on color models with a well-defined hue
component, i.e. Oklch, HSL, and HSV.
    #[func]
    pub fn rotate(

The angle to rotate the hue by.
    angle: Angle,

The color space used to rotate. By default, this happens in a
perceptual color space (@color.oklch[`oklch`]).
    #[named]
    #[default(ProcessColorSpace::Oklch)]
    space: ProcessColorSpace,

Create a color by mixing two or more colors.

In color spaces with a hue component (HSL, HSV, Oklch), only two colors
can be mixed at once. Mixing more than two colors in such a space will
result in an error!

```example
#set block(height: 20pt, width: 100%)
#block(fill: red.mix(blue))
#block(fill: red.mix(blue, space: rgb))
#block(fill: color.mix(red, blue, white))
#block(fill: color.mix((red, 70%), (blue, 30%)))
```
    #[func]
    pub fn mix(

The colors, optionally with weights, specified as a pair (array of
length two) of color and weight (float or ratio).

The weights do not need to add to `{100%}`, they are relative to the
sum of all weights.
    #[variadic]
    colors: Vec<WeightedColor>,

The color space to mix in. By default, this happens in a perceptual
color space (@color.oklab[`oklab`]) or, if all colors use the same
spot colorant, using that colorant.

All colors will be converted into this color space.
    #[named]
    #[default]
    space: Smart<ColorSpace>,

Makes a color more transparent by a given factor.

This method is relative to the existing alpha value. If the scale is
positive, calculates `alpha - alpha * scale`. Negative scales behave
like `color.opacify(-scale)`.

```example
#block(fill: red)[opaque]
#block(fill: red.transparentize(50%))[half red]
#block(fill: red.transparentize(75%))[quarter red]
```
    #[func]
    pub fn transparentize(

The factor to change the alpha value by.
    scale: Ratio,

Makes a color more opaque by a given scale.

This method is relative to the existing alpha value. If the scale is
positive, calculates `alpha + scale - alpha * scale`. Negative scales
behave like `color.transparentize(-scale)`.

```example
#let half-red = red.transparentize(50%)
#block(fill: half-red.opacify(100%))[opaque]
#block(fill: half-red.opacify(50%))[three quarters red]
#block(fill: half-red.opacify(-50%))[one quarter red]
```
    #[func]
    pub fn opacify(

The scale to change the alpha value by.
    scale: Ratio,

Same as [`Color::mix`], but takes an iterator instead of a vector.
    pub fn mix_iter(

Construct a new RGBA color from 8-bit values.
    pub fn from_u8(r: u8, g: u8, b: u8, a: u8) -> Self {

Converts a 32-bit integer to an RGBA color.
    pub fn from_u32(color: u32) -> Self {

Returns the alpha channel of the color, if it has one.
    pub fn alpha(&self) -> Option<f32> {

Sets the alpha channel of the color, if it has one.
    pub fn with_alpha(self, alpha: f32) -> Self {

Scales the alpha value of a color by a given amount.

For positive scales, computes `alpha + scale - alpha * scale`. For
non-positive scales, computes `alpha + alpha * scale`.

Note that this function will fail for colors in a color space without an
alpha component.
    fn scale_alpha(&self, scale: Ratio) -> StrResult<Self> {

Converts the color to a vec of four floats.
    pub fn to_vec4(&self) -> [f32; 4] {

Converts the color to a vec of four [`u8`]s.
    pub fn to_vec4_u8(&self) -> [u8; 4] {

Convert to `ProcessColor`, using fallback for spot colors.

This is useful for rendering and export where spot colors cannot be
expressed and need to be converted to their fallback representation.
    pub fn to_process(&self) -> ProcessColor {

Colors with a well-defined color space.
    #[derive(Copy, Clone)]
    pub enum ProcessColor {

A 32-bit luma color.
    Luma(Luma),

A 32-bit L\*a\*b\* color in the Oklab color space.
    Oklab(Oklab),

A 32-bit LCh color in the Oklab color space.
    Oklch(Oklch),

A 32-bit RGB color.
    Rgb(Rgb),

A 32-bit linear RGB color.
    LinearRgb(LinearRgb),

A 32-bit CMYK color.
    Cmyk(Cmyk),

A 32-bit HSL color.
    Hsl(Hsl),

A 32-bit HSV color.
    Hsv(Hsv),

Extracts the components of this color.
    pub fn components(self, alpha: bool) -> Array {

Returns the color's RGB(A) hex representation.
    pub fn to_hex(&self) -> EcoString {

Returns the constructor function for this color's space.
    pub fn space(self) -> ProcessColorSpace {

Lightens a color by a given factor.
    pub fn lighten(self, factor: Ratio) -> ProcessColor {

Darkens a color by a given factor.
    pub fn darken(self, factor: Ratio) -> ProcessColor {

Increases the saturation of a color by a given factor.
    pub fn saturate(self, span: Span, factor: Ratio) -> SourceResult<ProcessColor> {

Decreases the saturation of a color by a given factor.
    pub fn desaturate(self, span: Span, factor: Ratio) -> SourceResult<ProcessColor> {

Produces the complementary color using a provided color space.
    pub fn negate(self, space: ProcessColorSpace) -> ProcessColor {

Construct a new RGBA color from 8-bit values.
    pub fn from_u8(r: u8, g: u8, b: u8, a: u8) -> Self {

Converts a 32-bit integer to an RGBA color.
    pub fn from_u32(color: u32) -> Self {

Returns the alpha channel of the color, if it has one.
    pub fn alpha(self) -> Option<f32> {

Sets the alpha channel of the color, if it has one.
    pub fn with_alpha(mut self, alpha: f32) -> Self {

Scales the alpha value of a color by a given amount.

For positive scales, computes `alpha + scale - alpha * scale`.
For non-positive scales, computes `alpha + alpha * scale`.
    fn scale_alpha(self, scale: Ratio) -> StrResult<Self> {

Converts the color to a vec of four floats.
    pub fn to_vec4(self) -> [f32; 4] {

Converts the color to a vec of four [`u8`]s.
    pub fn to_vec4_u8(&self) -> [u8; 4] {

Constructs a new color from hex strings like the following:
- `#aef` (shorthand, with leading hash),
- `7a03c2` (without alpha),
- `abcdefff` (with alpha).

The hash is optional and both lower and upper case are fine.
    fn from_str(hex_str: &str) -> Result<Self, Self::Err> {

An 8-bit CMYK color.
    #[derive(Debug, Copy, Clone, PartialEq)]
    pub struct Cmyk {

The cyan component.
    pub c: f32,

The magenta component.
    pub m: f32,

The yellow component.
    pub y: f32,

The key (black) component.
    pub k: f32,

A spot color.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct SpotColor {

Which colorant to apply.
    pub colorant: Arc<SpotColorant>,

How much of the colorant to apply to the medium.
    pub tint: Ratio,

Lightens the spot color by a given factor.
    pub fn lighten(&self, factor: Ratio) -> SpotColor {

Darkens the spot color by a given factor.
    pub fn darken(&self, factor: Ratio) -> SpotColor {

Negates the spot color (inverts the tint).
    pub fn negate(&self) -> SpotColor {

Returns the fallback process color with the tint applied.
    pub fn fallback(&self) -> ProcessColor {

A spot colorant from which spot colors can be created.

Use spot colors to request a precise pigment in a professional print
environment. Once you have created a spot colorant, you can create
colors using its @color.spot.tint[`tint` method].
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    #[ty(scope, name = "spot", title = "Spot Colorant")]
    pub struct SpotColorant {

Name of the spot colorant to use, if any.
    pub name: Option<SpotColorantName>,

How to render this color if the specified colorant is not available.
    pub fallback: ProcessColor,

    #[scope]
Create a new spot colorant.
    #[func(constructor)]
    pub fn construct(

Name of the spot colorant to use.

In production, this name will be manually checked and matched to a
colorant, so this value needs to be unambiguous. It's best to
reference a color from a registry like PANTONE, HKS, RAL, Toyo &
DIC, etc.

Values in here may be treated case-sensitively during production:
`{"PANTONE 2221 C"}` and `{"PANTONE 2221 c"}` may be treated as
separate colors. Ensure that you are using a consistent naming
convention, either referencing a registry or through coordination
with your production printing experts.

If this value is `{"all"}` and your print will involve multiple
#link("https://en.wikipedia.org/wiki/Offset_printing#Plates")[color plates],
use of this colorant will result in the specified tint being applied
equally to all plates. If you choose `{none}`, no colorant will be
applied when using this color. This special value is often used to
indicate cuts or varnishes. Be sure to discuss this with your
production printer!

We do not recommend using the names `{"Cyan"}`, `{"Magenta"}`,
`{"Yellow"}`, `{"Key"}`, `{"Black"}`, or their translations to your
local language. Depending on your printer, they may or may not be
interpreted as CMYK process colors.
    name: Option<SpotColorantName>,

How to render this color if the specified colorant is not available.

Many mediums, like on-screen preview and household printers, will not
have this specific spot colorant available. To display an approximation
of the intended print, another, available color is used instead.
    fallback: ProcessColor,

Create a spot color at a specific tint of this colorant.

The tint represents what percentage of the colorant is applied. A tint
of `{100%}` means the colorant is applied at full strength, while `{0%}`
means no colorant is applied.

```example
#let pantone = color.spot(
  "PANTONE 2221 C",
  rgb("#239dad")
)

#square(fill: pantone.tint(100%))
#square(fill: pantone.tint(70%))
#square(fill: pantone.tint(40%))
```
    #[func]
    pub fn tint(

The tint percentage, between `{0%}` and `{100%}`.
    value: Spanned<Ratio>,

The name of a spot colorant.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub enum SpotColorantName {

The special `{"all"}` colorant that applies to all separation colorants.
    All,

A custom colorant name (e.g., `{"PANTONE 2221 C"}`).
    Custom(EcoString),

Use all available color plates instead of only a specific colorant.
    "all" => Self::All,

Use a specific colorant.
    s: EcoString => Self::Custom(s),

A color with a weight.
    #[derive(Clone)]
    pub struct WeightedColor {

Create a new weighted color.
    pub const fn new(color: Color, weight: f64) -> Self {

A weight for color mixing.
    struct Weight(f64);

Resolves `space` against an iterator of participating colors. If the space
is `Custom`, it is returned immediately. Otherwise, if all colors are of the
same spot colorant, that is returned and Oklab otherwise.
    pub(crate) fn resolve_color_space(

A color space for color manipulation.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub enum ColorSpace {

A mixable color space with a well-defined color model.
    Process(ProcessColorSpace),

A spot colorant.
    Spot(SpotColorant),

Returns the index of the hue component in this color space, if it has
one.
    pub fn hue_index(&self) -> Option<usize> {

A color space for color manipulation.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum ProcessColorSpace {

The perceptual Oklab color space.
    Oklab,

The perceptual Oklch color space.
    Oklch,

The standard RGB color space.
    Srgb,

The D65-gray color space.
    D65Gray,

The linear RGB color space.
    LinearRgb,

The HSL color space.
    Hsl,

The HSV color space.
    Hsv,

The CMYK color space.
    Cmyk,

Returns the index of the hue component in this color space, if it has
one.
    pub fn hue_index(self) -> Option<usize> {

Return the value for each variant's constructor.
    fn variant_constructor(self) -> Value {

Given a constructor, return the matching variant.
    fn try_from_constructor(func: Func) -> Option<Self> {

A component that must be a ratio.
    pub struct RatioComponent(Ratio);

A chroma color component.

Must either be:
- a ratio, in which case it is relative to 0.4.
- a float, in which case it is taken literally.
    pub struct ChromaComponent(f32);

An integer or ratio component.
    pub struct Component(Ratio);

A module with all preset color maps.
    fn map() -> Module {

Defines a gradient preset as a series of colors expressed as u32s.
    macro_rules! preset {


## visualize/curve.rs

A curve consisting of movements, lines, and Bézier segments.

At any point in time, there is a conceptual pen or cursor.
- Move elements move the cursor without drawing.
- Line/Quadratic/Cubic elements draw a segment from the cursor to a new
  position, potentially with control point for a Bézier curve.
- Close elements draw a straight or smooth line back to the start of the
  curve or the latest preceding move segment.

For layout purposes, the bounding box of the curve is a tight rectangle
containing all segments as well as the point `{(0pt, 0pt)}`.

Positions may be specified absolutely (i.e. relatively to `{(0pt, 0pt)}`),
or relative to the current pen/cursor position, that is, the position where
the previous segment ended.

Bézier curve control points can be skipped by passing `{none}` or
automatically mirrored from the preceding segment by passing `{auto}`.

= Example <example>
```example
#curve(
  fill: blue.lighten(80%),
  stroke: blue,
  curve.move((0pt, 50pt)),
  curve.line((100pt, 50pt)),
  curve.cubic(none, (90pt, 0pt), (50pt, 0pt)),
  curve.close(),
)
```
    #[elem(scope)]
    pub struct CurveElem {

How to fill the curve.

When setting a fill, the default stroke disappears. To create a curve
with both fill and stroke, you have to configure both.
    pub fill: Option<Paint>,

The drawing rule used to fill the curve.

```example
// We use `.with` to get a new
// function that has the common
// arguments pre-applied.
#let star = curve.with(
  fill: red,
  curve.move((25pt, 0pt)),
  curve.line((10pt, 50pt)),
  curve.line((50pt, 20pt)),
  curve.line((0pt, 20pt)),
  curve.line((40pt, 50pt)),
  curve.close(),
)

#star(fill-rule: "non-zero")
#star(fill-rule: "even-odd")
```
    #[default]
    pub fill_rule: FillRule,

How to @stroke[stroke] the curve.

Can be set to `{none}` to disable the stroke or to `{auto}` for a stroke
of `{1pt}` black if and only if no fill is given.

```example
#let down = curve.line((40pt, 40pt), relative: true)
#let up = curve.line((40pt, -40pt), relative: true)

#curve(
  stroke: 4pt + gradient.linear(red, blue),
  down, up, down, up, down,
)
```
    #[fold]
    pub stroke: Smart<Option<Stroke>>,

The components of the curve, in the form of moves, line and Bézier
segment, and closes.
    #[variadic]
    pub components: Vec<CurveComponent>,

    #[scope]
    #[elem]
    #[elem]
    #[elem]
    #[elem]
    #[elem]
A component used for curve creation.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum CurveComponent {

Starts a new curve component.

If no `curve.move` element is passed, the curve will start at
`{(0pt, 0pt)}`.

```example
#curve(
  fill: blue.lighten(80%),
  fill-rule: "even-odd",
  stroke: blue,
  curve.line((50pt, 0pt)),
  curve.line((50pt, 50pt)),
  curve.line((0pt, 50pt)),
  curve.close(),
  curve.move((10pt, 10pt)),
  curve.line((40pt, 10pt)),
  curve.line((40pt, 40pt)),
  curve.line((10pt, 40pt)),
  curve.close(),
)
```
    #[elem(name = "move", title = "Curve Move")]
    pub struct CurveMove {

The starting point for the new component.
    #[required]
    pub start: Axes<Rel<Length>>,

Whether the coordinates are relative to the previous point.
    #[default(false)]
    pub relative: bool,

Adds a straight line from the current point to a following one.

```example
#curve(
  stroke: blue,
  curve.line((50pt, 0pt)),
  curve.line((50pt, 50pt)),
  curve.line((100pt, 50pt)),
  curve.line((100pt, 0pt)),
  curve.line((150pt, 0pt)),
)
```
    #[elem(name = "line", title = "Curve Line")]
    pub struct CurveLine {

The point at which the line shall end.
    #[required]
    pub end: Axes<Rel<Length>>,

Whether the coordinates are relative to the previous point.

```example
#curve(
  stroke: blue,
  curve.line((50pt, 0pt), relative: true),
  curve.line((0pt, 50pt), relative: true),
  curve.line((50pt, 0pt), relative: true),
  curve.line((0pt, -50pt), relative: true),
  curve.line((50pt, 0pt), relative: true),
)
```
    #[default(false)]
    pub relative: bool,

Adds a quadratic Bézier curve segment from the last point to `end`, using
`control` as the control point.

```example
// Function to illustrate where the control point is.
#let mark((x, y)) = place(
  dx: x - 1pt, dy: y - 1pt,
  circle(fill: aqua, radius: 2pt),
)

#mark((20pt, 20pt))

#curve(
  stroke: blue,
  curve.move((0pt, 100pt)),
  curve.quad((20pt, 20pt), (100pt, 0pt)),
)
```
    #[elem(name = "quad", title = "Curve Quadratic Segment")]
    pub struct CurveQuad {

The control point of the quadratic Bézier curve.

- If `{auto}` and this segment follows another quadratic Bézier curve,
  the previous control point will be mirrored.
- If `{none}`, the control point defaults to `end`, and the curve will
  be a straight line.

```example
#curve(
  stroke: 2pt,
  curve.quad((20pt, 40pt), (40pt, 40pt), relative: true),
  curve.quad(auto, (40pt, -40pt), relative: true),
)
```
    #[required]
    pub control: Smart<Option<Axes<Rel<Length>>>>,

The point at which the segment shall end.
    #[required]
    pub end: Axes<Rel<Length>>,

Whether the `control` and `end` coordinates are relative to the previous
point.
    #[default(false)]
    pub relative: bool,

Adds a cubic Bézier curve segment from the last point to `end`, using
`control-start` and `control-end` as the control points.

```example
// Function to illustrate where the control points are.
#let handle(start, end) = place(
  line(stroke: red, start: start, end: end)
)

#handle((0pt, 80pt), (10pt, 20pt))
#handle((90pt, 60pt), (100pt, 0pt))

#curve(
  stroke: blue,
  curve.move((0pt, 80pt)),
  curve.cubic((10pt, 20pt), (90pt, 60pt), (100pt, 0pt)),
)
```
    #[elem(name = "cubic", title = "Curve Cubic Segment")]
    pub struct CurveCubic {

The control point going out from the start of the curve segment.

- If `{auto}` and this element follows another `curve.cubic` element,
  the last control point will be mirrored. In SVG terms, this makes
  `curve.cubic` behave like the `S` operator instead of the `C`
  operator.

- If `{none}`, the curve has no first control point, or equivalently,
  the control point defaults to the curve's starting point.

```example
#curve(
  stroke: blue,
  curve.move((0pt, 50pt)),
  // - No start control point
  // - End control point at `(20pt, 0pt)`
  // - End point at `(50pt, 0pt)`
  curve.cubic(none, (20pt, 0pt), (50pt, 0pt)),
  // - No start control point
  // - No end control point
  // - End point at `(50pt, 0pt)`
  curve.cubic(none, none, (100pt, 50pt)),
)

#curve(
  stroke: blue,
  curve.move((0pt, 50pt)),
  curve.cubic(none, (20pt, 0pt), (50pt, 0pt)),
  // Passing `auto` instead of `none` means the start control point
  // mirrors the end control point of the previous curve. Mirror of
  // `(20pt, 0pt)` w.r.t `(50pt, 0pt)` is `(80pt, 0pt)`.
  curve.cubic(auto, none, (100pt, 50pt)),
)

#curve(
  stroke: blue,
  curve.move((0pt, 50pt)),
  curve.cubic(none, (20pt, 0pt), (50pt, 0pt)),
  // `(80pt, 0pt)` is the same as `auto` in this case.
  curve.cubic((80pt, 0pt), none, (100pt, 50pt)),
)
```
    #[required]
    pub control_start: Option<Smart<Axes<Rel<Length>>>>,

The control point going into the end point of the curve segment.

If set to `{none}`, the curve has no end control point, or equivalently,
the control point defaults to the curve's end point.
    #[required]
    pub control_end: Option<Axes<Rel<Length>>>,

The point at which the curve segment shall end.
    #[required]
    pub end: Axes<Rel<Length>>,

Whether the `control-start`, `control-end`, and `end` coordinates are
relative to the previous point.
    #[default(false)]
    pub relative: bool,

Closes the curve by adding a segment from the last point to the start of the
curve (or the last preceding `curve.move` point).

```example
// We define a function to show the same shape with
// both closing modes.
#let shape(mode: "smooth") = curve(
  fill: blue.lighten(80%),
  stroke: blue,
  curve.move((0pt, 50pt)),
  curve.line((100pt, 50pt)),
  curve.cubic(auto, (90pt, 0pt), (50pt, 0pt)),
  curve.close(mode: mode),
)

#shape(mode: "smooth")
#shape(mode: "straight")
```
    #[elem(name = "close", title = "Curve Close")]
    pub struct CurveClose {

How to close the curve.
    pub mode: CloseMode,

How to close a curve.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum CloseMode {

Closes the curve with a smooth segment that takes into account the
control point opposite the start point.
    #[default]
    Smooth,

Closes the curve with a straight line.
    Straight,

A curve consisting of movements, lines, and Bézier segments.
    #[derive(Debug, Default, Clone, Eq, PartialEq, Hash)]
    pub struct Curve(pub Vec<CurveItem>);

An item in a curve.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub enum CurveItem {

Creates an empty curve.
    pub const fn new() -> Self {

Creates a curve that describes a rectangle.
    pub fn rect(size: Size) -> Self {

Creates a curve that describes an axis-aligned ellipse.
    pub fn ellipse(size: Size) -> Self {

Push a [`Move`](CurveItem::Move) item.
    pub fn move_(&mut self, p: Point) {

Push a [`Line`](CurveItem::Line) item.
    pub fn line(&mut self, p: Point) {

Push a [`Cubic`](CurveItem::Cubic) item.
    pub fn cubic(&mut self, p1: Point, p2: Point, p3: Point) {

Push a [`Close`](CurveItem::Close) item.
    pub fn close(&mut self) {

Check if the curve is empty.
    pub fn is_empty(&self) -> bool {

Translate all points in this curve by the given offset.
    pub fn translate(&mut self, offset: Point) {

Computes the bounding box of this curve.
    pub fn bbox(&self, stroke: Option<&FixedStroke>) -> Rect {

When this curve is interpreted as a clip mask, would it contain `point`?
    pub fn contains(&self, fill_rule: FillRule, needle: Point) -> bool {

When this curve is stroked with `stroke`, would the stroke contain
`point`?
    pub fn stroke_contains(&self, stroke: &FixedStroke, needle: Point) -> bool {


## visualize/gradient.rs

A color gradient.

Typst supports linear gradients through the
@gradient.linear[`gradient.linear` function], radial gradients through the
@gradient.radial[`gradient.radial` function], and conic gradients through
the @gradient.conic[`gradient.conic` function].

A gradient can be used for the following purposes:
- As a fill to paint the interior of a shape:
  `{rect(fill: gradient.linear(..))}`
- As a stroke to paint the outline of a shape:
  `{rect(stroke: 1pt + gradient.linear(..))}`
- As the fill of text: `{set text(fill: gradient.linear(..))}`
- As a color map you can @gradient.sample[sample] from:
  `{gradient.linear(..).sample(50%)}`

= Examples <examples>
```example
>>> #set square(size: 50pt)
#stack(
  dir: ltr,
  spacing: 1fr,
  square(fill: gradient.linear(..color.map.rainbow)),
  square(fill: gradient.radial(..color.map.rainbow)),
  square(fill: gradient.conic(..color.map.rainbow)),
)
```

Gradients are also supported on text, but only when setting the
@gradient.relative[relativeness] to either `{auto}` (the default value) or
`{"parent"}`. To create word-by-word or glyph-by-glyph gradients, you can
wrap the words or characters of your text in @box[boxes] manually or through
a @reference:styling:show-rules[show rule].

```example
>>> #set page(width: auto, height: auto, margin: 12pt)
>>> #set text(size: 12pt)
#set text(fill: gradient.linear(red, blue))
#let rainbow(content) = {
  set text(fill: gradient.linear(..color.map.rainbow))
  box(content)
}

This is a gradient on text, but with a #rainbow[twist]!
```

= Stops <stops>
A gradient is composed of a series of stops. Each of these stops has a color
and an offset. The offset is a @ratio[ratio] between `{0%}` and `{100%}` or
an angle between `{0deg}` and `{360deg}`. The offset is a relative position
that determines how far along the gradient the stop is located. The stop's
color is the color of the gradient at that position. You can choose to omit
the offsets when defining a gradient. In this case, Typst will space all
stops evenly.

Typst predefines color maps that you can use as stops. See the
@color:predefined-color-maps[`color`] documentation for more details.

= Relativeness <relativeness>
The location of the `{0%}` and `{100%}` stops depends on the dimensions of a
container. This container can either be the shape that it is being painted
on, or the closest surrounding container. This is controlled by the
`relative` argument of a gradient constructor. By default, gradients are
relative to the shape they are being painted on, unless the gradient is
applied on text, in which case they are relative to the closest ancestor
container.

Typst determines the ancestor container as follows:
- For shapes that are placed at the root/top level of the document, the
  closest ancestor is the page itself.
- For other shapes, the ancestor is the innermost @block or @box that
  contains the shape.

= Color spaces and interpolation <color-spaces-and-interpolation>
Gradients can be interpolated in any color space. By default, gradients are
interpolated in the @color.oklab[Oklab] color space, which is a
#link("https://programmingdesignsystems.com/color/perceptually-uniform-color-spaces/index.html")[perceptually uniform]
color space. This means that the gradient will be perceived as having a
smooth progression of colors. This is particularly useful for data
visualization.

However, you can choose to interpolate the gradient in any supported color
space you want, but beware that some color spaces are not suitable for
perceptually interpolating between colors. Consult the table below when
choosing an interpolation space.

#docs-table(
  table.header[Color space][Perceptually uniform?],

  [@color.oklab[Oklab]],
  [_Yes_],

  [@color.oklch[Oklch]],
  [_Yes_],

  [@color.rgb[sRGB]],
  [_No_],

  [@color.linear-rgb[linear-RGB]],
  [_Yes_],

  [@color.cmyk[CMYK]],
  [_No_],

  [@color.luma[Grayscale]],
  [_Yes_],

  [@color.hsl[HSL]],
  [_No_],

  [@color.hsv[HSV]],
  [_No_],
)

```preview
>>> #set text(fill: white, font: "IBM Plex Sans", 8pt)
>>> #set block(spacing: 0pt)
#let spaces = (
  ("Oklab", color.oklab),
  ("Oklch", color.oklch),
  ("sRGB", color.rgb),
  ("linear-RGB", color.linear-rgb),
  ("CMYK", color.cmyk),
  ("Grayscale", color.luma),
  ("HSL", color.hsl),
  ("HSV", color.hsv),
)

#for (name, space) in spaces {
  block(
    width: 100%,
    inset: 4pt,
    fill: gradient.linear(
      red,
      blue,
      space: space,
    ),
    strong(upper(name)),
  )
}
```

= Direction <direction>
Some gradients are sensitive to direction. For example, a linear gradient
has an angle that determines its direction. Typst uses a clockwise angle,
with 0° being from left to right, 90° from top to bottom, 180° from right to
left, and 270° from bottom to top.

```example
>>> #set square(size: 50pt)
#stack(
  dir: ltr,
  spacing: 1fr,
  square(fill: gradient.linear(red, blue, angle: 0deg)),
  square(fill: gradient.linear(red, blue, angle: 90deg)),
  square(fill: gradient.linear(red, blue, angle: 180deg)),
  square(fill: gradient.linear(red, blue, angle: 270deg)),
)
```

= Note on file sizes <note-on-file-sizes>
Gradients can be quite large, especially if they have many stops. This is
because gradients are stored as a list of colors and offsets, which can take
up a lot of space. In SVG export, gradients are stored as a list of
@color.rgb colors replicating the original color space with an optimized
number of extra stops in between. In PDF export, the same applies to
gradients in the @color.oklab, @color.oklch, @color.hsv, @color.hsl, and
@color.linear-rgb color spaces. This avoids needing to encode these color
spaces in your PDF file, but it does add extra stops to your gradient, which
can increase the file size.
    #[ty(scope, cast)]
    #[derive(Clone, Eq, PartialEq, Hash)]
    pub enum Gradient {

    #[scope]
Creates a new linear gradient, in which colors transition along a
straight line.

```example
#rect(
  width: 100%,
  height: 20pt,
  fill: gradient.linear(
    ..color.map.viridis,
  ),
)
```
    #[func(title = "Linear Gradient")]
    pub fn linear(

The color @gradient:stops[stops] of the gradient.
    #[variadic]
    stops: Vec<Spanned<GradientStop>>,

The color space in which to interpolate the gradient.

Defaults to a perceptually uniform color space called
@color.oklab[Oklab].
    #[named]
    #[default(Spanned::detached(Smart::Auto))]
    space: Spanned<Smart<ColorSpace>>,

The @gradient:relativeness[relative placement] of the gradient.

The parent of an element is the innermost @box or @block that
contains the element, or, if there is none, the page itself.
    #[named]
    #[default(Smart::Auto)]
    relative: Smart<RelativeTo>,

The direction of the gradient.
    #[external]
    #[default(Dir::LTR)]
    dir: Dir,

The angle of the gradient.
    #[external]
    angle: Angle,

Creates a new radial gradient, in which colors radiate away from an
origin.

The gradient is defined by two circles: the focal circle and the end
circle. The focal circle is a circle with center `focal-center` and
radius `focal-radius`, that defines the points at which the gradient
starts and has the color of the first stop. The end circle is a circle
with center `center` and radius `radius`, that defines the points at
which the gradient ends and has the color of the last stop. The gradient
is then interpolated between these two circles.

Using these four values, also called the focal point for the starting
circle and the center and radius for the end circle, we can define a
gradient with more interesting properties than a basic radial gradient.

```example
>>> #set circle(radius: 30pt)
#stack(
  dir: ltr,
  spacing: 1fr,
  circle(fill: gradient.radial(
    ..color.map.viridis,
  )),
  circle(fill: gradient.radial(
    ..color.map.viridis,
    focal-center: (10%, 40%),
    focal-radius: 5%,
  )),
)
```
    #[func(title = "Radial Gradient")]
    fn radial(

The color @gradient:stops[stops] of the gradient.
    #[variadic]
    stops: Vec<Spanned<GradientStop>>,

The color space in which to interpolate the gradient.

Defaults to a perceptually uniform color space called
@color.oklab[Oklab].
    #[named]
    #[default(Spanned::detached(Smart::Auto))]
    space: Spanned<Smart<ColorSpace>>,

The @gradient:relativeness[relative placement] of the gradient.

The parent of an element is the innermost @box or @block that
contains the element, or, if there is none, the page itself.
    #[named]
    #[default(Smart::Auto)]
    relative: Smart<RelativeTo>,

The center of the end circle of the gradient.

A value of `{(50%, 50%)}` means that the end circle is centered
inside of its container.
    #[named]
    #[default(Axes::splat(Ratio::new(0.5)))]
    center: Axes<Ratio>,

The radius of the end circle of the gradient.

By default, it is set to `{50%}`. The ending radius must be bigger
than the focal radius.
    #[named]
    #[default(Spanned::detached(Ratio::new(0.5)))]
    radius: Spanned<Ratio>,

The center of the focal circle of the gradient.

The focal center must be inside of the end circle.

A value of `{(50%, 50%)}` means that the focal circle is centered
inside of its container.

By default it is set to the same as the center of the last circle.
    #[named]
    #[default(Smart::Auto)]
    focal_center: Smart<Axes<Ratio>>,

The radius of the focal circle of the gradient.

The focal center must be inside of the end circle.

By default, it is set to `{0%}`. The focal radius must be smaller
than the ending radius.
    #[named]
    #[default(Spanned::detached(Ratio::new(0.0)))]
    focal_radius: Spanned<Ratio>,

Creates a new conic gradient, in which colors change radially around a
center point.

You can control the center point of the gradient by using the `center`
argument. By default, the center point is the center of the shape.

```example
>>> #set circle(radius: 30pt)
#stack(
  dir: ltr,
  spacing: 1fr,
  circle(fill: gradient.conic(
    ..color.map.viridis,
  )),
  circle(fill: gradient.conic(
    ..color.map.viridis,
    center: (20%, 30%),
  )),
)
```
    #[func(title = "Conic Gradient")]
    pub fn conic(

The color @gradient:stops[stops] of the gradient.
    #[variadic]
    stops: Vec<Spanned<GradientStop>>,

The angle of the gradient.
    #[named]
    #[default(Angle::zero())]
    angle: Angle,

The color space in which to interpolate the gradient.

Defaults to a perceptually uniform color space called
@color.oklab[Oklab].
    #[named]
    #[default(Spanned::detached(Smart::Auto))]
    space: Spanned<Smart<ColorSpace>>,

The @gradient:relativeness[relative placement] of the gradient.

The parent of an element is the innermost @box or @block that
contains the element, or, if there is none, the page itself.
    #[named]
    #[default(Smart::Auto)]
    relative: Smart<RelativeTo>,

The center of the circle of the gradient.

A value of `{(50%, 50%)}` means that the circle is centered inside
of its container.
    #[named]
    #[default(Axes::splat(Ratio::new(0.5)))]
    center: Axes<Ratio>,

Creates a sharp version of this gradient.

Sharp gradients have discrete jumps between colors, instead of a smooth
transition. They are particularly useful for creating color lists for a
preset gradient.

```example
#set rect(width: 100%, height: 20pt)
#let grad = gradient.linear(..color.map.rainbow)
#rect(fill: grad)
#rect(fill: grad.sharp(5))
#rect(fill: grad.sharp(5, smoothness: 20%))
```
    #[func]
    pub fn sharp(

The number of stops in the gradient.
    steps: Spanned<usize>,

How much to smooth the gradient.
    #[named]
    #[default(Spanned::detached(Ratio::zero()))]
    smoothness: Spanned<Ratio>,

Repeats this gradient a given number of times, optionally mirroring it
at every second repetition.

```example
#circle(
  radius: 40pt,
  fill: gradient
    .radial(aqua, white)
    .repeat(4),
)
```
    #[func]
    pub fn repeat(

The number of times to repeat the gradient.
    repetitions: Spanned<usize>,

Whether to mirror the gradient at every second repetition, i.e., the
first instance (and all odd ones) stays unchanged.

```example
#circle(
  radius: 40pt,
  fill: gradient
    .conic(green, black)
    .repeat(2, mirror: true)
)
```
    #[named]
    #[default(false)]
    mirror: bool,

Returns the kind of this gradient.
    #[func]
    pub fn kind(&self) -> Func {

Returns the stops of this gradient.
    #[func]
    pub fn stops(&self) -> Vec<GradientStop> {

Returns the mixing space of this gradient.
    #[func]
    pub fn space(&self) -> ColorSpace {

Returns the relative placement of this gradient.
    #[func]
    pub fn relative(&self) -> Smart<RelativeTo> {

Returns the angle of this gradient.

Returns `{none}` if the gradient is neither linear nor conic.
    #[func]
    pub fn angle(&self) -> Option<Angle> {

Returns the center of this gradient.

Returns `{none}` if the gradient is neither radial nor conic.
    #[func]
    pub fn center(&self) -> Option<Axes<Ratio>> {

Returns the radius of this gradient.

Returns `{none}` if the gradient is not radial.
    #[func]
    pub fn radius(&self) -> Option<Ratio> {

Returns the focal-center of this gradient.

Returns `{none}` if the gradient is not radial.
    #[func]
    pub fn focal_center(&self) -> Option<Axes<Ratio>> {

Returns the focal-radius of this gradient.

Returns `{none}` if the gradient is not radial.
    #[func]
    pub fn focal_radius(&self) -> Option<Ratio> {

Sample the gradient at a given position.

The position is either a position along the gradient (a @ratio[ratio]
between `{0%}` and `{100%}`) or an @angle[angle]. Any value outside of
this range will be clamped.
    #[func]
    pub fn sample(

The position at which to sample the gradient.
    t: RatioOrAngle,

Samples the gradient at multiple positions at once and returns the
results as an array.
    #[func]
    pub fn samples(

The positions at which to sample the gradient.
    #[variadic]
    ts: Vec<RatioOrAngle>,

Clones this gradient, but with a different relative placement.
    pub fn with_relative(mut self, relative: RelativeTo) -> Self {

Returns a reference to the stops of this gradient.
    pub fn stops_ref(&self) -> &[(Color, Ratio)] {

Generates additional stops to replicate a gradient in
rgb color space interpolation by bisecting
    pub fn generate_intermediate_stops_for_rgb_interpolation(

Samples the gradient at a given position, in the given container.
Handles the aspect ratio and angle directly.
    pub fn sample_at(&self, (x, y): (f32, f32), (width, height): (f32, f32)) -> Color {

Does this gradient need to be anti-aliased?
    pub fn anti_alias(&self) -> bool {

Returns the relative placement of this gradient, handling
the special case of `auto`.
    pub fn unwrap_relative(&self, on_text: bool) -> RelativeTo {

Corrects this angle for the aspect ratio of a gradient.

This is used specifically for gradients.
    pub fn correct_aspect_ratio(angle: Angle, aspect_ratio: Ratio) -> Angle {

A gradient that interpolates between two colors along an axis.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct LinearGradient {

The color stops of this gradient.
    pub stops: Vec<(Color, Ratio)>,

The direction of this gradient.
    pub angle: Angle,

The color space in which to interpolate the gradient.
    pub space: ColorSpace,

The relative placement of the gradient.
    pub relative: Smart<RelativeTo>,

Whether to anti-alias the gradient (used for sharp gradients).
    pub anti_alias: bool,

A gradient that interpolates between two colors along a circle.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct RadialGradient {

The color stops of this gradient.
    pub stops: Vec<(Color, Ratio)>,

The center of last circle of this gradient.
    pub center: Axes<Ratio>,

The radius of last circle of this gradient.
    pub radius: Ratio,

The center of first circle of this gradient.
    pub focal_center: Axes<Ratio>,

The radius of first circle of this gradient.
    pub focal_radius: Ratio,

The color space in which to interpolate the gradient.
    pub space: ColorSpace,

The relative placement of the gradient.
    pub relative: Smart<RelativeTo>,

Whether to anti-alias the gradient (used for sharp gradients).
    pub anti_alias: bool,

A gradient that interpolates between two colors radially
around a center point.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct ConicGradient {

The color stops of this gradient.
    pub stops: Vec<(Color, Ratio)>,

The direction of this gradient.
    pub angle: Angle,

The center of circle of this gradient.
    pub center: Axes<Ratio>,

The color space in which to interpolate the gradient.
    pub space: ColorSpace,

The relative placement of the gradient.
    pub relative: Smart<RelativeTo>,

Whether to anti-alias the gradient (used for sharp gradients).
    pub anti_alias: bool,

What is the gradient relative to.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum RelativeTo {

Relative to itself (its own bounding box).
    Self_,

Relative to its parent (the parent's bounding box).
    Parent,

A color stop.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct GradientStop {

The color for this stop.
    pub color: Color,

The offset of the stop along the gradient.
    pub offset: Option<Ratio>,

Create a new stop from a `color` and an `offset`.
    pub fn new(color: Color, offset: Ratio) -> Self {

A ratio or an angle.
    #[derive(Copy, Clone, Eq, PartialEq, Hash)]
    pub enum RatioOrAngle {

Pre-processes the stops, checking their offsets are well-formed, computing
missing offsets, and converting all of them into the mixing space.

Returns an error if the stops' offsets are invalid or if they cannot be
converted to the mixing space.

This is split into its own function because it is used by all of the
different gradient types.
    #[comemo::memoize]
    fn process_stops(

Sample the stops at a given position.
    fn sample_stops(stops: &[(Color, Ratio)], mixing_space: ColorSpace, t: f64) -> Color {


## visualize/image/mod.rs

A raster or vector graphic.

You can wrap the image in a @figure to give it a number and caption.

Like most elements, images are _block-level_ by default and thus do not
integrate themselves into adjacent paragraphs. To force an image to become
inline, put it into a @box.

= Example <example>
```example
#figure(
  image("molecular.jpg", width: 80%),
  caption: [
    A step in the molecular testing
    pipeline of our lab.
  ],
)
```
    #[elem(Locatable, Tagged, Synthesize, LocalName, Figurable)]
    pub struct ImageElem {

A path to an image file or raw bytes making up an image in one of the
supported @image.format[formats].

Bytes can be used to specify raw pixel data in a row-major,
left-to-right, top-to-bottom format.

```example
#let original = read("diagram.svg")
#let changed = original.replace(
  "#2B80FF", // blue
  green.to-hex(),
)

#image(bytes(original))
#image(bytes(changed))
```
    #[required]
    #[parse(
    let source = args.expect::<Spanned<DataSource>>("source")?;
    let loaded = source.load(engine.world)?;
    Derived::new(source.v, loaded)
    )]
    pub source: Derived<DataSource, Loaded>,

The image's format.

By default, the format is detected automatically. Typically, you thus
only need to specify this when providing raw bytes as the
@image.source[`source`] (even then, Typst will try to figure out the
format automatically, but that's not always possible).

Supported formats are `{"png"}`, `{"jpg"}`, `{"gif"}`, `{"svg"}`,
`{"pdf"}`, `{"webp"}` as well as raw pixel data.

Note that several restrictions apply when using PDF files as images:

- When exporting to PDF, any PDF image file used must have a version
  equal to or lower than the
  @pdf:pdf-versions[export target PDF version].
- PDF files as images are currently not supported when exporting with a
  specific PDF standard, like PDF/A-3 or PDF/UA-1. In these cases, you
  can instead use SVGs to embed vector images.
- The image file must not be password-protected.
- Tags in your PDF image will not be preserved. Instead, you must
  provide an @image.alt[alternative description] to make the image
  accessible.

When providing raw pixel data as the `source`, you must specify a
dictionary with the following keys as the `format`:
- `encoding` (@str[str]): The encoding of the pixel data. One of:
  - `{"rgb8"}` (three 8-bit channels: red, green, blue)
  - `{"rgba8"}` (four 8-bit channels: red, green, blue, alpha)
  - `{"luma8"}` (one 8-bit channel)
  - `{"lumaa8"}` (two 8-bit channels: luma and alpha)
- `width` (@int[int]): The pixel width of the image.
- `height` (@int[int]): The pixel height of the image.

The pixel width multiplied by the height multiplied by the channel count
for the specified encoding must then match the `source` data.

```example
#image(
  read(
    "tetrahedron.svg",
    encoding: none,
  ),
  format: "svg",
  width: 2cm,
)

#image(
  bytes(range(16).map(x => x * 16)),
  format: (
    encoding: "luma8",
    width: 4,
    height: 4,
  ),
  width: 2cm,
)
```
    pub format: Smart<ImageFormat>,

The width of the image.
    pub width: Smart<Rel<Length>>,

The height of the image.
    pub height: Sizing,

An alternative description of the image.

This text is used by Assistive Technology (AT) like screen readers to
describe the image to users with visual impairments.

When the image is wrapped in a @figure, use this parameter rather than
the @figure.alt[figure's `alt` parameter] to describe the image. The
only exception to this rule is when the image and the other contents in
the figure form a single semantic unit. In this case, use the figure's
`alt` parameter to describe the entire composition and do not use this
parameter.

You can learn how to write good alternative descriptions in the
@guides:accessibility:textual-representations[Accessibility Guide].
    pub alt: Option<EcoString>,

The page number that should be embedded as an image. This attribute only
has an effect for PDF files.
    #[default(NonZeroUsize::ONE)]
    pub page: NonZeroUsize,

How the image should adjust itself to a given area (the area is defined
by the `width` and `height` fields). Note that `fit` doesn't visually
change anything if the area's aspect ratio is the same as the image's
one.

```example
#set page(width: 300pt, height: 50pt, margin: 10pt)
#image("tiger.jpg", width: 100%, fit: "cover")
#image("tiger.jpg", width: 100%, fit: "contain")
#image("tiger.jpg", width: 100%, fit: "stretch")
```
    #[default(ImageFit::Cover)]
    pub fit: ImageFit,

A hint to viewers how they should scale the image.

When set to `{auto}`, the default is left up to the viewer. For PNG
export, Typst will default to smooth scaling, like most PDF and SVG
viewers.

_Note:_ The exact look may differ across PDF viewers.
    pub scaling: Smart<ImageScaling>,

An ICC profile for the image.

ICC profiles define how to interpret the colors in an image. When set to
`{auto}`, Typst will try to extract an ICC profile from the image.
    #[parse(match args.named::<Spanned<Smart<DataSource>>>("icc")? {
    Some(Spanned { v: Smart::Custom(source), span }) => Some(Smart::Custom({
    let loaded = Spanned::new(&source, span).load(engine.world)?;
    Derived::new(source, loaded.data)
    })),
    Some(Spanned { v: Smart::Auto, .. }) => Some(Smart::Auto),
    None => None,
    })]
    pub icc: Smart<Derived<DataSource, Bytes>>,

The locale of this element (used for the alternative description).
    #[internal]
    #[synthesized]
    pub locale: Locale,

Decodes the image.
    pub fn decode(&self, engine: &mut Engine, styles: StyleChain) -> SourceResult<Image> {

Tries to determine the image format based on the format that was
explicitly defined, or else the extension, or else the data.
    fn determine_format(&self, styles: StyleChain) -> StrResult<ImageFormat> {

Derive the image format from the file extension of a path.
    fn determine_format_from_path(path: &VirtualPath) -> Option<ImageFormat> {

How an image should adjust itself to a given area,
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum ImageFit {

The image should completely cover the area (preserves aspect ratio by
cropping the image only horizontally or vertically). This is the
default.
    Cover,

The image should be fully contained in the area (preserves aspect
ratio; doesn't crop the image; one dimension can be narrower than
specified).
    Contain,

The image should be stretched so that it exactly fills the area, even if
this means that the image will be distorted (doesn't preserve aspect
ratio and doesn't crop the image).
    Stretch,

A loaded raster or vector image.

Values of this type are cheap to clone and hash.
    #[derive(Clone, Eq, PartialEq, Hash)]
    pub struct Image(Arc<LazyHash<ImageInner>>);

The internal representation of an [`Image`].
    #[derive(Hash)]
    struct ImageInner {

The raw, undecoded image data.
    kind: ImageKind,

A text describing the image.
    alt: Option<EcoString>,

The scaling algorithm to use.
    scaling: Smart<ImageScaling>,

When scaling an image to it's natural size, we default to this DPI
if the image doesn't contain DPI metadata.
    pub const DEFAULT_DPI: f64 = 72.0;

Should always be the same as the default DPI used by usvg.
    pub const USVG_DEFAULT_DPI: f64 = 96.0;

Create an image from a `RasterImage` or `SvgImage`.
    pub fn new(

Create an image with optional properties set to the default.
    pub fn plain(kind: impl Into<ImageKind>) -> Self {

The internal, non-generic implementation. This is memoized to reuse
the `Arc` and `LazyHash`.
    #[comemo::memoize]
    fn new_impl(

The format of the image.
    pub fn format(&self) -> ImageFormat {

The width of the image in pixels.
    pub fn width(&self) -> f64 {

The height of the image in pixels.
    pub fn height(&self) -> f64 {

The image's pixel density in pixels per inch, if known.
    pub fn dpi(&self) -> Option<f64> {

A text describing the image.
    pub fn alt(&self) -> Option<&str> {

The image scaling algorithm to use for this image.
    pub fn scaling(&self) -> Smart<ImageScaling> {

The decoded image.
    pub fn kind(&self) -> &ImageKind {

A kind of image.
    #[derive(Clone, Hash)]
    pub enum ImageKind {

A raster image.
    Raster(RasterImage),

An SVG image.
    Svg(SvgImage),

A PDF image.
    Pdf(PdfImage),

A raster or vector image format.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum ImageFormat {

A raster graphics format.
    Raster(RasterFormat),

A vector graphics format.
    Vector(VectorFormat),

Try to detect the format of an image from data.
    pub fn detect(data: &[u8]) -> Option<Self> {

Checks whether the data looks like a PDF file.
    fn is_pdf(data: &[u8]) -> bool {

Checks whether the data looks like an SVG or a compressed SVG.
    fn is_svg(data: &[u8]) -> bool {

A vector graphics format.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum VectorFormat {

The vector graphics format of the web.
    Svg,

High-fidelity document and graphics format, with focus on exact
reproduction in print.
    Pdf,

The image scaling algorithm a viewer should use.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum ImageScaling {

Scale with a smoothing algorithm such as bilinear interpolation.
    Smooth,

Scale with nearest neighbor or a similar algorithm to preserve the
pixelated look of the image.
    Pixelated,


## visualize/image/pdf.rs

A PDF document.
    #[derive(Clone, Hash)]
    pub struct PdfDocument(Arc<PdfDocumentInner>);

The internal representation of a [`PdfDocument`].
    struct PdfDocumentInner {

Loads a PDF document.
    #[comemo::memoize]
    #[typst_macros::time(name = "load pdf document")]
    pub fn new(data: Bytes) -> Result<PdfDocument, LoadPdfError> {

Returns the underlying PDF document.
    pub fn pdf(&self) -> &Arc<Pdf> {

Return the number of pages in the PDF.
    pub fn num_pages(&self) -> usize {

A specific page of a PDF acting as an image.
    #[derive(Clone, Hash)]
    pub struct PdfImage(Arc<PdfImageInner>);

The internal representation of a [`PdfImage`].
    struct PdfImageInner {

Creates a new PDF image.

Returns `None` if the page index is not valid.
    #[comemo::memoize]
    pub fn new(document: PdfDocument, page_index: usize) -> Option<PdfImage> {

Returns the underlying Typst PDF document.
    pub fn document(&self) -> &PdfDocument {

Returns the PDF page of the image.
    pub fn page(&self) -> &Page<'_> {

Returns the width of the image.
    pub fn width(&self) -> f32 {

Returns the height of the image.
    pub fn height(&self) -> f32 {

Returns the page index of the image.
    pub fn page_index(&self) -> usize {


## visualize/image/raster.rs

A decoded raster image.
    #[derive(Clone, Hash)]
    pub struct RasterImage(Arc<RasterImageInner>);

The internal representation of a [`RasterImage`].
    struct RasterImageInner {

Decode a raster image.
    pub fn new(

Create a raster image with optional properties set to the default.
    pub fn plain(data: Bytes, format: impl Into<RasterFormat>) -> StrResult<Self> {

The internal, non-generic implementation.
    #[comemo::memoize]
    #[typst_macros::time(name = "load raster image")]
    fn new_impl(

The raw image data.
    pub fn data(&self) -> &Bytes {

The image's format.
    pub fn format(&self) -> RasterFormat {

The image's pixel width.
    pub fn width(&self) -> u32 {

The image's pixel height.
    pub fn height(&self) -> u32 {

The EXIF orientation value of the original image.

The [`dynamic`](Self::dynamic) image already has this factored in. This
value is only relevant to consumers of the raw [`data`](Self::data).
    pub fn exif_rotation(&self) -> Option<u32> {

The image's pixel density in pixels per inch, if known.

This is guaranteed to be positive.
    pub fn dpi(&self) -> Option<f64> {

Access the underlying dynamic image.
    pub fn dynamic(&self) -> &Arc<DynamicImage> {

Access the ICC profile, if any.
    pub fn icc(&self) -> Option<&Bytes> {

A raster graphics format.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum RasterFormat {

A format typically used in image exchange.
    Exchange(ExchangeFormat),

A format of raw pixel data.
    Pixel(PixelFormat),

A raster format typically used in image exchange, with efficient encoding.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum ExchangeFormat {

Raster format for illustrations and transparent graphics.
    Png,

Lossy raster format suitable for photos.
    Jpg,

Raster format that is typically used for short animated clips. Typst can
load GIFs, but they will become static.
    Gif,

Raster format that supports both lossy and lossless compression.
    Webp,

Try to detect the format of data in a buffer.
    pub fn detect(data: &[u8]) -> Option<Self> {

Information that is needed to understand a pixmap buffer.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct PixelFormat {

The channel encoding.
    pub encoding: PixelEncoding,

The pixel width.
    pub width: u32,

The pixel height.
    pub height: u32,

Determines the channel encoding of raw pixel data.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum PixelEncoding {

Three 8-bit channels: Red, green, blue.
    Rgb8,

Four 8-bit channels: Red, green, blue, alpha.
    Rgba8,

One 8-bit channel.
    Luma8,

Two 8-bit channels: Luma and alpha.
    Lumaa8,

Try to get the rotation from the EXIF metadata.
    fn exif_rotation(exif: &exif::Exif) -> Option<u32> {

Apply an EXIF rotation to a dynamic image.
    fn apply_rotation(image: &mut DynamicImage, rotation: u32) {

Try to determine the DPI (dots per inch) of the image.

This is guaranteed to be a positive value, or `None` if invalid or
unspecified.
    fn determine_dpi(data: &[u8], exif: Option<&exif::Exif>) -> Option<f64> {

Try to get the DPI from the EXIF metadata.
    fn exif_dpi(exif: &exif::Exif) -> Option<f64> {

Tries to extract the DPI from raw JPEG data (by inspecting the JFIF APP0
section).
    fn jpeg_dpi(data: &[u8]) -> Option<f64> {

Tries to extract the DPI from raw PNG data.
    fn png_dpi(mut data: &[u8]) -> Option<f64> {

Format the user-facing raster graphic decoding error message.
    fn format_image_error(error: image::ImageError) -> EcoString {


## visualize/image/svg.rs

A decoded SVG.
    #[derive(Clone, Hash)]
    pub struct SvgImage(Arc<SvgImageInner>);

The internal representation of an [`SvgImage`].
    struct SvgImageInner {

Decode an SVG image without fonts.
    #[comemo::memoize]
    #[typst_macros::time(name = "load svg")]
    pub fn new(data: Bytes) -> LoadResult<SvgImage> {

Decode an SVG image with access to fonts and linked images.
    #[comemo::memoize]
    #[typst_macros::time(name = "load svg")]
    pub fn with_fonts_images(

The raw image data.
    pub fn data(&self) -> &Bytes {

The SVG's width in pixels.
    pub fn width(&self) -> f64 {

The SVG's height in pixels.
    pub fn height(&self) -> f64 {

Accesses the usvg tree.
    pub fn tree(&self) -> &usvg::Tree {

The base conversion options, to be extended with font-related options
because those can change across the document.
    fn base_options() -> usvg::Options<'static> {

The pixel size of an SVG.
    fn tree_size(tree: &usvg::Tree) -> Axes<f64> {

Format the user-facing SVG decoding error message.
    fn format_usvg_error(error: usvg::Error) -> LoadError {

Provides Typst's fonts to usvg.
    struct FontResolver<'a> {

Typst's font book.
    book: &'a FontBook,

The world we use to load fonts.
    world: Tracked<'a, dyn World + 'a>,

The active list of font families at the location of the SVG.
    families: &'a [&'a str],

A mapping from Typst font indices to fontdb IDs.
    to_id: FxHashMap<usize, Option<fontdb::ID>>,

The reverse mapping.
    from_id: FxHashMap<fontdb::ID, Font>,

Accumulates a hash of all used fonts.
    hasher: SipHasher13,

Create a new font provider.
    fn new(

Returns a hash of all used fonts.
    fn finish(self) -> u128 {

Select a font.
    fn select_font(

Select a fallback font.
    fn select_fallback(

Tries to retrieve the ID for the index or loads the font, allocating
a new ID.
    fn get_or_load(

Tries to load the font with the given index in the font book into the
database and returns its ID.
    fn load(

Resolves linked images in an SVG.
(Linked SVG images from an SVG are not supported yet.)
    struct ImageResolver<'a> {

The world used to load linked images.
    world: Tracked<'a, dyn World + 'a>,

Parent folder of the SVG file, used to resolve hrefs to linked images, if any.
    svg_file: Option<FileId>,

The first error that occurred when loading a linked image, if any.
    error: Option<LoadError>,

Load a linked image or return None if a previous image caused an error,
or if the linked image failed to load.
Only the first error message is retained.
    fn load(&mut self, href: &str) -> Option<usvg::ImageKind> {

Load a linked image or return an error message string.
    fn load_or_error(&mut self, href: &str) -> StrResult<usvg::ImageKind> {


## visualize/line.rs

A line from one point to another.

= Example <example>
```example
#set page(height: 100pt)

#line(length: 100%)
#line(end: (50%, 50%))
#line(
  length: 4cm,
  stroke: 2pt + maroon,
)
```
    #[elem]
    pub struct LineElem {

The start point of the line.

Must be an array of exactly two relative lengths.
    pub start: Axes<Rel<Length>>,

The point where the line ends.
    pub end: Option<Axes<Rel<Length>>>,

The line's length. This is only respected if `end` is `{none}`.
    #[default(Abs::pt(30.0).into())]
    pub length: Rel<Length>,

The angle at which the line points away from the origin. This is only
respected if `end` is `{none}`.
    pub angle: Angle,

How to @stroke[stroke] the line.

```example
#set line(length: 100%)
#stack(
  spacing: 1em,
  line(stroke: 2pt + red),
  line(stroke: (paint: blue, thickness: 4pt, cap: "round")),
  line(stroke: (paint: blue, thickness: 1pt, dash: "dashed")),
  line(stroke: (paint: blue, thickness: 1pt, dash: ("dot", 2pt, 4pt, 2pt))),
)
```
    #[fold]
    pub stroke: Stroke,


## visualize/mod.rs

Hook up all visualize definitions.
    pub(super) fn define(global: &mut Scope) {


## visualize/paint.rs

How a fill or stroke should be painted.
    #[derive(Clone, Eq, PartialEq, Hash)]
    pub enum Paint {

A solid color.
    Solid(Color),

A gradient.
    Gradient(Gradient),

A tiling.
    Tiling(Tiling),

Unwraps a solid color used for text rendering.
    pub fn unwrap_solid(&self) -> Color {

Gets the relative coordinate system for this paint.
    pub fn relative(&self) -> Smart<RelativeTo> {

Turns this paint into a paint for a text decoration.

If this paint is a gradient, it will be converted to a gradient with
relative set to [`RelativeTo::Parent`].
    pub fn as_decoration(&self) -> Self {


## visualize/polygon.rs

A closed polygon.

The polygon is defined by its corner points and is closed automatically.

= Example <example>
```example
#polygon(
  fill: blue.lighten(80%),
  stroke: blue,
  (20%, 0pt),
  (60%, 0pt),
  (80%, 2cm),
  (0%,  2cm),
)
```
    #[elem(scope)]
    pub struct PolygonElem {

How to fill the polygon.

When setting a fill, the default stroke disappears. To create a
rectangle with both fill and stroke, you have to configure both.
    pub fill: Option<Paint>,

The drawing rule used to fill the polygon.

See the @curve.fill-rule[curve documentation] for an example.
    #[default]
    pub fill_rule: FillRule,

How to @stroke[stroke] the polygon.

Can be set to `{none}` to disable the stroke or to `{auto}` for a stroke
of `{1pt}` black if and only if no fill is given.
    #[fold]
    pub stroke: Smart<Option<Stroke>>,

The vertices of the polygon. Each point is specified as an array of two
@relative[relative lengths].
    #[variadic]
    pub vertices: Vec<Axes<Rel<Length>>>,

    #[scope]
A regular polygon, defined by its size and number of vertices.

```example
#polygon.regular(
  fill: blue.lighten(80%),
  stroke: blue,
  size: 30pt,
  vertices: 3,
)
```
    #[func(title = "Regular Polygon")]
    pub fn regular(

How to fill the polygon. See the general
@polygon.fill[polygon's documentation] for more details.
    #[named]
    fill: Option<Option<Paint>>,

How to stroke the polygon. See the general
@polygon.stroke[polygon's documentation] for more details.
    #[named]
    stroke: Option<Smart<Option<Stroke>>>,

The diameter of the
#link("https://en.wikipedia.org/wiki/Circumcircle")[circumcircle] of
the regular polygon.
    #[named]
    #[default(Em::one().into())]
    size: Length,

The number of vertices in the polygon.
    #[named]
    #[default(3)]
    vertices: u64,


## visualize/shape.rs

A rectangle with optional content.

= Example <example>
```example
// Without content.
#rect(width: 35%, height: 30pt)

// With content.
#rect[
  Automatically sized \
  to fit the content.
]
```
    #[elem(title = "Rectangle")]
    pub struct RectElem {

The rectangle's width, relative to its parent container.
    pub width: Smart<Rel<Length>>,

The rectangle's height, relative to its parent container.
    pub height: Sizing,

How to fill the rectangle.

When setting a fill, the default stroke disappears. To create a
rectangle with both fill and stroke, you have to configure both.

```example
#rect(fill: blue)
```
    pub fill: Option<Paint>,

How to stroke the rectangle. This can be:

- `{none}` to disable stroking

- `{auto}` for a stroke of `{1pt + black}` if and only if no fill is
  given.

- Any kind of @stroke[stroke]

- A dictionary describing the stroke for each side individually. The
  dictionary can contain the following keys in order of precedence:

  - `top`: The top stroke.
  - `right`: The right stroke.
  - `bottom`: The bottom stroke.
  - `left`: The left stroke.
  - `x`: The left and right stroke.
  - `y`: The top and bottom stroke.
  - `rest`: The stroke on all sides except those for which the
    dictionary explicitly sets a size.

  All keys are optional; omitted keys will use their previously set
  value, or the default stroke if never set.

```example
#stack(
  dir: ltr,
  spacing: 1fr,
  rect(stroke: red),
  rect(stroke: 2pt),
  rect(stroke: 2pt + red),
)
```
    #[fold]
    pub stroke: Smart<Sides<Option<Option<Stroke>>>>,

How much to round the rectangle's corners, relative to the minimum of
the width and height divided by two. This can be:

- A relative length for a uniform corner radius.

- A dictionary: With a dictionary, the stroke for each side can be set
  individually. The dictionary can contain the following keys in order
  of precedence:
  - `top-left`: The top-left corner radius.
  - `top-right`: The top-right corner radius.
  - `bottom-right`: The bottom-right corner radius.
  - `bottom-left`: The bottom-left corner radius.
  - `left`: The top-left and bottom-left corner radii.
  - `top`: The top-left and top-right corner radii.
  - `right`: The top-right and bottom-right corner radii.
  - `bottom`: The bottom-left and bottom-right corner radii.
  - `rest`: The radii for all corners except those for which the
    dictionary explicitly sets a size.

```example
#set rect(stroke: 4pt)
#rect(
  radius: (
    left: 5pt,
    top-right: 20pt,
    bottom-right: 10pt,
  ),
  stroke: (
    left: red,
    top: yellow,
    right: green,
    bottom: blue,
  ),
)
```
    #[fold]
    pub radius: Corners<Option<Rel<Length>>>,

How much to pad the rectangle's content. See the
@box.inset[box's documentation] for more details.
    #[fold]
    #[default(Sides::splat(Some(Abs::pt(5.0).into())))]
    pub inset: Sides<Option<Rel<Length>>>,

How much to expand the rectangle's size without affecting the layout.
See the @box.outset[box's documentation] for more details.
    #[fold]
    pub outset: Sides<Option<Rel<Length>>>,

The content to place into the rectangle.

When this is omitted, the rectangle takes on a default size of at most
`{45pt}` by `{30pt}`.
    #[positional]
    pub body: Option<Content>,

A square with optional content.

= Example <example>
```example
// Without content.
#square(size: 40pt)

// With content.
#square[
  Automatically \
  sized to fit.
]
```
    #[elem]
    pub struct SquareElem {

The square's side length. This is mutually exclusive with `width` and
`height`.
    #[external]
    pub size: Smart<Length>,

The square's width. This is mutually exclusive with `size` and `height`.

In contrast to `size`, this can be relative to the parent container's
width.
    #[parse(
    let size = args.named::<Smart<Length>>("size")?.map(|s| s.map(Rel::from));
    match size {
    None => args.named("width")?,
    size => size,
    }
    )]
    pub width: Smart<Rel<Length>>,

The square's height. This is mutually exclusive with `size` and `width`.

In contrast to `size`, this can be relative to the parent container's
height.
    #[parse(match size {
    None => args.named("height")?,
    size => size.map(Into::into),
    })]
    pub height: Sizing,

How to fill the square. See the @rect.fill[rectangle's documentation]
for more details.
    pub fill: Option<Paint>,

How to stroke the square. See the
@rect.stroke[rectangle's documentation] for more details.
    #[fold]
    pub stroke: Smart<Sides<Option<Option<Stroke>>>>,

How much to round the square's corners. See the
@rect.radius[rectangle's documentation] for more details.
    #[fold]
    pub radius: Corners<Option<Rel<Length>>>,

How much to pad the square's content. See the
@box.inset[box's documentation] for more details.
    #[fold]
    #[default(Sides::splat(Some(Abs::pt(5.0).into())))]
    pub inset: Sides<Option<Rel<Length>>>,

How much to expand the square's size without affecting the layout. See
the @box.outset[box's documentation] for more details.
    #[fold]
    pub outset: Sides<Option<Rel<Length>>>,

The content to place into the square. The square expands to fit this
content, keeping the 1-1 aspect ratio.

When this is omitted, the square takes on a default size of at most
`{30pt}`.
    #[positional]
    pub body: Option<Content>,

An ellipse with optional content.

= Example <example>
```example
// Without content.
#ellipse(width: 35%, height: 30pt)

// With content.
#ellipse[
  #set align(center)
  Automatically sized \
  to fit the content.
]
```
    #[elem]
    pub struct EllipseElem {

The ellipse's width, relative to its parent container.
    pub width: Smart<Rel<Length>>,

The ellipse's height, relative to its parent container.
    pub height: Sizing,

How to fill the ellipse. See the @rect.fill[rectangle's documentation]
for more details.
    pub fill: Option<Paint>,

How to stroke the ellipse. See the
@rect.stroke[rectangle's documentation] for more details.
    #[fold]
    pub stroke: Smart<Option<Stroke>>,

How much to pad the ellipse's content. See the
@box.inset[box's documentation] for more details.
    #[fold]
    #[default(Sides::splat(Some(Abs::pt(5.0).into())))]
    pub inset: Sides<Option<Rel<Length>>>,

How much to expand the ellipse's size without affecting the layout. See
the @box.outset[box's documentation] for more details.
    #[fold]
    pub outset: Sides<Option<Rel<Length>>>,

The content to place into the ellipse.

When this is omitted, the ellipse takes on a default size of at most
`{45pt}` by `{30pt}`.
    #[positional]
    pub body: Option<Content>,

A circle with optional content.

= Example <example>
```example
// Without content.
#circle(radius: 25pt)

// With content.
#circle[
  #set align(center + horizon)
  Automatically \
  sized to fit.
]
```
    #[elem]
    pub struct CircleElem {

The circle's radius. This is mutually exclusive with `width` and
`height`.
    #[external]
    pub radius: Length,

The circle's width. This is mutually exclusive with `radius` and
`height`.

In contrast to `radius`, this can be relative to the parent container's
width.
    #[parse(
    let size = args
    .named::<Smart<Length>>("radius")?
    .map(|s| s.map(|r| 2.0 * Rel::from(r)));
    match size {
    None => args.named("width")?,
    size => size,
    }
    )]
    pub width: Smart<Rel<Length>>,

The circle's height. This is mutually exclusive with `radius` and
`width`.

In contrast to `radius`, this can be relative to the parent container's
height.
    #[parse(match size {
    None => args.named("height")?,
    size => size.map(Into::into),
    })]
    pub height: Sizing,

How to fill the circle. See the @rect.fill[rectangle's documentation]
for more details.
    pub fill: Option<Paint>,

How to stroke the circle. See the
@rect.stroke[rectangle's documentation] for more details.
    #[fold]
    #[default(Smart::Auto)]
    pub stroke: Smart<Option<Stroke>>,

How much to pad the circle's content. See the
@box.inset[box's documentation] for more details.
    #[fold]
    #[default(Sides::splat(Some(Abs::pt(5.0).into())))]
    pub inset: Sides<Option<Rel<Length>>>,

How much to expand the circle's size without affecting the layout. See
the @box.outset[box's documentation] for more details.
    #[fold]
    pub outset: Sides<Option<Rel<Length>>>,

The content to place into the circle. The circle expands to fit this
content, keeping the 1-1 aspect ratio.
    #[positional]
    pub body: Option<Content>,

A geometric shape with optional fill and stroke.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct Shape {

The shape's geometry.
    pub geometry: Geometry,

The shape's background fill.
    pub fill: Option<Paint>,

The shape's fill rule.
    pub fill_rule: FillRule,

The shape's border stroke.
    pub stroke: Option<FixedStroke>,

The bounding box of the shape,
optionally taking the stroke into account
    pub fn bbox(&self, include_stroke: bool) -> Rect {

A fill rule for curve drawing.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum FillRule {

Specifies that "inside" is computed by a non-zero sum of signed edge crossings.
    #[default]
    NonZero,

Specifies that "inside" is computed by an odd number of edge crossings.
    EvenOdd,

A shape's geometry.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub enum Geometry {

A line to a point (relative to its position).
    Line(Point),

A rectangle with its origin in the topleft corner.
    Rect(Size),

A curve consisting of movements, lines, and Bézier segments.
    Curve(Curve),

Fill the geometry without a stroke.
    pub fn filled(self, fill: impl Into<Paint>) -> Shape {

Stroke the geometry without a fill.
    pub fn stroked(self, stroke: FixedStroke) -> Shape {

Set the geometry's background fill and stroke.
    pub fn filled_and_stroked(

The bounding box of the geometry,
optionally taking the stroke width of the shape into account
    pub fn bbox(&self, stroke: Option<&FixedStroke>) -> Rect {

The bounding box of a line including the stroke
    fn bbox_of_stroked_line(end: &Point, stroke: &FixedStroke) -> Rect {


## visualize/stroke.rs

Defines how to draw a line.

A stroke has a _paint_ (a solid color or gradient), a _thickness,_ a line
_cap,_ a line _join,_ a _miter limit,_ and a _dash_ pattern. All of these
values are optional and have sensible defaults.

= Example <example>
```example
#set line(length: 100%)
#stack(
  spacing: 1em,
  line(stroke: 2pt + red),
  line(stroke: (paint: blue, thickness: 4pt, cap: "round")),
  line(stroke: (paint: blue, thickness: 1pt, dash: "dashed")),
  line(stroke: 2pt + gradient.linear(..color.map.rainbow)),
)
```

= Simple strokes <simple-strokes>
You can create a simple solid stroke from a color, a thickness, or a
combination of the two. Specifically, wherever a stroke is expected you can
pass any of the following values:

- A length specifying the stroke's thickness. The color is inherited,
  defaulting to black.
- A color to use for the stroke. The thickness is inherited, defaulting to
  `{1pt}`.
- A stroke combined from color and thickness using the `+` operator as in
  `{2pt + red}`.

For full control, you can also provide a @dictionary[dictionary] or a
`{stroke}` object to any function that expects a stroke. The dictionary's
keys may include any of the parameters for the constructor function, shown
below.

= Fields <fields>
On a stroke object, you can access any of the fields listed in the
constructor function. For example, `{(2pt + blue).thickness}` is `{2pt}`.
Meanwhile, `{stroke(red).cap}` is `{auto}` because it's unspecified. Fields
set to `{auto}` are inherited.
    #[ty(scope, cast)]
    #[derive(Debug, Default, Clone, Eq, PartialEq, Hash)]
    pub struct Stroke<T: Numeric = Length> {

The stroke's paint.
    pub paint: Smart<Paint>,

The stroke's thickness.
    pub thickness: Smart<T>,

The stroke's line cap.
    pub cap: Smart<LineCap>,

The stroke's line join.
    pub join: Smart<LineJoin>,

The stroke's line dash pattern.
    pub dash: Smart<Option<DashPattern<T>>>,

The miter limit.
    pub miter_limit: Smart<Ratio>,

Create a stroke from a paint and a thickness.
    pub fn from_pair(paint: impl Into<Paint>, thickness: Length) -> Self {

    #[scope]
Converts a value to a stroke or constructs a stroke with the given
parameters.

Note that in most cases you do not need to convert values to strokes in
order to use them, as they will be converted automatically. However,
this constructor can be useful to ensure a value has all the fields of a
stroke.

```example
#let my-func(x) = {
    x = stroke(x) // Convert to a stroke
    [Stroke has thickness #x.thickness.]
}
#my-func(3pt) \
#my-func(red) \
#my-func(stroke(cap: "round", thickness: 1pt))
```
    #[func(constructor)]
    pub fn construct(

The color or gradient to use for the stroke.

If set to `{auto}`, the value is inherited, defaulting to `{black}`.
    #[external]
    paint: Smart<Paint>,

The stroke's thickness.

If set to `{auto}`, the value is inherited, defaulting to `{1pt}`.
    #[external]
    thickness: Smart<Length>,

How the ends of the stroke are rendered.

If set to `{auto}`, the value is inherited, defaulting to
`{"butt"}`.
    #[external]
    cap: Smart<LineCap>,

How sharp turns are rendered.

If set to `{auto}`, the value is inherited, defaulting to
`{"miter"}`.
    #[external]
    join: Smart<LineJoin>,

The dash pattern to use. This can be:

- One of the predefined patterns listed below.
- `{none}`, as an equivalent to the predefined pattern `{"solid"}`.
- An @array[array] with alternating lengths for dashes and gaps. You
  can also use the string `{"dot"}` for a length equal to the line
  thickness.
- A @dictionary[dictionary] with the keys `array` (same as the array
  above), and `phase` (of type @length[length]), which defines where
  in the pattern to start drawing.

If set to `{auto}`, the value is inherited, defaulting to `{none}`.

#example(
  title: "Usage",
  ```
  #set line(length: 100%, stroke: 2pt)
  #stack(
    spacing: 1em,
    line(stroke: (dash: "dashed")),
    line(stroke: (dash: (10pt, 5pt, "dot", 5pt))),
    line(stroke: (dash: (array: (10pt, 5pt, "dot", 5pt), phase: 10pt))),
  )
  ```
)

#example(
  title: "Predefined patterns",
  ```
  #set page(width: auto, height: auto)

  #let patterns = (
    ("dotted", "dashed", "dash-dotted").map(d => (
      "loosely-" + d,
      d,
      "densely-" + d,
    ))
  ).flatten()


  #let display(dash) = {
    set par(spacing: 0.3em)

    show "loosely": set text(eastern.darken(17%))
    show "densely": set text(purple)

    let derived = dash.starts-with("loosely-") or dash.starts-with("densely-")
    if derived { dash } else { strong(dash) }

    rect(
      line(stroke: (dash: dash), length: 100%),
      stroke: none,
      fill: yellow.transparentize(80%),
    )
  }

  #table(
    columns: 3,
    stroke: none,
    align: (left, center, left),

    table.cell(colspan: 3, align: center, display("solid")),
    ..patterns.map(display),
  )
  ```
)
    #[external]
    dash: Smart<Option<DashPattern>>,

Number at which protruding sharp bends are rendered with a bevel
instead or a miter join. The higher the number, the sharper an angle
can be before it is bevelled. Only applicable if `join` is
`{"miter"}`.

Specifically, the miter limit is the maximum ratio between the
corner's protrusion length and the stroke's thickness.

If set to `{auto}`, the value is inherited, defaulting to `{4.0}`.

```example
#let items = (
  curve.move((15pt, 0pt)),
  curve.line((0pt, 30pt)),
  curve.line((30pt, 30pt)),
  curve.line((10pt, 20pt)),
)

#set curve(stroke: 6pt + blue)
#stack(
  dir: ltr,
  spacing: 1cm,
  curve(stroke: (miter-limit: 1), ..items),
  curve(stroke: (miter-limit: 4), ..items),
  curve(stroke: (miter-limit: 5), ..items),
)
```
    #[external]
    miter_limit: Smart<f64>,

Map the contained lengths with `f`.
    pub fn map<F, U: Numeric>(self, f: F) -> Stroke<U>

Unpack the stroke, filling missing fields from the `default`.
    pub fn unwrap_or(self, default: FixedStroke) -> FixedStroke {

Unpack the stroke, filling missing fields with the default values.
    pub fn unwrap_or_default(self) -> FixedStroke {

The line cap of a stroke
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum LineCap {

Square stroke cap with the edge at the stroke's end point.
    Butt,

Circular stroke cap centered at the stroke's end point.
    Round,

Square stroke cap centered at the stroke's end point.
    Square,

The line join of a stroke
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum LineJoin {

Segments are joined with sharp edges. Sharp bends exceeding the miter
limit are bevelled instead.
    Miter,

Segments are joined with circular corners.
    Round,

Segments are joined with a bevel (a straight edge connecting the butts
of the joined segments).
    Bevel,

A line dash pattern.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct DashPattern<T: Numeric = Length, DT = DashLength<T>> {

The dash array.
    pub array: Vec<DT>,

The dash phase.
    pub phase: T,

`{()}`
    "solid" => Vec::new().into(),

`{("dot", 2pt)}`
    "dotted" => vec![DashLength::LineWidth, Abs::pt(2.0).into()].into(),

`{("dot", 1pt)}`
    "densely-dotted" => vec![DashLength::LineWidth, Abs::pt(1.0).into()].into(),

`{("dot", 4pt)}`
    "loosely-dotted" => vec![DashLength::LineWidth, Abs::pt(4.0).into()].into(),

`{(3pt, 3pt)}`
    "dashed" => vec![Abs::pt(3.0).into(), Abs::pt(3.0).into()].into(),

`{(3pt, 2pt)}`
    "densely-dashed" => vec![Abs::pt(3.0).into(), Abs::pt(2.0).into()].into(),

`{(3pt, 6pt)}`
    "loosely-dashed" => vec![Abs::pt(3.0).into(), Abs::pt(6.0).into()].into(),

`{(3pt, 2pt, "dot", 2pt)}`
    "dash-dotted" => vec![Abs::pt(3.0).into(), Abs::pt(2.0).into(), DashLength::LineWidth, Abs::pt(2.0).into()].into(),

`{(3pt, 1pt, "dot", 1pt)}`
    "densely-dash-dotted" => vec![Abs::pt(3.0).into(), Abs::pt(1.0).into(), DashLength::LineWidth, Abs::pt(1.0).into()].into(),

`{(3pt, 4pt, "dot", 4pt)}`
    "loosely-dash-dotted" => vec![Abs::pt(3.0).into(), Abs::pt(4.0).into(), DashLength::LineWidth, Abs::pt(4.0).into()].into(),

The length of a dash in a line dash pattern.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub enum DashLength<T: Numeric = Length> {

A fully specified stroke of a geometric shape.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct FixedStroke {

The stroke's paint.
    pub paint: Paint,

The stroke's thickness.
    pub thickness: Abs,

The stroke's line cap.
    pub cap: LineCap,

The stroke's line join.
    pub join: LineJoin,

The stroke's line dash pattern.
    pub dash: Option<DashPattern<Abs, Abs>>,

The miter limit. Defaults to 4.0, same as `tiny-skia`.
    pub miter_limit: Ratio,

Create a stroke from a paint and a thickness.
    pub fn from_pair(paint: impl Into<Paint>, thickness: Abs) -> Self {


## visualize/tiling.rs

A repeating tiling fill.

Typst supports the most common type of tilings, where a pattern is repeated
in a grid-like fashion, covering the entire area of an element that is
filled or stroked. The pattern is defined by a tile
@tiling.constructor.size[`size`] and a body defining the content of each
cell. You can also add horizontal or vertical
@tiling.constructor.spacing[`spacing`] between the cells of the tiling and
@tiling.constructor.offset[`offset`] the starting position of the tiling.

= Example <example>
```example
#let pat = tiling(size: (30pt, 30pt), {
  place(line(start: (0%, 0%), end: (100%, 100%)))
  place(line(start: (0%, 100%), end: (100%, 0%)))
})

#rect(fill: pat, width: 100%, height: 60pt, stroke: 1pt)
```

= Tilings on text <tilings-on-text>
Tilings are also supported on text, but only when setting
@tiling.constructor.relative[`relative`] to either `{auto}` (the default
value) or `{"parent"}`. To create word-by-word or glyph-by-glyph tilings,
you can wrap the words or characters of your text in @box[boxes] manually or
through a @reference:styling:show-rules[show rule].

```example
#let pat = tiling(
  size: (30pt, 30pt),
  relative: "parent",
  square(
    size: 30pt,
    fill: gradient
      .conic(..color.map.rainbow),
  )
)

#set text(fill: pat)
#lorem(10)
```
    #[ty(scope, cast, keywords = ["pattern"])]
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct Tiling(Arc<TilingInner>);

The internal representation of a [`Tiling`].
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    struct TilingInner {

The tiling's rendered content.
    frame: LazyHash<Frame>,

The tiling's tile size.
    size: Size,

The tiling's tile spacing.
    spacing: Size,

The tiling's tile offset.
    offset: Size,

The tiling's relative transform.
    relative: Smart<RelativeTo>,

    #[scope]
Construct a new tiling.

```example
#let pat = tiling(
  size: (20pt, 20pt),
  relative: "parent",
  place(
    dx: 5pt,
    dy: 5pt,
    rotate(45deg, square(
      size: 5pt,
      fill: black,
    )),
  ),
)

#rect(width: 100%, height: 60pt, fill: pat)
```
    #[func(constructor)]
    pub fn construct(

The bounding box of each cell of the tiling, specified as a `(x, y)`
pair.

If set to `{auto}`, the tiling takes on the size of the laid-out
content.
    #[named]
    #[default(Spanned::detached(Smart::Auto))]
    size: Spanned<Smart<Axes<Length>>>,

The spacing between cells of the tiling, specified as a `(x, y)`
pair.

If the spacing is lower than the size of the tiling, the tiling will
overlap with itself. If it is higher, the tiling will have gaps.

```example
>>> #set page(width: 5 * 30pt + 4 * 10pt + 2 * 15pt)
#let pat = tiling(
  size: (30pt, 30pt),
  spacing: (10pt, 20pt),
  square(size: 30pt, fill: gradient.conic(..color.map.rainbow)),
)

#rect(
  width: 100%,
  height: 80pt,
  fill: pat,
  stroke: (thickness: 1pt, dash: "dotted"),
)
```
    #[named]
    #[default(Spanned::detached(Axes::splat(Length::zero())))]
    spacing: Spanned<Axes<Length>>,

Shifts the entire tile grid without affecting the tile size or
spacing.

The offset is specified as a `(x, y)` pair. Positive `x` values move
the pattern to the right and positive `y` values move it down.
Relative values are resolved against the tile size plus spacing.

Note that the displacement caused by the offset affects the tiles
themselves while displacement of the inner contents (e.g. via
`{place(dx: .., dy: ..)}`) can cause clipping when the content
moves outside of the tile's bounding box.

```example
#set rect(width: 100%, height: 80pt, stroke: 1pt)

#let pat = tiling(
  size: (20pt, 20pt),
  circle(radius: 10pt, fill: blue),
)

#let pat-with-offset = tiling(
  size: (20pt, 20pt),
  offset: (50%, 50%),
  circle(radius: 10pt, fill: blue),
)

#grid(
  columns: 2,
  column-gutter: 10pt,
  rect(fill: pat),
  rect(fill: pat-with-offset),
)
```
    #[named]
    #[default(Spanned::new(Axes::splat(Rel::zero()), Span::detached()))]
    offset: Spanned<Axes<Rel<Length>>>,

Determines relative to which element's bounding box the tiling is
drawn.

By default, tilings are drawn relative to the shape they are being
painted on (`{"self"}`), unless the tiling is applied on text, in
which case they are relative to the closest ancestor container
(`{"parent"}`).

The parent of an element is the innermost @box or @block that
contains the element, or, if there is none, the page itself.

```example
#let pat = tiling(
  size: (20pt, 20pt),
  spacing: (5pt, 5pt),
  relative: "self",
  circle(radius: 10pt, fill: teal),
)

#let pat-with-parent = tiling(
  size: (20pt, 20pt),
  spacing: (5pt, 5pt),
  relative: "parent",
  circle(radius: 10pt, fill: teal),
)

#set raw(lang: "typc")
#table(
  columns: (1fr, 1fr, 1fr),
  rows: (auto, 80pt),
  table.header(`"self"`, `"parent"`, `"parent"`),

  // This one is local to the cell itself.
  table.cell(fill: pat, none),

  // These two are both page-relative, so the
  // pattern is continous.
  table.cell(fill: pat-with-parent, none),
  table.cell(fill: pat-with-parent, none),
)
```
    #[named]
    #[default(Smart::Auto)]
    relative: Smart<RelativeTo>,

The content of each cell of the tiling.
    body: Content,

Set the relative placement of the tiling.
    pub fn with_relative(mut self, relative: RelativeTo) -> Self {

Return the offset of the tiling in absolute units.
    pub fn offset(&self) -> Size {

Return the frame of the tiling.
    pub fn frame(&self) -> &Frame {

Return the size of the tiling in absolute units.
    pub fn size(&self) -> Size {

Return the spacing of the tiling in absolute units.
    pub fn spacing(&self) -> Size {

Returns the relative placement of the tiling.
    pub fn relative(&self) -> Smart<RelativeTo> {

Returns the relative placement of the tiling.
    pub fn unwrap_relative(&self, on_text: bool) -> RelativeTo {

