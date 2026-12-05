# Referencia: layout

## layout/abs.rs

An absolute length.
    #[derive(Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Abs(Scalar);

The zero length.
    pub const fn zero() -> Self {

The infinite length.
    pub const fn inf() -> Self {

Create an absolute length from a number of raw units.
    pub const fn raw(raw: f64) -> Self {

Create an absolute length from a value in a unit.
    pub fn with_unit(val: f64, unit: AbsUnit) -> Self {

Create an absolute length from a number of points.
    pub fn pt(pt: f64) -> Self {

Create an absolute length from a number of millimeters.
    pub fn mm(mm: f64) -> Self {

Create an absolute length from a number of centimeters.
    pub fn cm(cm: f64) -> Self {

Create an absolute length from a number of inches.
    pub fn inches(inches: f64) -> Self {

Get the value of this absolute length in raw units.
    pub const fn to_raw(self) -> f64 {

Get the value of this absolute length in raw units.
    pub const fn scalar(self) -> Scalar {

Get the value of this absolute length in a unit.
    pub fn to_unit(self, unit: AbsUnit) -> f64 {

Convert this to a number of points.
    pub fn to_pt(self) -> f64 {

Convert this to a number of millimeters.
    pub fn to_mm(self) -> f64 {

Convert this to a number of centimeters.
    pub fn to_cm(self) -> f64 {

Convert this to a number of inches.
    pub fn to_inches(self) -> f64 {

The absolute value of this length.
    pub fn abs(self) -> Self {

The minimum of this and another absolute length.
    pub fn min(self, other: Self) -> Self {

Set to the minimum of this and another absolute length.
    pub fn set_min(&mut self, other: Self) {

The maximum of this and another absolute length.
    pub fn max(self, other: Self) -> Self {

Set to the maximum of this and another absolute length.
    pub fn set_max(&mut self, other: Self) {

Whether the other absolute length fits into this one (i.e. is smaller).
Allows for a bit of slack.
    pub fn fits(self, other: Self) -> bool {

Compares two absolute lengths for whether they are approximately equal.
    pub fn approx_eq(self, other: Self) -> bool {

Whether the size is close to zero or negative.
    pub fn approx_empty(self) -> bool {

Returns a number that represent the sign of this length
    pub fn signum(self) -> f64 {

Different units of absolute measurement.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum AbsUnit {

Points.
    Pt,

Millimeters.
    Mm,

Centimeters.
    Cm,

Inches.
    In,

The epsilon for approximate length comparisons.
    const EPS: f64 = 1e-4;

How many raw units correspond to a value of `1.0` in this unit.
    const fn raw_scale(self) -> f64 {


## layout/align.rs

Aligns content horizontally and vertically.

= Example <example>
Let's start with centering our content horizontally:

```example
#set page(height: 120pt)
#set align(center)

Centered text, a sight to see \
In perfect balance, visually \
Not left nor right, it stands alone \
A work of art, a visual throne
```

To center something vertically, use _horizon_ alignment:

```example
#set page(height: 120pt)
#set align(horizon)

Vertically centered, \
the stage had entered, \
a new paragraph.
```

= Combining alignments <combining-alignments>
You can combine two alignments with the `+` operator. Let's also only apply
this to one piece of content by using the function form instead of a set
rule:

```example
#set page(height: 120pt)
Though left in the beginning ...

#align(right + bottom)[
  ... they were right in the end, \
  and with addition had gotten, \
  the paragraph to the bottom!
]
```

= Nested alignment <nested-alignment>
You can use varying alignments for layout containers and the elements within
them. This way, you can create intricate layouts:

```example
#align(center, block[
  #set align(left)
  Though centered together \
  alone \
  we \
  are \
  left.
])
```

= Alignment within the same line <alignment-within-the-same-line>
The `align` function performs block-level alignment and thus always
interrupts the current paragraph. To have different alignment for parts of
the same line, you should use @h[fractional spacing] instead:

```example
Start #h(1fr) End
```
    #[elem]
    pub struct AlignElem {

The @alignment[alignment] along both axes.

```example
#set page(height: 6cm)
#set text(lang: "ar")

مثال
#align(
  end + horizon,
  rect(inset: 12pt)[ركن]
)
```
    #[positional]
    #[fold]
    #[default]
    pub alignment: Alignment,

The content to align.
    #[required]
    pub body: Content,

Where to align something along an axis.

Possible values are:
- `start`: Aligns at the @direction.start[start] of the
  @text.dir[text direction].
- `end`: Aligns at the @direction.end[end] of the @text.dir[text direction].
- `left`: Align at the left.
- `center`: Aligns in the middle, horizontally.
- `right`: Aligns at the right.
- `top`: Aligns at the top.
- `horizon`: Aligns in the middle, vertically.
- `bottom`: Align at the bottom.

These values are available globally and also in the alignment type's scope,
so you can write either of the following two:

```example
#align(center)[Hi]
#align(alignment.center)[Hi]
```

= 2D alignments <2d-alignments>
To align along both axes at the same time, add the two alignments using the
`+` operator. For example, `top + right` aligns the content to the top right
corner.

```example
#set page(height: 3cm)
#align(center + bottom)[Hi]
```

= Fields <fields>
The `x` and `y` fields hold the alignment's horizontal and vertical
components, respectively (as yet another `alignment`). They may be `{none}`.

```example
#(top + right).x \
#left.x \
#left.y (none)
```
    #[ty(scope)]
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Alignment {

The horizontal component.
    pub const fn x(self) -> Option<HAlignment> {

The vertical component.
    pub const fn y(self) -> Option<VAlignment> {

Normalize the alignment to a LTR-TTB space.
    pub fn fix(self, text_dir: Dir) -> Axes<FixedAlignment> {

    #[scope]
The axis this alignment belongs to.
- `{"horizontal"}` for `start`, `left`, `center`, `right`, and `end`
- `{"vertical"}` for `top`, `horizon`, and `bottom`
- `{none}` for 2-dimensional alignments

```example
#left.axis() \
#bottom.axis()
```
    #[func]
    pub const fn axis(self) -> Option<Axis> {

The inverse alignment.

```example
#top.inv() \
#left.inv() \
#center.inv() \
#(left + bottom).inv()
```
    #[func(title = "Inverse")]
    pub const fn inv(self) -> Alignment {

Alignment on this axis can be fixed to an absolute direction.
    pub trait FixAlignment {

Resolve to the absolute alignment.
    fn fix(self, dir: Dir) -> FixedAlignment;

Where to align something horizontally.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum HAlignment {

The inverse horizontal alignment.
    pub const fn inv(self) -> Self {

A horizontal alignment which only allows `left`/`right` and `start`/`end`,
thus excluding `center`.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum OuterHAlignment {

Where to align something vertically.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub enum VAlignment {

The inverse vertical alignment.
    pub const fn inv(self) -> Self {

Returns the position of this alignment in a container with the given
extent.
    pub fn position(self, extent: Abs) -> Abs {

A vertical alignment which only allows `top` and `bottom`, thus excluding
`horizon`.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub enum OuterVAlignment {

An internal representation that combines horizontal or vertical alignments. The
allowed alignment positions are designated by the type parameter `H` and `V`.

This is not user-visible, but an internal type to impose type safety. For example,
`SpecificAlignment<HAlignment, OuterVAlignment>` does not allow vertical alignment
position "center", because `V = OuterVAlignment` doesn't have it.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum SpecificAlignment<H, V> {

The horizontal component.
    pub const fn x(self) -> Option<H> {

The vertical component.
    pub const fn y(self) -> Option<V> {

Normalize the alignment to a LTR-TTB space.
    pub fn fix(self, text_dir: Dir) -> Axes<FixedAlignment> {

A fixed alignment in the global coordinate space.

For horizontal alignment, start is globally left and for vertical alignment
it is globally top.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub enum FixedAlignment {

Returns the position of this alignment in a container with the given
extent.
    pub fn position(self, extent: Abs) -> Abs {

The inverse alignment.
    pub const fn inv(self) -> Self {


## layout/angle.rs

An angle describing a rotation.

Typst supports the following angular units:

- Degrees: `{180deg}`
- Radians: `{3.14rad}`

= Example <example>
```example
#rotate(10deg)[Hello there!]
```
    #[ty(scope, cast)]
    #[derive(Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Angle(Scalar);

The zero angle.
    pub const fn zero() -> Self {

Create an angle from a number of raw units.
    pub const fn raw(raw: f64) -> Self {

Create an angle from a value in a unit.
    pub fn with_unit(val: f64, unit: AngleUnit) -> Self {

Create an angle from a number of radians.
    pub fn rad(rad: f64) -> Self {

Create an angle from a number of degrees.
    pub fn deg(deg: f64) -> Self {

Create an angle from a ratio. 100% corresponds to `360deg`
    pub fn from_ratio(r: Ratio) -> Angle {

Get the value of this angle in raw units.
    pub const fn to_raw(self) -> f64 {

Get the value of this angle in a unit.
    pub fn to_unit(self, unit: AngleUnit) -> f64 {

Calculates the non-negative remainder in relation to a full angle.

Returns an angle within the interval of `0deg..=360deg`.
    pub fn normalized(self) -> Self {

The absolute value of the this angle.
    pub fn abs(self) -> Self {

Get the sine of this angle in radians.
    pub fn sin(self) -> f64 {

Get the cosine of this angle in radians.
    pub fn cos(self) -> f64 {

Get the tangent of this angle in radians.
    pub fn tan(self) -> f64 {

Get the arcsine of a number.
    pub fn asin(x: f64) -> Self {

Get the arccosine of a number.
    pub fn acos(x: f64) -> Self {

Get the arctangent of a number.
    pub fn atan(x: f64) -> Self {

Get the four-quadrant arctangent of a coordinate.

Returns a value in the range of `-180deg..=180deg`.
    pub fn atan2(y: f64, x: f64) -> Self {

Get the quadrant of the Cartesian plane that this angle lies in.

The angle is automatically normalized to the range `0deg..=360deg`.

The quadrants are defined as follows:
- First: `0deg..=90deg` (top-right)
- Second: `90deg..=180deg` (top-left)
- Third: `180deg..=270deg` (bottom-left)
- Fourth: `270deg..=360deg` (bottom-right)
    pub fn quadrant(self) -> Quadrant {

    #[scope]
Converts this angle to radians.
    #[func(name = "rad", title = "Radians")]
    pub fn to_rad(self) -> f64 {

Converts this angle to degrees.
    #[func(name = "deg", title = "Degrees")]
    pub fn to_deg(self) -> f64 {

Different units of angular measurement.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum AngleUnit {

Radians.
    Rad,

Degrees.
    Deg,

How many raw units correspond to a value of `1.0` in this unit.
    fn raw_scale(self) -> f64 {

A quadrant of the Cartesian plane.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub enum Quadrant {

The first quadrant, containing positive x and y values.
    First,

The second quadrant, containing negative x and positive y values.
    Second,

The third quadrant, containing negative x and y values.
    Third,

The fourth quadrant, containing positive x and negative y values.
    Fourth,


## layout/axes.rs

A container with a horizontal and vertical component.
    #[derive(Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Axes<T> {

The horizontal component.
    pub x: T,

The vertical component.
    pub y: T,

Create a new instance from the two components.
    pub const fn new(x: T, y: T) -> Self {

Create a new instance with two equal components.
    pub fn splat(v: T) -> Self

Map the individual fields with `f`.
    pub fn map<F, U>(self, mut f: F) -> Axes<U>

Convert from `&Axes<T>` to `Axes<&T>`.
    pub fn as_ref(&self) -> Axes<&T> {

Convert from `&Axes<T>` to `Axes<&<T as Deref>::Target>`.
    pub fn as_deref(&self) -> Axes<&T::Target>

Convert from `&mut Axes<T>` to `Axes<&mut T>`.
    pub fn as_mut(&mut self) -> Axes<&mut T> {

Zip two instances into an instance over a tuple.
    pub fn zip<U>(self, other: Axes<U>) -> Axes<(T, U)> {

Apply a function to this and another-instance componentwise.
    pub fn zip_map<F, V, U>(self, other: Axes<V>, mut f: F) -> Axes<U>

Whether a condition is true for at least one of fields.
    pub fn any<F>(self, mut f: F) -> bool

Whether a condition is true for both fields.
    pub fn all<F>(self, mut f: F) -> bool

Create a new instance with y set to its default value.
    pub fn with_x(x: T) -> Self {

Create a new instance with x set to its default value.
    pub fn with_y(y: T) -> Self {

The component-wise minimum of this and another instance.
    pub fn min(self, other: Self) -> Self {

The component-wise minimum of this and another instance.
    pub fn max(self, other: Self) -> Self {

The minimum of width and height.
    pub fn min_by_side(self) -> T {

The minimum of width and height.
    pub fn max_by_side(self) -> T {

Evaluate the axes relative to the given `size`.
    pub fn relative_to(&self, size: Size) -> Size {

The two layouting axes.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Axis {

The horizontal axis.
    X,

The vertical  axis.
    Y,

The direction with the given positivity for this axis.
    pub fn dir(self, positive: bool) -> Dir {

The other axis.
    pub fn other(self) -> Self {

Unwrap the individual fields.
    pub fn unwrap_or(self, other: Axes<T>) -> Axes<T> {

Select `t.x` if `self.x` is true and `f.x` otherwise and same for `y`.
    pub fn select<T>(self, t: Axes<T>, f: Axes<T>) -> Axes<T> {


## layout/columns.rs

Separates a region into multiple equally sized columns.

The `column` function lets you separate the interior of any container into
multiple columns. It will currently not balance the height of the columns.
Instead, the columns will take up the height of their container or the
remaining height on the page. Support for balanced columns is planned for
the future.

When arranging content across multiple columns, use @colbreak to explicitly
continue in the next column.

= Example <example>
```example
#columns(2, gutter: 8pt)[
  This text is in the
  first column.

  #colbreak()

  This text is in the
  second column.
]
```

= #short-or-long[Page Level][Page-level columns] <page-level>
If you need to insert columns across your whole document, use the `{page}`
function's @page.columns[`columns` parameter] instead. This will create the
columns directly at the page-level rather than wrapping all of your content
in a layout container. As a result, things like @pagebreak[pagebreaks],
@footnote[footnotes], and @par.line[line numbers] will continue to work as
expected. For more information, also read the
@guides:page-setup:columns[relevant part of the page setup guide].

= #short-or-long[Breaking Out][Breaking out of columns] <breaking-out>
To temporarily break out of columns (e.g. for a paper's title), use
parent-scoped floating placement:

#example(
  single: true,
  ```
  #set page(columns: 2, height: 150pt)

  #place(
    top + center,
    scope: "parent",
    float: true,
    text(1.4em, weight: "bold")[
      My document
    ],
  )

  #lorem(40)
  ```
)
    #[elem]
    pub struct ColumnsElem {

The number of columns.
    #[positional]
    #[default(NonZeroUsize::new(2).unwrap())]
    pub count: NonZeroUsize,

The size of the gutter space between each column.
    #[default(Ratio::new(0.04).into())]
    pub gutter: Rel<Length>,

The content that should be layouted into the columns.
    #[required]
    pub body: Content,

Forces a column break.

The function will behave like a @pagebreak[page break] when used in a single
column layout or the last column on a page. Otherwise, content after the
column break will be placed in the next column.

= Example <example>
```example
#set page(columns: 2)
Preliminary findings from our
ongoing research project have
revealed a hitherto unknown
phenomenon of extraordinary
significance.

#colbreak()
Through rigorous experimentation
and analysis, we have discovered
a hitherto uncharacterized process
that defies our current
understanding of the fundamental
laws of nature.
```
    #[elem(title = "Column Break")]
    pub struct ColbreakElem {

If `{true}`, the column break is skipped if the current column is
already empty.
    #[default(false)]
    pub weak: bool,


## layout/container.rs

An inline-level container that sizes content.

All elements except inline math, text, and boxes are block-level and cannot
occur inside of a @par[paragraph]. The box function can be used to integrate
such elements into a paragraph. Boxes take the size of their contents by
default but can also be sized explicitly.

= Example <example>
```example
Refer to the docs
#box(
  height: 9pt,
  image("docs.svg")
)
for more information.
```
    #[elem]
    pub struct BoxElem {

The width of the box.

Boxes can have @fraction[fractional] widths, as the example below
demonstrates.

_Note:_ Currently, only boxes and only their widths might be
fractionally sized within paragraphs. Support for fractionally sized
images, shapes, and more might be added in the future.

```example
Line in #box(width: 1fr, line(length: 100%)) between.
```
    pub width: Sizing,

The height of the box.
    pub height: Smart<Rel<Length>>,

The vertical position of the box's baseline. This is used to align the
box with the text surrounding it in a paragraph, as the baseline is
meant to go right below text by default.

By default, the box's baseline will match the baseline of its contents
(for example, of the text or equation inside it) - this is the `{auto}`
option. However, the baseline can be adjusted in two ways. The first one
is to simply pick a vertical @alignment[alignment], such as `{top}`,
`{horizon}` or `{bottom}`, to place the baseline at that position,
relative to the total height of the box (including inset).

The other way to adjust it is to shift the default baseline vertically
by some amount, specified as a @relative[relative length]. For example,
a value of `{2pt}` will move it up by that exact length (causing the
contents to go _down_, as the alignment point moves _up_), whereas
`{-40%}` will shift the baseline _down_ by 40% of the box's total
height, including inset (thus causing the contents to move _up_).

Both options can be specified at the same time through a dictionary with
the keys `at` and `shift`, respectively. For example, when specifying
`{(at: bottom, shift: 10pt)}`, the box's baseline will be set to the
height exactly `{10pt}` above the bottom of its contents.

```example
Image: #box(baseline: 40%, image("tiger.jpg", width: 2cm)).
```
    pub baseline: BaselinePos,

The box's background color. See the
@rect.fill[rectangle's documentation] for more details.
    pub fill: Option<Paint>,

The box's border color. See the @rect.stroke[rectangle's documentation]
for more details.
    #[fold]
    pub stroke: Sides<Option<Option<Stroke>>>,

How much to round the box's corners. See the
@rect.radius[rectangle's documentation] for more details.
    #[fold]
    pub radius: Corners<Option<Rel<Length>>>,

How much to pad the box's content.

This can be a single length for all sides or a dictionary of lengths for
individual sides. When passing a dictionary, it can contain the
following keys in order of precedence: `top`, `right`, `bottom`, `left`
(controlling the respective cell sides), `x`, `y` (controlling vertical
and horizontal insets), and `rest` (covers all insets not styled by
other dictionary entries). All keys are optional; omitted keys will use
their previously set value, or the default value if never set.

@relative[Relative lengths] for this parameter are relative to the box
size excluding @box.outset[outset]. Note that relative insets and
outsets are different from relative @box.width[widths] and
@box.height[heights], which are relative to the container.

_Note:_ When the box contains text, its exact size depends on the
current @text.top-edge[text edges].

```example
#rect(inset: 0pt)[Tight]
```
    #[fold]
    pub inset: Sides<Option<Rel<Length>>>,

How much to expand the box's size without affecting the layout.

This can be a single length for all sides or a dictionary of lengths for
individual sides. @relative[Relative lengths] for this parameter are
relative to the box size excluding outset. See the documentation for
@box.inset[inset] above for further details.

This is useful to prevent padding from affecting line layout. For a
generalized version of the example below, see the documentation for the
@raw.block[raw text's block parameter].

```example
An inline
#box(
  fill: luma(235),
  inset: (x: 3pt, y: 0pt),
  outset: (y: 3pt),
  radius: 2pt,
)[rectangle].
```
    #[fold]
    pub outset: Sides<Option<Rel<Length>>>,

Whether to clip the content inside the box.

Clipping is useful when the box's content is larger than the box itself,
as any content that exceeds the box's bounds will be hidden.

```example
#box(
  width: 50pt,
  height: 50pt,
  clip: true,
  image("tiger.jpg", width: 100pt, height: 100pt)
)
```
    #[default(false)]
    pub clip: bool,

The contents of the box.
    #[positional]
    pub body: Option<Content>,

An inline-level container that can produce arbitrary items that can break
across lines.
    #[elem(Construct)]
    pub struct InlineElem {

A callback that is invoked with the regions to produce arbitrary inline
items.
    #[required]
    #[internal]
    body: callbacks::InlineCallback,

Create an inline-level item with a custom layouter.
    #[allow(clippy::type_complexity)]
    pub fn layouter<T: NativeElement>(

Layout the element.
    pub fn layout(

Layouted items suitable for placing in a paragraph.
    #[derive(Debug, Clone)]
    pub enum InlineItem {

Absolute spacing between other items, and whether it is weak.
    Space(Abs, bool),

Layouted inline-level content.
    Frame(Frame),

A block-level container.

Such a container can be used to separate content, size it, and give it a
background or border.

Blocks are also the primary way to control whether text becomes part of a
paragraph or not. See
@par:what-becomes-a-paragraph[the paragraph documentation] for more details.

= Examples <examples>
With a block, you can give a background to content while still allowing it
to break across multiple pages.

```example
#set page(height: 100pt)
#block(
  fill: luma(230),
  inset: 8pt,
  radius: 4pt,
  lorem(30),
)
```

Blocks are also useful to force elements that would otherwise be inline to
become block-level, especially when writing show rules.

```example
#show heading: it => it.body
= Blockless
More text.

#show heading: it => block(it.body)
= Blocky
More text.
```
    #[elem]
    pub struct BlockElem {

The block's width.

```example
#set align(center)
#block(
  width: 60%,
  inset: 8pt,
  fill: silver,
  lorem(10),
)
```
    pub width: Smart<Rel<Length>>,

The block's height. When the height is larger than the remaining space
on a page and @block.breakable[`breakable`] is `{true}`, the block will
continue on the next page with the remaining height.

```example
#set page(height: 80pt)
#set align(center)
#block(
  width: 80%,
  height: 150%,
  fill: aqua,
)
```
    pub height: Sizing,

Whether the block can be broken and continue on the next page.

```example
#set page(height: 80pt)
The following block will
jump to its own page.
#block(
  breakable: false,
  lorem(15),
)
```
    #[default(true)]
    pub breakable: bool,

The block's background color. See the
@rect.fill[rectangle's documentation] for more details.
    pub fill: Option<Paint>,

The block's border color. See the
@rect.stroke[rectangle's documentation] for more details.
    #[fold]
    pub stroke: Sides<Option<Option<Stroke>>>,

How much to round the block's corners. See the
@rect.radius[rectangle's documentation] for more details.
    #[fold]
    pub radius: Corners<Option<Rel<Length>>>,

How much to pad the block's content. See the
@box.inset[box's documentation] for more details.
    #[fold]
    pub inset: Sides<Option<Rel<Length>>>,

How much to expand the block's size without affecting the layout. See
the @box.outset[box's documentation] for more details.
    #[fold]
    pub outset: Sides<Option<Rel<Length>>>,

The spacing around the block. When `{auto}`, inherits the paragraph
@par.spacing[`spacing`].

For two adjacent blocks, the larger of the first block's `below` and the
second block's `above` spacing wins. Moreover, block spacing takes
precedence over paragraph @par.spacing[`spacing`].

Note that this is only a shorthand to set `above` and `below` to the
same value. Since the values for `above` and `below` might differ, a
@reference:context[context] block only provides access to
`{block.above}` and `{block.below}`, not to `{block.spacing}` directly.

This property can be used in combination with a show rule to adjust the
spacing around arbitrary block-level elements.

```example
#set align(center)
#show math.equation: set block(above: 8pt, below: 16pt)

This sum of $x$ and $y$:
$ x + y = z $
A second paragraph.
```
    #[external]
    #[default(Smart::Custom(Em::new(1.2).into()))]
    pub spacing: Smart<Spacing>,

The spacing between this block and its predecessor.
    #[parse(
    let spacing = args.named("spacing")?;
    args.named("above")?.or(spacing)
    )]
    pub above: Smart<Spacing>,

The spacing between this block and its successor.
    #[parse(args.named("below")?.or(spacing))]
    pub below: Smart<Spacing>,

Whether to clip the content inside the block.

Clipping is useful when the block's content is larger than the block
itself, as any content that exceeds the block's bounds will be hidden.

```example
#block(
  width: 50pt,
  height: 50pt,
  clip: true,
  image("tiger.jpg", width: 100pt, height: 100pt)
)
```
    #[default(false)]
    pub clip: bool,

Whether this block must stick to the following one, with no break in
between.

This is, by default, set on heading blocks to prevent orphaned headings
at the bottom of the page.

```example
>>> #set page(height: 140pt)
// Disable stickiness of headings.
#show heading: set block(sticky: false)
#lorem(20)

= Chapter
#lorem(10)
```
    #[default(false)]
    pub sticky: bool,

The contents of the block.
    #[positional]
    pub body: Option<BlockBody>,

Creates a new block element with a normal content body and directly
packs it into type-erased content.
    pub fn packed(body: Content) -> Content {

Create a block with a custom single-region layouter.

Such a block must have `breakable: false` (which is set by this
constructor).
    pub fn single_layouter<T: NativeElement>(

Create a block with a custom multi-region layouter.
    pub fn multi_layouter<T: NativeElement>(

The contents of a block.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum BlockBody {

The block contains normal content.
    Content(Content),

The block contains a layout callback that needs access to just one
base region.
    SingleLayouter(callbacks::BlockSingleCallback),

The block contains a layout callback that needs access to the exact
regions.
    MultiLayouter(callbacks::BlockMultiCallback),

Defines how to size something along an axis.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Sizing {

A track that fits its item's contents.
    #[default]
    Auto,

A size specified in absolute terms and relative to the parent's size.
    Rel(Rel),

A size specified as a fraction of the remaining free space in the
parent.
    Fr(Fr),

Whether this is an automatic sizing.
    pub fn is_auto(self) -> bool {

Whether this is fractional sizing.
    pub fn is_fractional(self) -> bool {

Configuration for a box's baseline.

Here `None` means unspecified and fields set to it are inherited.
    #[derive(Debug, Copy, Clone, PartialEq, Hash)]
    pub struct BaselinePos {

Baseline's reference position relative to the height of the box's
contents.
    at: Option<Smart<VAlignment>>,

Amount to shift the baseline by.
    shift: Option<Rel<Length>>,

Baseline position relative to frame height, or `auto` to align with the
inner baseline.
    pub fn at(&self) -> Smart<VAlignment> {

Amount to shift by, with default resolved.
    pub fn shift(&self) -> Rel<Length> {

Manual closure implementations for layout callbacks.

Normal closures are not `Hash`, so we can't use them.
    mod callbacks {


## layout/corners.rs

A container with components for the four corners of a rectangle.
    #[derive(Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Corners<T> {

The value for the top left corner.
    pub top_left: T,

The value for the top right corner.
    pub top_right: T,

The value for the bottom right corner.
    pub bottom_right: T,

The value for the bottom left corner.
    pub bottom_left: T,

Create a new instance from the four components.
    pub const fn new(top_left: T, top_right: T, bottom_right: T, bottom_left: T) -> Self {

Create an instance with four equal components.
    pub fn splat(value: T) -> Self

Map the individual fields with `f`.
    pub fn map<F, U>(self, mut f: F) -> Corners<U>

Zip two instances into one.
    pub fn zip<U>(self, other: Corners<U>) -> Corners<(T, U)> {

An iterator over the corners, starting with the top left corner,
clockwise.
    pub fn iter(&self) -> impl Iterator<Item = &T> {

Whether all sides are equal.
    pub fn is_uniform(&self) -> bool

Unwrap-or-default the individual corners.
    pub fn unwrap_or_default(self) -> Corners<T>

The four corners of a rectangle.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Corner {

The top left corner.
    TopLeft,

The top right corner.
    TopRight,

The bottom right corner.
    BottomRight,

The bottom left corner.
    BottomLeft,

The opposite corner.
    pub fn inv(self) -> Self {

The next corner, clockwise.
    pub fn next_cw(self) -> Self {

The next corner, counter-clockwise.
    pub fn next_ccw(self) -> Self {

The next side, clockwise.
    pub fn side_cw(self) -> Side {

The next side, counter-clockwise.
    pub fn side_ccw(self) -> Side {


## layout/dir.rs

The four directions into which content can be laid out.

Possible values are:
- `{ltr}`: Left to right.
- `{rtl}`: Right to left.
- `{ttb}`: Top to bottom.
- `{btt}`: Bottom to top.

These values are available globally and also in the direction type's scope,
so you can write either of the following two:

```example
#stack(dir: rtl)[A][B][C]
#stack(dir: direction.rtl)[A][B][C]
```
    #[ty(scope, name = "direction")]
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Dir {

Left to right.
    LTR,

Right to left.
    RTL,

Top to bottom.
    TTB,

Bottom to top.
    BTT,

Whether this direction points into the positive coordinate direction.

The positive directions are left-to-right and top-to-bottom.
    pub const fn is_positive(self) -> bool {

    #[scope]
Returns a direction from a starting point.

```example
#direction.from(left) \
#direction.from(right) \
#direction.from(top) \
#direction.from(bottom)
```
    #[func]
    pub const fn from(side: Side) -> Dir {

Returns a direction from an end point.

```example
#direction.to(left) \
#direction.to(right) \
#direction.to(top) \
#direction.to(bottom)
```
    #[func]
    pub const fn to(side: Side) -> Dir {

The axis this direction belongs to, either `{"horizontal"}` or
`{"vertical"}`.

```example
#ltr.axis() \
#ttb.axis()
```
    #[func]
    pub const fn axis(self) -> Axis {

The corresponding sign, for use in calculations.

```example
#ltr.sign() \
#rtl.sign() \
#ttb.sign() \
#btt.sign()
```
    #[func]
    pub const fn sign(self) -> i64 {

The start point of this direction, as an alignment.

```example
#ltr.start() \
#rtl.start() \
#ttb.start() \
#btt.start()
```
    #[func]
    pub const fn start(self) -> Side {

The end point of this direction, as an alignment.

```example
#ltr.end() \
#rtl.end() \
#ttb.end() \
#btt.end()
```
    #[func]
    pub const fn end(self) -> Side {

The inverse direction.

```example
#ltr.inv() \
#rtl.inv() \
#ttb.inv() \
#btt.inv()
```
    #[func(title = "Inverse")]
    pub const fn inv(self) -> Dir {


## layout/em.rs

A length that is relative to the font size.

`1em` is the same as the font size.
    #[derive(Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Em(Scalar);

The zero em length.
    pub const fn zero() -> Self {

The font size.
    pub const fn one() -> Self {

Creates a font-relative length.
    pub const fn new(em: f64) -> Self {

Creates an em length from font units at the given units per em.
    pub fn from_units(units: impl Into<f64>, units_per_em: f64) -> Self {

Creates an em length from an absolute length at the given font size.
    pub fn from_abs(length: Abs, font_size: Abs) -> Self {

Creates an em length from a length at the given font size.
    pub fn from_length(length: Length, font_size: Abs) -> Em {

The number of em units.
    pub const fn get(self) -> f64 {

The absolute value of this em length.
    pub fn abs(self) -> Self {

Converts to an absolute length at the given font size.
    pub fn at(self, font_size: Abs) -> Abs {


## layout/fr.rs

Defines how the remaining space in a layout is distributed.

Each fractionally sized element gets space based on the ratio of its
fraction to the sum of all fractions.

For more details, also see the @h and @v functions and the
@grid[`grid` function].

= Example <example>
```example
Left #h(1fr) Left-ish #h(2fr) Right
```
    #[ty(cast, name = "fraction")]
    #[derive(Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Fr(Scalar);

Takes up zero space: `0fr`.
    pub const fn zero() -> Self {

Takes up as much space as all other items with this fraction: `1fr`.
    pub const fn one() -> Self {

Create a new fraction.
    pub const fn new(ratio: f64) -> Self {

Get the underlying number.
    pub const fn get(self) -> f64 {

The absolute value of this fraction.
    pub fn abs(self) -> Self {

Determine this fraction's share in the remaining space.
    pub fn share(self, total: Self, remaining: Abs) -> Abs {


## layout/fragment.rs

A partial layout result.
    #[derive(Clone)]
    pub struct Fragment(Vec<Frame>);

Create a fragment from a single frame.
    pub fn frame(frame: Frame) -> Self {

Create a fragment from multiple frames.
    pub fn frames(frames: Vec<Frame>) -> Self {

Return `true` if the length is 0.
    pub fn is_empty(&self) -> bool {

The number of frames in the fragment.
    pub fn len(&self) -> usize {

Extract the first and only frame.

Panics if there are multiple frames.
    #[track_caller]
    pub fn into_frame(self) -> Frame {

Extract the frames.
    pub fn into_frames(self) -> Vec<Frame> {

Extract a slice with the contained frames.
    pub fn as_slice(&self) -> &[Frame] {

Iterate over the contained frames.
    pub fn iter(&self) -> std::slice::Iter<'_, Frame> {

Iterate over the contained frames.
    pub fn iter_mut(&mut self) -> std::slice::IterMut<'_, Frame> {


## layout/frame.rs

A finished layout with items at fixed positions.
    #[derive(Default, Clone, Hash)]
    pub struct Frame {

The size of the frame.
    size: Size,

The baseline of the frame measured from the top. If this is `None`, the
frame's implicit baseline is at the bottom.
    baseline: Option<Abs>,

The items composing this layout.
    items: Arc<LazyHash<Vec<(Point, FrameItem)>>>,

The hardness of this frame.

Determines whether it is a boundary for gradient drawing.
    kind: FrameKind,

Constructor, accessors and setters.
    impl Frame {

Create a new, empty frame.

Panics if the size is not finite.
    #[track_caller]
    pub fn new(size: Size, kind: FrameKind) -> Self {

Create a new, empty soft frame.

Panics if the size is not finite.
    #[track_caller]
    pub fn soft(size: Size) -> Self {

Create a new, empty hard frame.

Panics if the size is not finite.
    #[track_caller]
    pub fn hard(size: Size) -> Self {

Sets the frame's hardness.
    pub fn set_kind(&mut self, kind: FrameKind) {

Sets the frame's hardness builder-style.
    pub fn with_kind(mut self, kind: FrameKind) -> Self {

Whether the frame is hard or soft.
    pub fn kind(&self) -> FrameKind {

Whether the frame contains no items.
    pub fn is_empty(&self) -> bool {

The size of the frame.
    pub fn size(&self) -> Size {

The size of the frame, mutably.
    pub fn size_mut(&mut self) -> &mut Size {

Set the size of the frame.
    pub fn set_size(&mut self, size: Size) {

The width of the frame.
    pub fn width(&self) -> Abs {

The height of the frame.
    pub fn height(&self) -> Abs {

The vertical position of the frame's baseline.
    pub fn baseline(&self) -> Abs {

Whether the frame has a non-default baseline.
    pub fn has_baseline(&self) -> bool {

Set the frame's baseline from the top.
    pub fn set_baseline(&mut self, baseline: Abs) {

Remove the frame's natural baseline. This might be needed after
applying a certain transformation that would invalidate the baseline
position, in such a way that the ideal new position is not clear.
    pub fn clear_baseline(&mut self) {

The distance from the baseline to the top of the frame.

This is the same as `baseline()`, but more in line with the terminology
used in math layout.
    pub fn ascent(&self) -> Abs {

The distance from the baseline to the bottom of the frame.
    pub fn descent(&self) -> Abs {

An iterator over the items inside this frame alongside their positions
relative to the top-left of the frame.
    pub fn items(&self) -> std::slice::Iter<'_, (Point, FrameItem)> {

Insert items and subframes.
    impl Frame {

The layer the next item will be added on. This corresponds to the number
of items in the frame.
    pub fn layer(&self) -> usize {

Add an item at a position in the foreground.
    pub fn push(&mut self, pos: Point, item: FrameItem) {

Add multiple items at a position in the foreground.

The first item in the iterator will be the one that is most in the
background.
    pub fn push_multiple<I>(&mut self, items: I)

Add a frame at a position in the foreground.

Automatically decides whether to inline the frame or to include it as a
group based on the number of items in it.
    pub fn push_frame(&mut self, pos: Point, frame: Frame) {

Insert an item at the given layer in the frame.

This panics if the layer is greater than the number of layers present.
    #[track_caller]
    pub fn insert(&mut self, layer: usize, pos: Point, item: FrameItem) {

Add an item at a position in the background.
    pub fn prepend(&mut self, pos: Point, item: FrameItem) {

Add multiple items at a position in the background.

The first item in the iterator will be the one that is most in the
background.
    pub fn prepend_multiple<I>(&mut self, items: I)

Add a frame at a position in the background.
    pub fn prepend_frame(&mut self, pos: Point, frame: Frame) {

Filters out items in the frame in-place.
    pub fn retain(&mut self, mut filter: impl FnMut(&mut FrameItem) -> bool) {

Whether the given frame should be inlined.
    fn should_inline(&self, frame: &Frame) -> bool {

Inline a frame at the given layer.
    fn inline(&mut self, layer: usize, pos: Point, frame: Frame) {

Modify the frame.
    impl Frame {

Remove all items from the frame.
    pub fn clear(&mut self) {

Adjust the frame's size, translate the original content by an offset
computed according to the given alignments, and return the amount of
offset.
    pub fn resize(&mut self, target: Size, align: Axes<FixedAlignment>) -> Point {

Move the baseline and contents of the frame by an offset.
    pub fn translate(&mut self, offset: Point) {

Move the contents of the frame without changing the baseline.
    pub fn translate_visual(&mut self, offset: Point) {

Hide all content in the frame, but keep metadata.
    pub fn hide(&mut self) {

Add a background fill.
    pub fn fill(&mut self, fill: impl Into<Paint>) {

Arbitrarily transform the contents of the frame.
    pub fn transform(&mut self, transform: Transform) {

Clip the contents of a frame to a clip curve.

The clip curve can be the size of the frame in the case of a rectangular
frame. In the case of a frame with rounded corner, this should be a
curve that matches the frame's outline.
    pub fn clip(&mut self, clip_curve: Curve) {

Add a label to the frame.
    pub fn label(&mut self, label: Label) {

Set a parent for the frame. As a result, all elements in the frame
become logically ordered immediately after the given location.
    pub fn set_parent(&mut self, parent: FrameParent) {

Wrap the frame's contents in a group and modify that group with `f`.
    fn group<F>(&mut self, f: F)

Tools for debugging.
    impl Frame {

Add a full size aqua background and a red baseline for debugging.
    pub fn mark_box(mut self) -> Self {

Debug in place. Add a full size aqua background and a red baseline for debugging.
    pub fn mark_box_in_place(&mut self) {

Add a green marker at a position for debugging.
    pub fn mark_point(&mut self, pos: Point) {

Add a green marker line at a position for debugging.
    pub fn mark_line(&mut self, y: Abs) {

The hardness of a frame.

This corresponds to whether or not the frame is considered to be the
innermost parent of its contents. This is used to determine the coordinate
reference system for gradients.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum FrameKind {

A container which follows its parent's size.

Soft frames are the default since they do not impact the layout of
a gradient set on one of its children.
    #[default]
    Soft,

A container which uses its own size.

This is used for pages, blocks, and boxes.
    Hard,

Returns `true` if the frame is soft.
    pub fn is_soft(self) -> bool {

Returns `true` if the frame is hard.
    pub fn is_hard(self) -> bool {

The building block frames are composed of.
    #[derive(Clone, Hash)]
    pub enum FrameItem {

A subframe with optional transformation and clipping.
    Group(GroupItem),

A run of shaped text.
    Text(TextItem),

A geometric shape with optional fill and stroke.
    Shape(Shape, Span),

An image and its size.
    Image(Image, Size, Span),

An internal or external link to a destination.
    Link(Destination, Size),

An introspectable element that produced something within this frame.
    Tag(Tag),

A subframe with optional transformation and clipping.
    #[derive(Clone, Hash)]
    pub struct GroupItem {

The group's frame.
    pub frame: Frame,

A transformation to apply to the group.
    pub transform: Transform,

A curve which should be used to clip the group.
    pub clip: Option<Curve>,

The group's label.
    pub label: Option<Label>,

The group's logical parent. All elements in this group are logically
ordered immediately after the parent's start location. This can be
thought of as inserting the elements at the end but still inside of the
parent.
    pub parent: Option<FrameParent>,

Create a new group with default settings.
    pub fn new(frame: Frame) -> Self {

The parent of a [`GroupItem`]. The child will be logically ordered at the
end but still inside of the parent.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct FrameParent {

The location of the parent element.
    pub location: Location,

Whether the child has inherited the parent's styles.
    pub inherit: Inherit,

Create a new frame parent.
    pub const fn new(location: Location, inherit: Inherit) -> Self {

Whether the child has inherited the parent's styles.

# Inherited

The placed text will inherit the styles from its parent (the place element).
So `explanation` will be underlined.

```typ
#underline[
  Some text #place(float: true, bottom + right)[explanation].
]
```

# Not Inherited

The footnote entry won't inherit the styles from it's parent (the footnote).
So `explanation` won't be underlined, unless other styles apply.

```typ
#underline[
  Some text #footnote[explanation].
]
```
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Inherit {


## layout/grid/mod.rs

Arranges content in a grid.

The grid element allows you to arrange content in a grid. You can define the
number of rows and columns, as well as the size of the gutters between them.
There are multiple sizing modes for columns and rows that can be used to
create complex layouts.

While the grid and table elements work very similarly, they are intended for
different use cases and carry different semantics. The grid element is
intended for presentational and layout purposes, while the @table element is
intended for, in broad terms, presenting multiple related data points. Set
and show rules on one of these elements do not affect the other. Refer to
the @grid:accessibility[Accessibility Section] to learn how grids and tables
are presented to users of Assistive Technology (AT) like screen readers.

= #short-or-long[Track Size][Sizing the tracks] <track-size>
A grid's sizing is determined by the track sizes specified in the arguments.
There are multiple sizing parameters: @grid.columns[`columns`],
@grid.rows[`rows`] and @grid.gutter[`gutter`]. Because each of the sizing
parameters accepts the same values, we will explain them just once, here.
Each sizing argument accepts an array of individual track sizes. A track
size is either:

- `{auto}`: The track will be sized to fit its contents. It will be at most
  as large as the remaining space. If there is more than one `{auto}` track
  width, and together they claim more than the available space, the `{auto}`
  tracks will fairly distribute the available space among themselves.

- A fixed or relative length (e.g. `{10pt}` or `{20% - 1cm}`): The track
  will be exactly of this size.

- A fractional length (e.g. `{1fr}`): Once all other tracks have been sized,
  the remaining space will be divided among the fractional tracks according
  to their fractions. For example, if there are two fractional tracks, each
  with a fraction of `{1fr}`, they will each take up half of the remaining
  space.

To specify a single track, the array can be omitted in favor of a single
value. To specify multiple `{auto}` tracks, enter the number of tracks
instead of an array. For example, `columns:` `{3}` is equivalent to
`columns:` `{(auto, auto, auto)}`.

= Examples <examples>
The example below demonstrates the different track sizing options. It also
shows how you can use @grid.cell to make an individual cell span two grid
tracks.

```example
// We use `rect` to emphasize the
// area of cells.
#set rect(
  inset: 8pt,
  fill: rgb("e4e5ea"),
  width: 100%,
)

#grid(
  columns: (60pt, 1fr, 2fr),
  rows: (auto, 60pt),
  gutter: 3pt,
  rect[Fixed width, auto height],
  rect[1/3 of the remains],
  rect[2/3 of the remains],
  rect(height: 100%)[Fixed height],
  grid.cell(
    colspan: 2,
    image("tiger.jpg", width: 100%),
  ),
)
```

You can also @arguments:spreading[spread] an array of strings or content
into a grid to populate its cells.

```example
#grid(
  columns: 5,
  gutter: 5pt,
  ..range(25).map(str)
)
```

= #short-or-long[Styling][Styling the grid] <styling>
The grid and table elements work similarly. For a hands-on explanation,
refer to the @guides:tables:fills[Table Guide]; for a quick overview,
continue reading.

The grid's appearance can be customized through different parameters. These
are the most important ones:

- @grid.align[`align`] to change how cells are aligned
- @grid.inset[`inset`] to optionally add internal padding to cells
- @grid.fill[`fill`] to give cells a background
- @grid.stroke[`stroke`] to optionally enable grid lines with a certain
  stroke

To meet different needs, there are various ways to set them.

If you need to override the above options for individual cells, you can use
the @grid.cell element. Likewise, you can override individual grid lines
with the @grid.hline and @grid.vline elements.

To configure an overall style for a grid, you may instead specify the option
in any of the following fashions:

- As a single value that applies to all cells.
- As an array of values corresponding to each column. The array will be
  cycled if there are more columns than the array has items.
- As a function in the form of `(x, y) => value`. It receives the cell's
  column and row indices (both starting from zero) and should return the
  value to apply to that cell.

```example
#grid(
  columns: 5,

  // By a single value
  align: center,
  // By a single but more complicated value
  inset: (x: 2pt, y: 3pt),
  // By an array of values (cycling)
  fill: (rgb("#239dad50"), none),
  // By a function that returns a value
  stroke: (x, y) => if calc.rem(x + y, 3) == 0 { 0.5pt },

  ..range(5 * 3).map(n => numbering("A", n + 1))
)
```

On top of that, you may @reference:styling[apply styling rules] to @grid and
@grid.cell. Especially, the @grid.cell.x[`x`] and @grid.cell.y[`y`] fields
of `grid.cell` can be used in a @function.where[`where`] selector, making it
possible to style cells at specific columns or rows, or individual
positions.

== Stroke styling precedence <stroke-styling-precedence>
As explained above, there are three ways to set the stroke of a grid cell:
through @grid.cell.stroke[`{grid.cell}`'s `stroke` field], by using
@grid.hline[`{grid.hline}`] and @grid.vline[`{grid.vline}`], or by setting
the @grid.stroke[`{grid}`'s `stroke` field]. When multiple of these settings
are present and conflict, the `hline` and `vline` settings take the highest
precedence, followed by the `cell` settings, and finally the `grid`
settings.

Furthermore, strokes of a repeated grid header or footer will take
precedence over regular cell strokes.

= Accessibility <accessibility>
Grids do not carry any special semantics. Assistive Technology (AT) does not
offer the ability to navigate two-dimensionally by cell in grids. If you
want to present tabular data, use the @table element instead.

AT will read the grid cells in their semantic order. Usually, this is the
order in which you passed them to the grid. However, if you manually
positioned them using @grid.cell.x[`grid.cell`'s `x` and `y` arguments],
cells will be read row by row, from left to right (in left-to-right
documents). A cell will be read when its position is first reached.
    #[elem(scope, Synthesize, Tagged)]
    pub struct GridElem {

The column sizes.

Either specify a track size array or provide an integer to create a grid
with that many `{auto}`-sized columns. Note that opposed to rows and
gutters, providing a single track size will only ever create a single
column.

See the @grid:track-size[track size section] above for more details.
    pub columns: TrackSizings,

The row sizes.

If there are more cells than fit the defined rows, the last row is
repeated until there are no more cells.

See the @grid:track-size[track size section] above for more details.
    pub rows: TrackSizings,

The gaps between rows and columns. This is a shorthand to set
@grid.column-gutter[`column-gutter`] and @grid.row-gutter[`row-gutter`]
to the same value.

If there are more gutters than defined sizes, the last gutter is
repeated.

See the @grid:track-size[track size section] above for more details.
    #[external]
    pub gutter: TrackSizings,

The gaps between columns.
    #[parse(
    let gutter = args.named("gutter")?;
    args.named("column-gutter")?.or_else(|| gutter.clone())
    )]
    pub column_gutter: TrackSizings,

The gaps between rows.
    #[parse(args.named("row-gutter")?.or_else(|| gutter.clone()))]
    pub row_gutter: TrackSizings,

How much to pad the cells' content.

To specify a uniform inset for all cells, you can use a single length
for all sides, or a dictionary of lengths for individual sides. See the
@box.inset[box's documentation] for more details.

To specify varying inset for different cells, you can:
- use a single inset for all cells
- use an array of insets corresponding to each column
- use a function that maps a cell's position to its inset

See the @grid:styling[styling section] above for more details.

In addition, you can find an example at the @table.inset parameter.
    #[fold]
    pub inset: Celled<Sides<Option<Rel<Length>>>>,

How to align the cells' content.

If set to `{auto}`, the outer alignment is used.

You can specify the alignment in any of the following fashions:
- use a single alignment for all cells
- use an array of alignments corresponding to each column
- use a function that maps a cell's position to its alignment

See the @grid:styling[styling section] above for details.

In addition, you can find an example at the @table.align parameter.
    pub align: Celled<Smart<Alignment>>,

How to fill the cells.

This can be:
- a single color for all cells
- an array of colors corresponding to each column
- a function that maps a cell's position to its color

Most notably, arrays and functions are useful for creating striped
grids. See the @grid:styling[styling section] above for more details.

```example
#grid(
  fill: (x, y) =>
    if calc.even(x + y) { luma(230) }
    else { white },
  align: center + horizon,
  columns: 4,
  inset: 2pt,
  [X], [O], [X], [O],
  [O], [X], [O], [X],
  [X], [O], [X], [O],
  [O], [X], [O], [X],
)
```
    pub fill: Celled<Option<Paint>>,

How to @stroke[stroke] the cells.

Grids have no strokes by default, which can be changed by setting this
option to the desired stroke.

If it is necessary to place lines which can cross spacing between cells
produced by the @grid.gutter[`gutter`] option, or to override the stroke
between multiple specific cells, consider specifying one or more of
@grid.hline and @grid.vline alongside your grid cells.

To specify the same stroke for all cells, you can use a single
@stroke[stroke] for all sides, or a dictionary of @stroke[strokes] for
individual sides. See the @rect.stroke[rectangle's documentation] for
more details.

To specify varying strokes for different cells, you can:
- use a single stroke for all cells
- use an array of strokes corresponding to each column
- use a function that maps a cell's position to its stroke

See the @grid:styling[styling section] above for more details.

#example(
  title: "Passing a function to set a stroke based on position",
  ```
  #set page(width: 420pt)
  #set text(number-type: "old-style")
  #show grid.cell.where(y: 0): set text(size: 1.3em)

  #grid(
    columns: (1fr, 2fr, 2fr),
    row-gutter: 1.5em,
    inset: (left: 0.5em),
    stroke: (x, y) => if x > 0 { (left: 0.5pt + gray) },
    align: horizon,

    [Winter \ 2007 \ Season],
    [Aaron Copland \ *The Tender Land* \ January 2007],
    [Eric Satie \ *Gymnopedie 1, 2* \ February 2007],

    [],
    [Jan 12 \ *Middlebury College \ Center for the Arts* \ 20:00],
    [Feb 2 \ *Johnson State College Dibden Center for the Arts* \ 19:30],

    [],
    [Skip a week \ #text(0.8em)[_Prepare your exams!_]],
    [Feb 9 \ *Castleton State College \ Fine Arts Center* \ 19:30],

    [],
    [Jan 26, 27 \ *Lyndon State College Alexander Twilight Theater* \ 20:00],
    [
      Feb 17 --- #smallcaps[Anniversary] \
      *Middlebury College \ Center for the Arts* \
      19:00 #text(0.7em)[(for a special guest)]
    ],
  )
  ```
)

#example(
  title: "Folding the stroke dictionary",
  ```
  #set page(height: 13em, width: 26em)

  #let cv(..jobs) = grid(
    columns: 2,
    inset: 5pt,
    stroke: (x, y) => if x == 0 and y > 0 {
      (right: (
        paint: luma(180),
        thickness: 1.5pt,
        dash: "dotted",
      ))
    },
    grid.header(grid.cell(colspan: 2)[
      *Professional Experience*
      #box(width: 1fr, line(length: 100%, stroke: luma(180)))
    ]),
    ..{
      let last = none
      for job in jobs.pos() {
        (
          if job.year != last [*#job.year*],
          [
            *#job.company* - #job.role _(#job.timeframe)_ \
            #job.details
          ]
        )
        last = job.year
      }
    }
  )

  #cv(
    (
      year: 2012,
      company: [Pear Seed & Co.],
      role: [Lead Engineer],
      timeframe: [Jul - Dec],
      details: [
        - Raised engineers from 3x to 10x
        - Did a great job
      ],
    ),
    (
      year: 2012,
      company: [Mega Corp.],
      role: [VP of Sales],
      timeframe: [Mar - Jun],
      details: [- Closed tons of customers],
    ),
    (
      year: 2013,
      company: [Tiny Co.],
      role: [CEO],
      timeframe: [Jan - Dec],
      details: [- Delivered 4x more shareholder value],
    ),
    (
      year: 2014,
      company: [Glorbocorp Ltd],
      role: [CTO],
      timeframe: [Jan - Mar],
      details: [- Drove containerization forward],
    ),
  )
  ```
)
    #[fold]
    pub stroke: Celled<Sides<Option<Option<Arc<Stroke>>>>>,

The contents of the grid cells, plus any extra grid lines specified with
the @grid.hline and @grid.vline elements.

The cells are populated in row-major order.
    #[variadic]
    pub children: Vec<GridChild>,

    #[scope]
    #[elem]
    #[elem]
    #[elem]
    #[elem]
    #[elem]
Track sizing definitions.
    #[derive(Debug, Default, Clone, Eq, PartialEq, Hash)]
    pub struct TrackSizings(pub SmallVec<[Sizing; 4]>);

Any child of a grid element.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum GridChild {

A grid item, which is the basic unit of grid specification.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum GridItem {

A repeatable grid header.

If `repeat` is set to `true`, the header will be repeated across pages. For
an example, refer to the @table.header element and the @grid.stroke
parameter.
    #[elem(name = "header", title = "Grid Header")]
    pub struct GridHeader {

Whether this header should be repeated across pages.
    #[default(true)]
    pub repeat: bool,

The level of the header. Must not be zero.

This allows repeating multiple headers at once. Headers with different
levels can repeat together, as long as they have ascending levels.

Notably, when a header with a lower level starts repeating, all higher
or equal level headers stop repeating (they are "replaced" by the new
header).
    #[default(NonZeroU32::ONE)]
    pub level: NonZeroU32,

The cells and lines within the header.
    #[variadic]
    pub children: Vec<GridItem>,

A repeatable grid footer.

Just like the @grid.header element, the footer can repeat itself on every
page of the grid.

No other grid cells may be placed after the footer.
    #[elem(name = "footer", title = "Grid Footer")]
    pub struct GridFooter {

Whether this footer should be repeated across pages.
    #[default(true)]
    pub repeat: bool,

The cells and lines within the footer.
    #[variadic]
    pub children: Vec<GridItem>,

A horizontal line in the grid.

Overrides any per-cell stroke, including stroke specified through the grid's
`stroke` field. Can cross spacing between cells created through the grid's
`column-gutter` option.

An example for this function can be found at the @table.hline element.
    #[elem(name = "hline", title = "Grid Horizontal Line")]
    pub struct GridHLine {

The row above which the horizontal line is placed (zero-indexed). If the
`position` field is set to `{bottom}`, the line is placed below the row
with the given index instead (see @grid.hline.position for details).

Specifying `{auto}` causes the line to be placed at the row below the
last automatically positioned cell (that is, cell without coordinate
overrides) before the line among the grid's children. If there is no
such cell before the line, it is placed at the top of the grid (row 0).
Note that specifying for this option exactly the total amount of rows in
the grid causes this horizontal line to override the bottom border of
the grid, while a value of 0 overrides the top border.
    pub y: Smart<usize>,

The column at which the horizontal line starts (zero-indexed,
inclusive).
    pub start: usize,

The column before which the horizontal line ends (zero-indexed,
exclusive). Therefore, the horizontal line will be drawn up to and
across column `end - 1`.

A value equal to `{none}` or to the amount of columns causes it to
extend all the way towards the end of the grid.
    pub end: Option<NonZeroUsize>,

The line's stroke.

Specifying `{none}` removes any lines previously placed across this
line's range, including hlines or per-cell stroke below it.
    #[fold]
    #[default(Some(Arc::new(Stroke::default())))]
    pub stroke: Option<Arc<Stroke>>,

The position at which the line is placed, given its row (`y`) - either
`{top}` to draw above it or `{bottom}` to draw below it.

This setting is only relevant when row gutter is enabled (and shouldn't
be used otherwise - prefer just increasing the `y` field by one
instead), since then the position below a row becomes different from the
position above the next row due to the spacing between both.
    #[default(OuterVAlignment::Top)]
    pub position: OuterVAlignment,

A vertical line in the grid.

Overrides any per-cell stroke, including stroke specified through the grid's
`stroke` field. Can cross spacing between cells created through the grid's
`row-gutter` option.
    #[elem(name = "vline", title = "Grid Vertical Line")]
    pub struct GridVLine {

The column before which the vertical line is placed (zero-indexed). If
the `position` field is set to `{end}`, the line is placed after the
column with the given index instead (see @grid.vline.position for
details).

Specifying `{auto}` causes the line to be placed at the column after the
last automatically positioned cell (that is, cell without coordinate
overrides) before the line among the grid's children. If there is no
such cell before the line, it is placed before the grid's first column
(column 0). Note that specifying for this option exactly the total
amount of columns in the grid causes this vertical line to override the
end border of the grid (right in LTR, left in RTL), while a value of 0
overrides the start border (left in LTR, right in RTL).
    pub x: Smart<usize>,

The row at which the vertical line starts (zero-indexed, inclusive).
    pub start: usize,

The row on top of which the vertical line ends (zero-indexed,
exclusive). Therefore, the vertical line will be drawn up to and across
row `end - 1`.

A value equal to `{none}` or to the amount of rows causes it to extend
all the way towards the bottom of the grid.
    pub end: Option<NonZeroUsize>,

The line's stroke.

Specifying `{none}` removes any lines previously placed across this
line's range, including vlines or per-cell stroke below it.
    #[fold]
    #[default(Some(Arc::new(Stroke::default())))]
    pub stroke: Option<Arc<Stroke>>,

The position at which the line is placed, given its column (`x`) --
either `{start}` to draw before it or `{end}` to draw after it.

The values `{left}` and `{right}` are also accepted, but discouraged as
they cause your grid to be inconsistent between left-to-right and
right-to-left documents.

This setting is only relevant when column gutter is enabled (and
shouldn't be used otherwise -- prefer just increasing the `x` field by
one instead), since then the position after a column becomes different
from the position before the next column due to the spacing between
both.
    #[default(OuterHAlignment::Start)]
    pub position: OuterHAlignment,

A cell in the grid. You can use this function in the argument list of a grid
to override grid style properties for an individual cell or manually
positioning it within the grid. You can also use this function in show rules
to apply certain styles to multiple cells at once.

For example, you can override the position and stroke for a single cell:

```example
>>> #set page(width: auto)
>>> #set text(15pt, font: "Noto Sans Symbols 2", bottom-edge: -.2em)
<<< #set text(15pt, font: "Noto Sans Symbols 2")
#show regex("[♚-♟︎]"): set text(fill: rgb("21212A"))
#show regex("[♔-♙]"): set text(fill: rgb("111015"))

#grid(
  fill: (x, y) => rgb(
    if calc.odd(x + y) { "7F8396" }
    else { "EFF0F3" }
  ),
  columns: (1em,) * 8,
  rows: 1em,
  align: center + horizon,

  [♖], [♘], [♗], [♕], [♔], [♗], [♘], [♖],
  [♙], [♙], [♙], [♙], [],  [♙], [♙], [♙],
  grid.cell(
    x: 4, y: 3,
    stroke: blue.transparentize(60%)
  )[♙],

  ..(grid.cell(y: 6)[♟],) * 8,
  ..([♜], [♞], [♝], [♛], [♚], [♝], [♞], [♜])
    .map(grid.cell.with(y: 7)),
)
```

You may also apply a show rule on `grid.cell` to style all cells at once,
which allows you, for example, to apply styles based on a cell's position.
Refer to the examples of the @table.cell element to learn more about this.
    #[elem(name = "cell", title = "Grid Cell")]
    pub struct GridCell {

The cell's body.
    #[required]
    pub body: Content,

The cell's column (zero-indexed). This field may be used in show rules
to style a cell depending on its column.

You may override this field to pick in which column the cell must be
placed. If no row (`y`) is chosen, the cell will be placed in the first
row (starting at row 0) with that column available (or a new row if
none). If both `x` and `y` are chosen, however, the cell will be placed
in that exact position. An error is raised if that position is not
available (thus, it is usually wise to specify cells with a custom
position before cells with automatic positions).

```example
#let circ(c) = circle(
  fill: c,
  width: 5mm,
)

#grid(
  columns: 4,
  rows: 7mm,
  stroke: .5pt + blue,
  align: center + horizon,
  inset: 1mm,

  grid.cell(x: 2, y: 2, circ(aqua)),
  circ(yellow),
  grid.cell(x: 3, circ(green)),
  circ(black),
)
```
    pub x: Smart<usize>,

The cell's row (zero-indexed). This field may be used in show rules to
style a cell depending on its row.

You may override this field to pick in which row the cell must be
placed. If no column (`x`) is chosen, the cell will be placed in the
first column (starting at column 0) available in the chosen row. If all
columns in the chosen row are already occupied, an error is raised.

```example
#let tri(c) = polygon.regular(
  fill: c,
  size: 5mm,
  vertices: 3,
)

#grid(
  columns: 2,
  stroke: blue,
  inset: 1mm,

  tri(black),
  grid.cell(y: 1, tri(teal)),
  grid.cell(y: 1, tri(red)),
  grid.cell(y: 2, tri(orange))
)
```
    pub y: Smart<usize>,

The amount of columns spanned by this cell.
    #[default(NonZeroUsize::ONE)]
    pub colspan: NonZeroUsize,

The amount of rows spanned by this cell.
    #[default(NonZeroUsize::ONE)]
    pub rowspan: NonZeroUsize,

The cell's @grid.inset[inset] override.
    pub inset: Smart<Sides<Option<Rel<Length>>>>,

The cell's @grid.align[alignment] override.
    pub align: Smart<Alignment>,

The cell's @grid.fill[fill] override.
    pub fill: Smart<Option<Paint>>,

The cell's @grid.stroke[stroke] override.
    #[fold]
    pub stroke: Sides<Option<Option<Arc<Stroke>>>>,

Whether rows spanned by this cell can be placed in different pages. When
equal to `{auto}`, a cell spanning only fixed-size rows is unbreakable,
while a cell spanning at least one `{auto}`-sized row is breakable.
    pub breakable: Smart<bool>,

A value that can be configured per cell.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum Celled<T> {

A bare value, the same for all cells.
    Value(T),

A closure mapping from cell coordinates to a value.
    Func(Func),

An array of values corresponding to each column. The array will be
cycled if there are more columns than the array has items.
    Array(Vec<T>),

Resolve the value based on the cell position.
    pub fn resolve(

The result of resolving a Celled's value according to styles.
Holds resolved values which depend on each grid cell's position.
When it is a closure, however, it is only resolved when the closure is
called.
    #[derive(Default, Clone)]
    pub struct ResolvedCelled<T: Resolve>(Celled<T::Output>);

Resolve the value based on the cell position.
    pub fn resolve(


## layout/grid/resolve.rs

Convert a grid to a cell grid.
    #[typst_macros::time(span = elem.span())]
    pub fn grid_to_cellgrid(

Convert a table to a cell grid.
    #[typst_macros::time(span = elem.span())]
    pub fn table_to_cellgrid(

Represents an explicit grid line (horizontal or vertical) specified by the
user.
    #[derive(Debug, Eq, PartialEq, Hash)]
    pub struct Line {

The index of the track after this line. This will be the index of the
row a horizontal line is above of, or of the column right after a
vertical line.

Must be within `0..=tracks.len()` (where `tracks` is either `grid.cols`
or `grid.rows`, ignoring gutter tracks, as appropriate).
    pub index: usize,

The index of the track at which this line starts being drawn.
This is the first column a horizontal line appears in, or the first row
a vertical line appears in.

Must be within `0..tracks.len()` minus gutter tracks.
    pub start: usize,

The index after the last track through which the line is drawn.
Thus, the line is drawn through tracks `start..end` (note that `end` is
exclusive).

Must be within `1..=tracks.len()` minus gutter tracks.
`None` indicates the line should go all the way to the end.
    pub end: Option<NonZeroUsize>,

The line's stroke. This is `None` when the line is explicitly used to
override a previously specified line.
    pub stroke: Option<Arc<Stroke<Abs>>>,

The line's position in relation to the track with its index.
    pub position: LinePosition,

A repeatable grid header. Starts at the first row.
    #[derive(Debug, Eq, PartialEq, Hash)]
    pub struct Header {

The range of rows included in this header.
    pub range: Range<usize>,

The header's level.

Higher level headers repeat together with lower level headers. If a
lower level header stops repeating, all higher level headers do as
well.
    pub level: NonZeroU32,

Whether this header cannot be repeated nor should have orphan
prevention because it would be about to cease repetition, either
because it is followed by headers of conflicting levels, or because
it is at the end of the table (possibly followed by some footers at the
end).
    pub short_lived: bool,

A repeatable grid footer. Stops at the last row.
    #[derive(Debug, Eq, PartialEq, Hash)]
    pub struct Footer {

The first row included in this footer.
    pub start: usize,

The index after the last row included in this footer.
    pub end: usize,

The footer's level.

Used similarly to header level.
    pub level: u32,

The footer's range of included rows.
    #[inline]
    pub fn range(&self) -> Range<usize> {

A possibly repeatable grid child (header or footer).

It still exists even when not repeatable, but must not have additional
considerations by grid layout, other than for consistency (such as making
a certain group of rows unbreakable).
    #[derive(Debug, Eq, PartialEq, Hash)]
    pub struct Repeatable<T> {

Whether the user requested the child to repeat.
    pub repeated: bool,

Returns `Some` if the value is repeated, `None` otherwise.
    #[inline]
    pub fn as_repeated(&self) -> Option<&T> {

Used for cell-like elements which are aware of their final properties in
the table, and may have property overrides.
    pub trait ResolvableCell {

Resolves the cell's fields, given its coordinates and default grid-wide
fill, align, inset and stroke properties, plus the expected value of
the `breakable` field.
Returns a final Cell.
    #[allow(clippy::too_many_arguments)]
    fn resolve_cell(

Returns this cell's column override.
    fn x(&self, styles: StyleChain) -> Smart<usize>;

Returns this cell's row override.
    fn y(&self, styles: StyleChain) -> Smart<usize>;

The amount of columns spanned by this cell.
    fn colspan(&self, styles: StyleChain) -> NonZeroUsize;

The amount of rows spanned by this cell.
    fn rowspan(&self, styles: StyleChain) -> NonZeroUsize;

The cell's span, for errors.
    fn span(&self) -> Span;

A grid item, possibly affected by automatic cell positioning. Can be either
a line or a cell.
    pub enum ResolvableGridItem<T: ResolvableCell> {

A horizontal line in the grid.
    HLine {

The row above which the horizontal line is drawn.
    y: Smart<usize>,

The span of the corresponding line element.
    span: Span,

The line's position. "before" here means on top of row `y`, while
"after" means below it.
    position: LinePosition,

A vertical line in the grid.
    VLine {

The column before which the vertical line is drawn.
    x: Smart<usize>,

The span of the corresponding line element.
    span: Span,

The line's position. "before" here means to the left of column `x`,
while "after" means to its right (both considering LTR).
    position: LinePosition,

A cell in the grid.
    Cell(T),

Represents a cell in CellGrid, to be laid out by GridLayouter.
    #[derive(Debug, PartialEq, Hash)]
    pub struct Cell {

The cell's body.
    pub body: Content,

The cell's fill.
    pub fill: Option<Paint>,

The amount of columns spanned by the cell.
    pub colspan: NonZeroUsize,

The amount of rows spanned by the cell.
    pub rowspan: NonZeroUsize,

The cell's stroke.

We use an Arc to avoid unnecessary space usage when all sides are the
same, or when the strokes come from a common source.
    pub stroke: Sides<Option<Arc<Stroke<Abs>>>>,

Which stroke sides were explicitly overridden by the cell, over the
grid's global stroke setting.

This is used to define whether or not this cell's stroke sides should
have priority over adjacent cells' stroke sides, if those don't
override their own stroke properties (and thus have less priority when
defining with which stroke to draw grid lines around this cell).
    pub stroke_overridden: Sides<bool>,

Whether rows spanned by this cell can be placed in different pages.
By default, a cell spanning only fixed-size rows is unbreakable, while
a cell spanning at least one `auto`-sized row is breakable.
    pub breakable: bool,

Create a simple cell given its body.
    pub fn new(body: Content) -> Self {

Indicates whether the line should be drawn before or after the track with
its index. This is mostly only relevant when gutter is used, since, then,
the position after a track is not the same as before the next
non-gutter track.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum LinePosition {

The line should be drawn before its track (e.g. hline on top of a row).
    Before,

The line should be drawn after its track (e.g. hline below a row).
    After,

A grid entry.
    #[derive(Debug, PartialEq, Hash)]
    pub enum Entry {

An entry which holds a cell.
    Cell(Cell),

An entry which is merged with another cell.
    Merged {

The index of the cell this entry is merged with.
    parent: usize,

Obtains the cell inside this entry, if this is not a merged cell.
    pub fn as_cell(&self) -> Option<&Cell> {

Any grid child, which can be either a header or an item.
    pub enum ResolvableGridChild<T: ResolvableCell, I> {

A grid of cells, including the columns, rows, and cell data.
    #[derive(Debug, PartialEq, Hash)]
    pub struct CellGrid {

The grid cells.
    pub entries: Vec<Entry>,

The column tracks including gutter tracks.
    pub cols: Vec<Sizing>,

The row tracks including gutter tracks.
    pub rows: Vec<Sizing>,

The vertical lines before each column, or on the end border.
Gutter columns are not included.
Contains up to 'cols_without_gutter.len() + 1' vectors of lines.
    pub vlines: Vec<Vec<Line>>,

The horizontal lines on top of each row, or on the bottom border.
Gutter rows are not included.
Contains up to 'rows_without_gutter.len() + 1' vectors of lines.
    pub hlines: Vec<Vec<Line>>,

The repeatable headers of this grid.
    pub headers: Vec<Repeatable<Header>>,

The repeatable footer of this grid.
    pub footer: Option<Repeatable<Footer>>,

Whether this grid has gutters.
    pub has_gutter: bool,

Generates the cell grid, given the tracks and cells.
    pub fn new(

Generates the cell grid, given the tracks and resolved entries.
    pub fn new_internal(

Get the grid entry in column `x` and row `y`.

Returns `None` if it's a gutter cell.
    #[track_caller]
    pub fn entry(&self, x: usize, y: usize) -> Option<&Entry> {

Get the content of the cell in column `x` and row `y`.

Returns `None` if it's a gutter cell or merged position.
    #[track_caller]
    pub fn cell(&self, x: usize, y: usize) -> Option<&Cell> {

Returns the position of the parent cell of the grid entry at the given
position. It is guaranteed to have a non-gutter, non-merged cell at
the returned position, due to how the grid is built.
- If the entry at the given position is a cell, returns the given
  position.
- If it is a merged cell, returns the parent cell's position.
- If it is a gutter cell, returns None.
    #[track_caller]
    pub fn parent_cell_position(&self, x: usize, y: usize) -> Option<Axes<usize>> {

Returns the position of the actual parent cell of a merged position,
even if the given position is gutter, in which case we return the
parent of the nearest adjacent content cell which could possibly span
the given gutter position. If the given position is not a gutter cell,
then this function will return the same as `parent_cell_position` would.
If the given position is a gutter cell, but no cell spans it, returns
`None`.

This is useful for lines. A line needs to check if a cell next to it
has a stroke override - even at a gutter position there could be a
stroke override, since a cell could be merged with two cells at both
ends of the gutter cell (e.g. to its left and to its right), and thus
that cell would impose a stroke under the gutter. This function allows
getting the position of that cell (which spans the given gutter
position, if it is gutter), if it exists; otherwise returns None (it's
gutter and no cell spans it).
    #[track_caller]
    pub fn effective_parent_cell_position(

Checks if the track with the given index is gutter.
Does not check if the index is a valid track.
    #[inline]
    pub fn is_gutter_track(&self, index: usize) -> bool {

Returns the effective colspan of a cell, considering the gutters it
might span if the grid has gutters.
    #[inline]
    pub fn effective_colspan_of_cell(&self, cell: &Cell) -> usize {

Returns the effective rowspan of a cell, considering the gutters it
might span if the grid has gutters.
    #[inline]
    pub fn effective_rowspan_of_cell(&self, cell: &Cell) -> usize {

Resolves and positions all cells in the grid before creating it.
Allows them to keep track of their final properties and positions
and adjust their fields accordingly.
Cells must implement Clone as they will be owned. Additionally, they
must implement Default in order to fill positions in the grid which
weren't explicitly specified by the user with empty cells.
    #[allow(clippy::too_many_arguments)]
    pub fn resolve_cellgrid<'a, T, C, I>(

The range of rows of cells inside this grid row group. The
first and last rows are guaranteed to have cells (an exception
is made when there is gutter, in which case the group range may
be expanded to include an additional gutter row when there is a
repeatable header or footer). This is `None` until the first
cell of the row group is placed, then it is continually adjusted
to fit the cells inside the row group.

This stays as `None` for fully empty headers and footers.
    range: Option<Range<usize>>,

Whether this header or footer may repeat.
    repeat: bool,

Level of this header or footer.
    repeatable_level: NonZeroU32,

Start of the range of indices of hlines at the top of the row group.
This is always the first index after the last hline before we started
building the row group - any upcoming hlines would appear at least at
this index.

These hlines were auto-positioned and appeared before any auto-pos
cells, so they will appear at the first possible row (above the
first row spanned by the row group).
    top_hlines_start: usize,

End of the range of indices of hlines at the top of the row group.

This starts as `None`, meaning that, if we stop the loop before we find
any auto-pos cells, all auto-pos hlines after the last hline (after the
index `top_hlines_start`) should be moved to the top of the row group.

It becomes `Some(index of last hline at the top)` when an auto-pos cell
is found, as auto-pos hlines after any auto-pos cells appear below
them, not at the top of the row group.
    top_hlines_end: Option<usize>,

Resolve a grid child, which can be a header, a footer (both of which
are row groups, and thus contain multiple grid items inside them), or
a grid item - a cell, an hline or a vline.

This process consists of placing the child and any sub-items into
appropriate positions in the resolved grid. This is mostly relevant for
items without fixed positions, such that they must be placed after the
previous one, perhaps skipping existing cells along the way.
    #[allow(clippy::too_many_arguments)]
    fn resolve_grid_child<T, I>(

Fixup phase (final step in cell grid generation):

1. Replace absent entries by resolved empty cells, producing a vector
   of `Entry` from `Option<Entry>`.

2. Add enough empty cells to the end of the grid such that it has at
   least the given amount of rows (must be a multiple of `columns`,
   and all rows before the last cell must have cells, empty or not,
   even if the user didn't specify those cells).

   That is necessary, for example, to ensure even unspecified cells
   can be affected by show rules and grid-wide styling.
    fn fixup_cells<T>(

Takes the list of pending lines and evaluates a final list of hlines
and vlines (in that order in the returned tuple), detecting invalid
line positions in the process.

For each line type (horizontal and vertical respectively), returns a
vector containing one inner vector for every group of lines with the
same index.

For example, an hline above the second row (y = 1) is inside the inner
vector at position 1 of the first vector (hlines) returned by this
function.
    #[allow(clippy::type_complexity)]
    fn collect_lines(

Generate the final headers and footers:

1. Convert gutter-ignorant to gutter-aware indices if necessary;
2. Expand the header downwards (or footer upwards) to also include
   an adjacent gutter row to be repeated alongside that header or
   footer, if there is gutter;
3. Wrap headers and footers in the correct [`Repeatable`] variant.
    #[allow(clippy::type_complexity)]
    fn finalize_headers_and_footers(

Resolves the cell's fields based on grid-wide properties.
    fn resolve_cell<T>(

Given the existing range of a row group (header or footer), tries to expand
it to fit the new cell placed inside it. If the newly-expanded row group
would conflict with existing cells or other row groups, an error is
returned. Otherwise, the new `start..end` range of rows in the row group is
returned.
    fn expand_row_group(

Check if a cell's fixed row would conflict with a header or footer.
    fn check_for_conflicting_cell_row(

Given a cell's requested x and y, the vector with the resolved cell
positions, the `auto_index` counter (determines the position of the next
`(auto, auto)` cell) and the amount of columns in the grid, returns the
final index of this cell in the vector of resolved cells.

The `first_available_row` parameter is used by headers and footers to
indicate the first empty row available. Any rows before those should
not be picked by cells with `auto` row positioning, since headers and
footers occupy entire rows, and may not conflict with cells outside them.
    #[allow(clippy::too_many_arguments)]
    fn resolve_cell_position(

Finds the first available position after the initial index in the resolved
grid of cells. Skips any non-absent positions (positions which already
have cells specified by the user) as well as any headers and footers.

When `skip_rows` is true, one row is skipped on each iteration, preserving
the column. That is used to find a position for a fixed column cell.
    #[inline]
    fn find_next_available_position(

Computes the `y` of the next available empty row, given the auto index as
an initial index for search, since we know that there are no empty rows
before automatically-positioned cells, as they are placed sequentially.
    fn find_next_empty_row(

Fully merged rows under the cell of latest auto index indicate rowspans
occupying all columns, so we skip the auto index until the shortest rowspan
ends, such that, in the resulting row, we will be able to place an
automatically positioned cell - and, in particular, hlines under it. The
idea is that an auto hline will be placed after the shortest such rowspan.
Otherwise, the hline would just be placed under the first row of those
rowspans and disappear (except at the presence of column gutter).
    fn skip_auto_index_through_fully_merged_rows(


## layout/hide.rs

Hides content without affecting layout.

The `hide` function allows you to hide content while the layout still "sees"
it. This is useful for creating blank space that is exactly as large as some
content.

= Example <example>
```example
Hello Jane \
#hide[Hello] Joe
```

= Redaction <redaction>
This function may also be useful for redacting content as its arguments are
neither present visually nor accessible to Assistive Technology. That said,
there can be _some_ traces of the hidden content (such as a bookmarked
heading in the PDF's Document Outline).

Note that, depending on the circumstances, it may be possible for content to
be reverse engineered based on its size in the layout. We thus do not
recommend using this function to hide highly sensitive information.
    #[elem(Tagged)]
    pub struct HideElem {

The content to hide.
    #[required]
    pub body: Content,

This style is set on the content contained in the `hide` element.
    #[internal]
    #[ghost]
    pub hidden: bool,


## layout/layout.rs

Provides access to the current outer container's (or page's, if none)
dimensions (width and height).

Accepts a function that receives a single parameter, which is a dictionary
with keys `width` and `height`, both of type @length. The function is
provided @reference:context[context], meaning you don't need to use it in
combination with the `context` keyword. This is why @measure can be called
in the example below.

```example
#let text = lorem(30)
#layout(size => [
  #let (height,) = measure(
    width: size.width,
    text,
  )
  This text is #height high with
  the current page width: \
  #text
])
```

Note that the `layout` function forces its contents into a
@block[block]-level container, so placement relative to the page or
pagebreaks are not possible within it.

If the `layout` call is placed inside a box with a width of `{800pt}` and a
height of `{400pt}`, then the specified function will be given the argument
`{(width: 800pt, height: 400pt)}`. If it is placed directly into the page,
it receives the page's dimensions minus its margins. This is mostly useful
in combination with @measure[measurement].

To retrieve the _remaining_ height of the page rather than its full size,
you can wrap your `layout` call in a `{block(height: 1fr)}`. This works
because the block automatically grows to fill the remaining space (see the
@fraction[fraction] documentation for more details).

```example
#set page(height: 150pt)

#lorem(20)

#block(height: 1fr, layout(size => [
  Remaining height: #size.height
]))
```

You can also use this function to resolve a @ratio to a fixed length. This
might come in handy if you're building your own layout abstractions.

```example
#layout(size => {
  let half = 50% * size.width
  [Half a page is #half wide.]
})
```

Note that the width or height provided by `layout` will be infinite if the
corresponding page dimension is set to `{auto}`.
    #[func]
    pub fn layout(

A function to call with the outer container's size. Its return value is
displayed in the document.

The container's size is given as a @dictionary[dictionary] with the keys
`width` and `height`, both of type @length.

This function is called once for each time the content returned by
`layout` appears in the document. This makes it possible to generate
content that depends on the dimensions of its container.
    func: Func,

Executes a `layout` call.
    #[elem(Locatable)]
    pub struct LayoutElem {

The function to call with the outer container's (or page's) size.
    #[required]
    pub func: Func,


## layout/length.rs

A size or distance, possibly expressed with contextual units.

Typst supports the following length units:

- Points: `{72pt}`
- Millimeters: `{254mm}`
- Centimeters: `{2.54cm}`
- Inches: `{1in}`
- Relative to font size: `{2.5em}`

You can multiply lengths with and divide them by integers and floats.

= Example <example>
```example
#rect(width: 20pt)
#rect(width: 2em)
#rect(width: 1in)

#(3em + 5pt).em \
#(20pt).em \
#(40em + 2pt).abs \
#(5em).abs
```

= Fields <fields>
- `abs`: A length with just the absolute component of the current length
  (that is, excluding the `em` component).
- `em`: The amount of `em` units in this length, as a @float[float].
    #[ty(scope, cast)]
    #[derive(Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Length {

The absolute part.
    pub abs: Abs,

The font-relative part.
    pub em: Em,

The zero length.
    pub const fn zero() -> Self {

Try to compute the absolute value of the length.
    pub fn try_abs(self) -> Option<Self> {

Try to divide two lengths.
    pub fn try_div(self, other: Self) -> Option<f64> {

Convert to an absolute length at the given font size.
    pub fn at(self, font_size: Abs) -> Abs {

Fails with an error if the length has a non-zero font-relative part.
    fn ensure_that_em_is_zero(&self, span: Span, unit: &str) -> SourceResult<()> {

    #[scope]
Converts this length to points.

Fails with an error if this length has non-zero `em` units (such as
`5em + 2pt` instead of just `2pt`). Use the `abs` field (such as in
`(5em + 2pt).abs.pt()`) to ignore the `em` component of the length (thus
converting only its absolute component).
    #[func(name = "pt", title = "Points")]
    pub fn to_pt(&self, span: Span) -> SourceResult<f64> {

Converts this length to millimeters.

Fails with an error if this length has non-zero `em` units. See the
@length.pt[`pt`] method for more details.
    #[func(name = "mm", title = "Millimeters")]
    pub fn to_mm(&self, span: Span) -> SourceResult<f64> {

Converts this length to centimeters.

Fails with an error if this length has non-zero `em` units. See the
@length.pt[`pt`] method for more details.
    #[func(name = "cm", title = "Centimeters")]
    pub fn to_cm(&self, span: Span) -> SourceResult<f64> {

Converts this length to inches.

Fails with an error if this length has non-zero `em` units. See the
@length.pt[`pt`] method for more details.
    #[func(name = "inches")]
    pub fn to_inches(&self, span: Span) -> SourceResult<f64> {

Resolve this length to an absolute length.

```example
#set text(size: 12pt)
#context [
  #(6pt).to-absolute() \
  #(6pt + 10em).to-absolute() \
  #(10em).to-absolute()
]

#set text(size: 6pt)
#context [
  #(6pt).to-absolute() \
  #(6pt + 10em).to-absolute() \
  #(10em).to-absolute()
]
```
    #[func]
    pub fn to_absolute(&self, context: Tracked<Context>) -> HintedStrResult<Length> {


## layout/measure.rs

Measures the layouted size of content.

The `measure` function lets you determine the layouted size of content. By
default an infinite space is assumed, so the measured dimensions may not
necessarily match the final dimensions of the content. If you want to
measure in the current layout dimensions, you can combine `measure` and
@layout.

= Example <example>
The same content can have a different size depending on the
@reference:context[context] that it is placed into. In the example below,
the `[#content]` is of course bigger when we increase the font size.

```example
#let content = [Hello!]
#content
#set text(14pt)
#content
```

For this reason, you can only measure when context is available.

```example
#let thing(body) = context {
  let size = measure(body)
  [Width of "#body" is #size.width]
}

#thing[Hey] \
#thing[Welcome]
```

The measure function returns a dictionary with the entries `width` and
`height`, both of type @length.
    #[func(contextual)]
    pub fn measure(

The width available to layout the content.

Setting this to `{auto}` indicates infinite available width.

Note that using the `width` and `height` parameters of this function is
different from measuring a sized @block containing the content. In the
following example, the former will get the dimensions of the inner
content instead of the dimensions of the block.

```example
#context measure(lorem(100), width: 400pt)

#context measure(block(lorem(100), width: 400pt))
```
    #[named]
    #[default(Smart::Auto)]
    width: Smart<Length>,

The height available to layout the content.

Setting this to `{auto}` indicates infinite available height.
    #[named]
    #[default(Smart::Auto)]
    height: Smart<Length>,

The content whose size to measure.
    content: Content,


## layout/mod.rs

Hook up all `layout` definitions.
    pub fn define(global: &mut Scope) {


## layout/pad.rs

Adds spacing around content.

The spacing can be specified for each side individually, or for all sides at
once by specifying a positional argument.

= Example <example>
```example
#set align(center)

#pad(x: 16pt, image("typing.jpg"))
_Typing speeds can be
 measured in words per minute._
```
    #[elem(title = "Padding")]
    pub struct PadElem {

The padding at the left side.
    #[parse(
    let all = args.named("rest")?.or(args.find()?);
    let x = args.named("x")?.or(all);
    let y = args.named("y")?.or(all);
    args.named("left")?.or(x)
    )]
    pub left: Rel<Length>,

The padding at the top side.
    #[parse(args.named("top")?.or(y))]
    pub top: Rel<Length>,

The padding at the right side.
    #[parse(args.named("right")?.or(x))]
    pub right: Rel<Length>,

The padding at the bottom side.
    #[parse(args.named("bottom")?.or(y))]
    pub bottom: Rel<Length>,

A shorthand to set `left` and `right` to the same value.
    #[external]
    pub x: Rel<Length>,

A shorthand to set `top` and `bottom` to the same value.
    #[external]
    pub y: Rel<Length>,

A shorthand to set all four sides to the same value.
    #[external]
    pub rest: Rel<Length>,

The content to pad at the sides.
    #[required]
    pub body: Content,


## layout/page.rs

Layouts its child onto one or multiple pages.

Although this function is primarily used in set rules to affect page
properties, it can also be used to explicitly render its argument onto a set
of pages of its own.

Pages can be set to use `{auto}` as their width or height. In this case, the
pages will grow to fit their content on the respective axis.

The @guides:page-setup[Guide for Page Setup] explains how to use this and
related functions to set up a document with many examples.

= Example <example>
```example
>>> #set page(margin: auto)
#set page("us-letter")

There you go, US friends!
```

= Accessibility <accessibility>
The contents of the page's header, footer, foreground, and background are
invisible to Assistive Technology (AT) like screen readers. Only the body of
the page is read by AT. Do not include vital information not included
elsewhere in the document in these areas.

= Styling <styling>
Note that the @page element cannot be targeted by show rules; writing
`{show page: ..}` has no effect. To repeat content on every page, you can
instead configure the @page.header[`header`], @page.footer[`footer`],
@page.background[`background`], and @page.foreground[`foreground`]
properties with a set rule.
    #[elem(Construct)]
    pub struct PageElem {

A standard paper size to set width and height.

This is just a shorthand for setting `width` and `height` and, as such,
cannot be retrieved in a context expression.
    #[external]
    #[default(Paper::A4)]
    pub paper: Paper,

The width of the final page, after any trims have been applied.

In professional printing setups, this may be smaller than the sheet size
fed into the printer.

See the @page.bleed[`bleed`] parameter for details on how to set a trim
or bleed area.

```example
#set page(
  width: 3cm,
  margin: (x: 0cm),
)

#for i in range(3) {
  box(square(width: 1cm))
}
```
    #[parse(
    let paper = args.named_or_find::<Paper>("paper")?;
    args.named("width")?
    .or_else(|| paper.map(|paper| Smart::Custom(paper.width().into())))
    )]
    #[default(Smart::Custom(Paper::A4.width().into()))]
    #[ghost]
    pub width: Smart<Length>,

The height of the final page area, after any trims have been applied.

If this is set to `{auto}`, page breaks can only be triggered manually
by inserting a @pagebreak[page break] or by adding another non-empty
page set rule. Most examples throughout this documentation use `{auto}`
for the height of the page to dynamically grow and shrink to fit their
content.
    #[parse(
    args.named("height")?
    .or_else(|| paper.map(|paper| Smart::Custom(paper.height().into())))
    )]
    #[default(Smart::Custom(Paper::A4.height().into()))]
    #[ghost]
    pub height: Smart<Length>,

Whether the page is flipped into landscape orientation.

```example
#set page(
  "us-business-card",
  flipped: true,
  fill: rgb("f2e5dd"),
)

#set align(bottom + end)
#text(14pt)[*Sam H. Richards*] \
_Procurement Manager_

#set text(10pt)
23 W 23rd Street \
New York, NY 10010 \
+1 (212) 555-0155
```
    #[default(false)]
    #[ghost]
    pub flipped: bool,

The page's margins.

- `{auto}`: The margins are set automatically to 2.5/21 times the
  smaller dimension of the page. This results in 2.5 cm margins for an
  A4 page.
- A single length: The same margin on all sides.
- A dictionary: With a dictionary, the margins can be set individually.
  The dictionary can contain the following keys in order of precedence:
  - `top`: The top margin.
  - `right`: The right margin.
  - `bottom`: The bottom margin.
  - `left`: The left margin.
  - `inside`: The margin at the inner side of the page (where the
    @page.binding[binding] is).
  - `outside`: The margin at the outer side of the page (opposite to the
    @page.binding[binding]).
  - `x`: The horizontal margins.
  - `y`: The vertical margins.
  - `rest`: The margins on all sides except those for which the
    dictionary explicitly sets a size.

All keys are optional; omitted keys will use their previously set value,
or the default margin if never set. In addition, the values for `left`
and `right` are mutually exclusive with the values for `inside` and
`outside`. The values should be relative lengths or `{auto}`.

```example
#set page(
 width: 3cm,
 height: 4cm,
 margin: (x: 8pt, y: 4pt),
)

#rect(
  width: 100%,
  height: 100%,
  fill: aqua,
)
```
    #[fold]
    #[ghost]
    pub margin: Smart<Margin<Smart<Rel<Length>>>>,

The page's bleed margin.

The bleed is the area of content that extends beyond the final trimmed
size of the page. It ensures that no unprinted edges appear in the final
product, even if minor trimming misalignments occur.

Accepted values:

- A single length: The same bleed on all sides.
- A dictionary: With a dictionary, the bleed margins can be set
  individually. The dictionary may include the following keys, listed in
  order of precedence:
  - `top`: The top bleed margin.
  - `right`: The right bleed margin.
  - `bottom`: The bottom bleed margin.
  - `left`: The left bleed margin.
  - `inside`: The bleed margin at the inner side of the page (where the
    @page.binding[binding] is).
  - `outside`: The bleed margin at the outer side of the page (opposite
    to the @page.binding[binding]).
  - `x`: The horizontal bleed margins.
  - `y`: The vertical bleed margins.
  - `rest`: The bleed margins on all sides except those for which the
    dictionary explicitly sets a size.

All keys are optional; omitted keys will use their previously set value,
or `{0pt}` if never set. In addition, the values for `left` and `right`
are mutually exclusive with the values for `inside` and `outside`. The
values should be relative lengths.

In PDF export, if the bleed is non-zero, a `TrimBox` is defined for the
page.

```example
#set page(
  width: 8cm,
  height: 5cm,
  margin: 1cm,
  // The bleed is not visible in the preview;
  // it exceeds beyond the page.
  bleed: 0.5cm,
  // Fills the entire bleed area, so there will
  // be no white strips after printing and trimming.
  background: rect(width: 100%, height: 100%, fill: aqua),
)

#rect(width: 100%, height: 100%, fill: white)
```
    #[ghost]
    pub bleed: Margin<Rel<Length>>,

On which side the pages will be bound.

- `{auto}`: Equivalent to `left` if the @text.dir[text direction] is
  left-to-right and `right` if it is right-to-left.
- `left`: Bound on the left side.
- `right`: Bound on the right side.

This affects the meaning of the `inside` and `outside` options for
margins.
    #[ghost]
    pub binding: Smart<Binding>,

How many columns the page has.

If you need to insert columns into a page or other container, you can
also use the @columns[`columns` function].

#example(
  single: true,
  ```
  #set page(columns: 2, height: 4.8cm)
  Climate change is one of the most
  pressing issues of our time, with
  the potential to devastate
  communities, ecosystems, and
  economies around the world. It's
  clear that we need to take urgent
  action to reduce our carbon
  emissions and mitigate the impacts
  of a rapidly changing climate.
  ```
)
    #[default(NonZeroUsize::ONE)]
    #[ghost]
    pub columns: NonZeroUsize,

The page's background fill.

Setting this to something non-transparent instructs the printer to color
the complete page. If you are considering larger production runs, it may
be more environmentally friendly and cost-effective to source pre-dyed
pages and not set this property.

When set to `{none}`, the background becomes transparent. Note that PDF
pages will still appear with a (usually white) background in viewers,
but they are actually transparent. (If you print them, no color is used
for the background.)

The default of `{auto}` results in `{none}` for PDF output, and
`{white}` for PNG and SVG.

```example
#set page(fill: rgb("444352"))
#set text(fill: rgb("fdfdfd"))
*Dark mode enabled.*
```
    #[ghost]
    pub fill: Smart<Option<Paint>>,

How to number the pages. You can refer to the Page Setup Guide for
@guides:page-setup:page-numbers[customizing page numbers].

Accepts a @numbering[numbering pattern or function] taking one or two
numbers:
+ The first number is the current page number.
+ The second number is the total number of pages. In a numbering
  pattern, the second number can be omitted. If a function is passed, it
  will receive one argument in the context of links or references, and
  two arguments when producing the visible page numbers.

These are logical numbers controlled by the page counter, and may thus
not match the physical numbers. Specifically, they are the
@counter.get[current] and the @counter.final[final] value of
`{counter(page)}`. See the @counter:page-counter[`counter`]
documentation for more details.

If an explicit @page.footer[`footer`] (or @page.header[`header`] for
@page.number-align[top-aligned] numbering) is given, the numbering is
ignored.

```example
#set page(
  height: 100pt,
  margin: (top: 16pt, bottom: 24pt),
  numbering: "1 / 1",
)

#lorem(48)
```
    #[ghost]
    pub numbering: Option<Numbering>,

A supplement for the pages.

For page references, this is added before the page number.

```example
#set page(numbering: "1.", supplement: [p.])

= Introduction <intro>
We are on #ref(<intro>, form: "page")!
```
    #[ghost]
    pub supplement: Smart<Option<Content>>,

The alignment of the page numbering.

If the vertical component is `top`, the numbering is placed into the
header and if it is `bottom`, it is placed in the footer. Horizon
alignment is forbidden. If an explicit matching `header` or `footer` is
given, the numbering is ignored.

```example
#set page(
  margin: (top: 16pt, bottom: 24pt),
  numbering: "1",
  number-align: right,
)

#lorem(30)
```
    #[default(SpecificAlignment::Both(HAlignment::Center, OuterVAlignment::Bottom))]
    #[ghost]
    pub number_align: SpecificAlignment<HAlignment, OuterVAlignment>,

The page's header. Fills the top margin of each page.

- Content: Shows the content as the header.
- `{auto}`: Shows the page number if a @page.numbering[`numbering`] is
  set and @page.number-align[`number-align`] is `top`.
- `{none}`: Suppresses the header.

```example
#set par(justify: true)
#set page(
  margin: (top: 32pt, bottom: 20pt),
  header: [
    #set text(8pt)
    #smallcaps[Typst Academy]
    #h(1fr) _Exercise Sheet 3_
  ],
)

#lorem(19)
```
    #[ghost]
    pub header: Smart<Option<Content>>,

The amount the header is raised into the top margin. Ratios are relative
to the height of the top margin.
    #[default(Ratio::new(0.3).into())]
    #[ghost]
    pub header_ascent: Rel<Length>,

The page's footer. Fills the bottom margin of each page.

- Content: Shows the content as the footer.
- `{auto}`: Shows the page number if a @page.numbering[`numbering`] is
  set and @page.number-align[`number-align`] is `bottom`.
- `{none}`: Suppresses the footer.

For just a page number, the `numbering` property typically suffices. If
you want to create a custom footer but still display the page number,
you can directly access the @counter[page counter].

```example
#set par(justify: true)
#set page(
  height: 100pt,
  margin: 20pt,
  footer: context [
    #set align(right)
    #set text(8pt)
    #counter(page).display(
      "1 of I",
      both: true,
    )
  ]
)

#lorem(48)
```
    #[ghost]
    pub footer: Smart<Option<Content>>,

The amount the footer is lowered into the bottom margin. Ratios are
relative to the height of the bottom margin.

```preview
#set page(
  height: 126pt,
  width: 240pt,
  margin: (top: 0pt, x: 20pt, bottom: 50pt),
  numbering: (..nums) => box(
    outset: (x: 50%),
    fill: orange.lighten(50%),
  )[6 / 8],
  footer-descent: 47%,
  foreground: place(bottom, {
    let arrow(height) = math.stretch(
      text(1.4em, sym.arrow.t.b),
      size: height,
    )
    set text(
      1.2em,
      purple.darken(10%),
      bottom-edge: "bounds",
      top-edge: "bounds",
    )
    set par(leading: 0.5em)
    import grid: cell
    context grid(
      align: center + horizon,
      columns: (37%, 10%, 6%, 47%),
      cell(rowspan: 2, align: right)[bottom\ margin],
      cell(rowspan: 2, align: left, arrow(page.margin.bottom)),
      arrow(page.margin.bottom * page.footer-descent.ratio),
      cell(align: left)[footer descent],
    )
  }),
)
#block(width: 100%, height: 100%, fill: green.lighten(75%), {
  set par(justify: true)
  set text(luma(25%))
  place(bottom, lorem(42))
})
```
    #[default(Ratio::new(0.3).into())]
    #[ghost]
    pub footer_descent: Rel<Length>,

Content in the page's background.

This content will be placed behind the page's body. It can be used to
place a background image or a watermark.

For convenience, @relative[relative lengths] are resolved against the
page size including the @page.bleed[page `bleed`] when used in
background content. For example, on a page that is `{100mm}` wide with a
`{5mm}` bleed, a width of `{100%}` is computed as `{5mm + 100mm + 5mm}`.

```example
#set page(background: rotate(24deg,
  text(18pt, fill: rgb("FFCBC4"))[
    *CONFIDENTIAL*
  ]
))

= Typst's secret plans
In the year 2023, we plan to take
over the world (of typesetting).
```
    #[ghost]
    pub background: Option<Content>,

Content in the page's foreground.

This content will overlay the page's body.

Relative lengths are resolved against the page size including
@page.bleed[`bleed`], following the same behavior as
@page.background[`background`].

```example
#set page(foreground: text(24pt)[🤓])

Reviewer 2 has marked our paper
"Weak Reject" because they did
not understand our approach...
```
    #[ghost]
    pub foreground: Option<Content>,

The contents of the page(s).

Multiple pages will be created if the content does not fit on a single
page. A new page with the page properties prior to the function
invocation will be created after the body has been typeset.
    #[external]
    #[required]
    pub body: Content,

A manual page break.

Must not be used inside any containers.

= Example <example>
```example
The next page contains
more details on compound theory.
#pagebreak()

== Compound Theory
In 1984, the first ...
```

Even without manual page breaks, content will be automatically paginated
based on the configured page size. You can set @page.height[the page height]
to `{auto}` to let the page grow dynamically until a manual page break
occurs.

Pagination tries to avoid single lines of text at the top or bottom of a
page (these are called _widows_ and _orphans_). You can adjust the
@text.costs parameter to disable this behavior.
    #[elem(title = "Page Break")]
    pub struct PagebreakElem {

If `{true}`, the page break is skipped if the current page is already
empty.
    #[default(false)]
    pub weak: bool,

If given, ensures that the next page will be an even/odd page, with an
empty page in between if necessary.

```example
#set page(height: 30pt)

First.
#pagebreak(to: "odd")
Third.
```
    pub to: Option<Parity>,

Whether this pagebreak designates an end boundary of a page run. This is
an even weaker version of pagebreak `weak` because it not only doesn't
force an empty page, but also doesn't force its initial styles onto a
staged empty page.
    #[internal]
    #[parse(None)]
    #[default(false)]
    pub boundary: bool,

Get the globally shared weak pagebreak element.
    pub fn shared_weak() -> &'static Content {

Get the globally shared boundary pagebreak element.
    pub fn shared_boundary() -> &'static Content {

Specification of the page's margins.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Margin<T: PartialEq> {

The margins for each side.
    pub sides: Sides<Option<T>>,

Whether to swap `left` and `right` to make them `inside` and `outside`
(when to swap depends on the binding).
    pub two_sided: Option<bool>,

Create an instance with four equal components.
    pub fn splat(value: Option<T>) -> Self {

Specification of the page's binding.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Binding {

Bound on the left, as customary in LTR languages.
    Left,

Bound on the right, as customary in RTL languages.
    Right,

Whether to swap left and right margin for the page with this number.
    pub fn swap(self, number: NonZeroUsize) -> bool {

A list of page ranges to be exported.
    #[derive(Debug, Clone, Hash)]
    pub struct PageRanges(Vec<PageRange>);

A range of pages to export.

The range is one-indexed. For example, `1..=3` indicates the first, second
and third pages should be exported.
    pub type PageRange = RangeInclusive<Option<NonZeroUsize>>;

Create new page ranges.
    pub fn new(ranges: Vec<PageRange>) -> Self {

Check if a page, given its number, should be included when exporting the
document while restricting the exported pages to these page ranges.
This is the one-indexed version of 'includes_page_index'.
    pub fn includes_page(&self, page: NonZeroUsize) -> bool {

Check if a page, given its index, should be included when exporting the
document while restricting the exported pages to these page ranges.
This is the zero-indexed version of 'includes_page'.
    pub fn includes_page_index(&self, page: usize) -> bool {

Whether something should be even or odd.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum Parity {

Next page will be an even page.
    Even,

Next page will be an odd page.
    Odd,

Whether the given number matches the parity.
    pub fn matches(self, number: usize) -> bool {

Specification of a paper.
    #[derive(Debug, Copy, Clone, Hash)]
    pub struct Paper {

The name of the paper.
    name: &'static str,

The width of the paper in millimeters.
    width: Scalar,

The height of the paper in millimeters.
    height: Scalar,

The width of the paper.
    pub fn width(self) -> Abs {

The height of the paper.
    pub fn height(self) -> Abs {

Defines paper constants and a paper parsing implementation.
    macro_rules! papers {

Predefined papers.

Each paper is parsable from its name in kebab-case.
    impl Paper {

A paper that is
    #[doc = stringify!($width)]
×
    #[doc = stringify!($height)]
millimeters in size.
    $name => Self::$var,


## layout/place.rs

Places content relatively to its parent container.

Placed content can be either overlaid (the default) or floating. Overlaid
content is aligned with the parent container according to the given
@place.alignment[`alignment`], and shown over any other content added so far
in the container. Floating content is placed at the top or bottom of the
container, displacing other content down or up respectively. In both cases,
the content position can be adjusted with @place.dx[`dx`] and
@place.dy[`dy`] offsets without affecting the layout.

The parent can be any container such as a @block, @box, @rect, etc. A top
level `place` call will place content directly in the text area of the
current page. This can be used for absolute positioning on the page: with a
`top + left` @place.alignment[`alignment`], the offsets `dx` and `dy` will
set the position of the element's top left corner relatively to the top left
corner of the text area. For absolute positioning on the full page including
margins, you can use `place` in @page.foreground or @page.background.

= Examples <examples>
```example
#set page(height: 120pt)
Hello, world!

#rect(
  width: 100%,
  height: 2cm,
  place(horizon + right, square()),
)

#place(
  top + left,
  dx: -5pt,
  square(size: 5pt, fill: red),
)
```

= #short-or-long[Effect On Other Elements][
  Effect on the position of other elements
] <effect-on-other-elements>
Overlaid elements don't take space in the flow of content, but a `place`
call inserts an invisible block-level element in the flow. This can affect
the layout by breaking the current paragraph. To avoid this, you can wrap
the `place` call in a @box when the call is made in the middle of a
paragraph. The alignment and offsets will then be relative to this zero-size
box. To make sure it doesn't interfere with spacing, the box should be
attached to a word using a word joiner.

For example, the following defines a function for attaching an annotation to
the following word:

```example
>>> #set page(height: 70pt)
#let annotate(..args) = {
  box(place(..args))
  sym.wj
  h(0pt, weak: true)
}

A placed #annotate(square(), dy: 2pt)
square in my text.
```

The zero-width weak spacing serves to discard spaces between the function
call and the next word.

= Accessibility <accessibility>
Assistive Technology (AT) will always read the placed element at the point
where it logically appears in the document, regardless of where this
function physically moved it. Put its markup where it would make the most
sense in the reading order.
    #[elem(scope, Unqueriable, Locatable, Tagged)]
    pub struct PlaceElem {

Relative to which position in the parent container to place the content.

- If `float` is `{false}`, then this can be any alignment other than
  `{auto}`.
- If `float` is `{true}`, then this must be `{auto}`, `{top}`, or
  `{bottom}`.

When `float` is `{false}` and no vertical alignment is specified, the
content is placed at the current position on the vertical axis.
    #[positional]
    #[default(Smart::Custom(Alignment::START))]
    pub alignment: Smart<Alignment>,

Relative to which containing scope something is placed.

The parent scope is primarily used with figures and, for this reason,
the figure function has a mirrored @figure.scope[`scope` parameter].
Nonetheless, it can also be more generally useful to break out of the
columns. A typical example would be to
@guides:page-setup:columns[create a single-column title section] in a
two-column document.

Note that parent-scoped placement is currently only supported if `float`
is `{true}`. This may change in the future.

```example
#set page(height: 150pt, columns: 2)
#place(
  top + center,
  scope: "parent",
  float: true,
  rect(width: 80%, fill: aqua),
)

#lorem(25)
```
    pub scope: PlacementScope,

Whether the placed element has floating layout.

Floating elements are positioned at the top or bottom of the parent
container, displacing in-flow content. They are always placed in the
in-flow order relative to each other, as well as before any content
following a later @place.flush element.

```example
#set page(height: 150pt)
#let note(where, body) = place(
  center + where,
  float: true,
  clearance: 6pt,
  rect(body),
)

#lorem(10)
#note(bottom)[Bottom 1]
#note(bottom)[Bottom 2]
#lorem(40)
#note(top)[Top]
#lorem(10)
```
    pub float: bool,

The spacing between the placed element and other elements in a floating
layout.

Has no effect if `float` is `{false}`.
    #[default(Em::new(1.5).into())]
    pub clearance: Length,

The horizontal displacement of the placed content.

```example
#set page(height: 100pt)
#for x in range(-8, 8) {
  place(center + horizon,
    dx: x * 8pt, dy: x * 4pt,
    text(
      size: calc.root(x + 10, 3) * 6pt,
      fill: color.mix((green, 8 - x), (blue, 8 + x)),
    )[T]
  )
}
```

This does not affect the layout of in-flow content. In other words, the
placed content is treated as if it were wrapped in a @move element.
    pub dx: Rel<Length>,

The vertical displacement of the placed content.

This does not affect the layout of in-flow content. In other words, the
placed content is treated as if it were wrapped in a @move element.
    pub dy: Rel<Length>,

The content to place.
    #[required]
    pub body: Content,

    #[scope]
    #[elem]
Relative to which containing scope something shall be placed.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum PlacementScope {

Place into the current column.
    #[default]
    Column,

Place relative to the parent, letting the content span over all columns.
    Parent,

Asks the layout algorithm to place pending floating elements before
continuing with the content.

This is useful for preventing floating figures from spilling into the next
section.

```example
>>> #set page(height: 160pt, width: 150pt)
#lorem(15)

#figure(
  rect(width: 100%, height: 50pt),
  placement: auto,
  caption: [A rectangle],
)

#place.flush()

This text appears after the figure.
```
    #[elem]
    pub struct FlushElem {}


## layout/point.rs

A point in 2D.
    #[derive(Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Point {

The x coordinate.
    pub x: Abs,

The y coordinate.
    pub y: Abs,

The origin point.
    pub const fn zero() -> Self {

Create a new point from x and y coordinates.
    pub const fn new(x: Abs, y: Abs) -> Self {

Create an instance with two equal components.
    pub const fn splat(value: Abs) -> Self {

Create a new point with y set to zero.
    pub const fn with_x(x: Abs) -> Self {

Create a new point with x set to zero.
    pub const fn with_y(y: Abs) -> Self {

The component-wise minimum of this and another point.
    pub fn min(self, other: Self) -> Self {

The component-wise minimum of this and another point.
    pub fn max(self, other: Self) -> Self {

Maps the point with the given function.
    pub fn map(self, f: impl Fn(Abs) -> Abs) -> Self {

The distance between this point and the origin.
    pub fn hypot(self) -> Abs {

Rotate the point 90 degrees counter-clockwise.
    pub fn rot90ccw(self) -> Self {

Transform the point with the given transformation.

In the event that one of the coordinates is infinite, the result will
be zero.
    pub fn transform(self, ts: Transform) -> Self {

Transforms the point with the given transformation, without accounting
for infinite values.
    pub fn transform_inf(self, ts: Transform) -> Self {

Convert to a size.
    pub fn to_size(self) -> Size {


## layout/ratio.rs

A ratio of a whole.

A ratio is written as a number, followed by a percent sign. Ratios most
often appear as part of a @relative[relative length], to specify the size of
some layout element relative to the page or some container.

```example
#rect(width: 25%)
```

However, they can also describe any other property that is relative to some
base, e.g. an amount of @scale.x[horizontal scaling] or the
@math.lr.size[height of parentheses] relative to the height of the content
they enclose.

= Scripting <scripting>
Within your own code, you can use ratios as you like. You can multiply them
with various other types as shown below:

#docs-table(
  table.header[Multiply by][Example][Result],

  [@ratio],
  [`{27% * 10%}`],
  [`{2.7%}`],

  [@length],
  [`{27% * 100pt}`],
  [`{27pt}`],

  [@relative],
  [`{27% * (10% + 100pt)}`],
  [`{2.7% + 27pt}`],

  [@angle],
  [`{27% * 100deg}`],
  [`{27deg}`],

  [@int],
  [`{27% * 2}`],
  [`{54%}`],

  [@float],
  [`{27% * 0.37037}`],
  [`{10%}`],

  [@fraction],
  [`{27% * 3fr}`],
  [`{0.81fr}`],
)

When ratios are @repr[displayed] in the document, they are rounded to two
significant digits for readability.
    #[ty(cast)]
    #[derive(Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Ratio(Scalar);

A ratio of `0%` represented as `0.0`.
    pub const fn zero() -> Self {

A ratio of `100%` represented as `1.0`.
    pub const fn one() -> Self {

Create a new ratio from a value, where `1.0` means `100%`.
    pub const fn new(ratio: f64) -> Self {

Get the underlying ratio.
    pub const fn get(self) -> f64 {

Get the underlying ratio.
    pub const fn scalar(self) -> Scalar {

Whether the ratio is zero.
    pub fn is_zero(self) -> bool {

Whether the ratio is one.
    pub fn is_one(self) -> bool {

The absolute value of this ratio.
    pub fn abs(self) -> Self {

Return the ratio of the given `whole`.
    pub fn of<T: Numeric>(self, whole: T) -> T {

The reciprocal (inverse) of this ratio, `1/x`.
    pub fn recip(self) -> Self {


## layout/rect.rs

A rectangle in 2D.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Rect {

The top left corner (minimum coordinate).
    pub min: Point,

The bottom right corner (maximum coordinate).
    pub max: Point,

Create a new rectangle from the minimum/maximum coordinate.
    pub fn new(min: Point, max: Point) -> Self {

Create a new rectangle from the position and size.
    pub fn from_pos_size(pos: Point, size: Size) -> Self {

Compute the size of the rectangle.
    pub fn size(&self) -> Size {


## layout/regions.rs

A single region to layout into.
    #[derive(Debug, Copy, Clone, Hash)]
    pub struct Region {

The size of the region.
    pub size: Size,

Whether elements should expand to fill the regions instead of shrinking
to fit the content.
    pub expand: Axes<bool>,

Create a new region.
    pub fn new(size: Size, expand: Axes<bool>) -> Self {

A sequence of regions to layout into.

A *region* is a contiguous rectangular space in which elements
can be laid out. All regions within a `Regions` object have the
same width, namely `self.size.x`. This means that it is not
currently possible to, for instance, have content wrap to the
side of a floating element.
    #[derive(Copy, Clone, Hash)]
    pub struct Regions<'a> {

The remaining size of the first region.
    pub size: Size,

Whether elements should expand to fill the regions instead of shrinking
to fit the content.
    pub expand: Axes<bool>,

The full height of the region for relative sizing.
    pub full: Abs,

The height of followup regions. The width is the same for all regions.
    pub backlog: &'a [Abs],

The height of the final region that is repeated once the backlog is
drained. The width is the same for all regions.
    pub last: Option<Abs>,

Create a new sequence of same-size regions that repeats indefinitely.
    pub fn repeat(size: Size, expand: Axes<bool>) -> Self {

The base size, which doesn't take into account that the regions is
already partially used up.

This is also used for relative sizing.
    pub fn base(&self) -> Size {

Create new regions where all sizes are mapped with `f`.

Note that since all regions must have the same width, the width returned
by `f` is ignored for the backlog and the final region.
    pub fn map<'v, F>(&self, backlog: &'v mut Vec<Abs>, mut f: F) -> Regions<'v>

Whether the first region is full and a region break is called for.
    pub fn is_full(&self) -> bool {

Whether a region break is permitted.
    pub fn may_break(&self) -> bool {

Whether calling `next()` may improve a situation where there is a lack
of space.
    pub fn may_progress(&self) -> bool {

Advance to the next region if there is any.
    pub fn next(&mut self) {

An iterator that returns the sizes of the first and all following
regions, equivalently to what would be produced by calling
[`next()`](Self::next) repeatedly until all regions are exhausted.
This iterator may be infinite.
    pub fn iter(&self) -> impl Iterator<Item = Size> + '_ {


## layout/rel.rs

A length in relation to some known length.

This type is a combination of a @length[length] with a @ratio[ratio]. It
results from addition and subtraction of a length and a ratio. Wherever a
relative length is expected, you can also use a bare length or ratio.

= Relative to the page <relative-to-the-page>
A common use case is setting the width or height of a layout element (e.g.,
@block[block], @rect[rect], etc.) as a certain percentage of the width of
the page. Here, the rectangle's width is set to `{25%}`, so it takes up one
fourth of the page's _inner_ width (the width minus margins).

```example
#rect(width: 25%)
```

Bare lengths or ratios are always valid where relative lengths are expected,
but the two can also be freely mixed:

```example
#rect(width: 25% + 1cm)
```

For contents in the page @page.background[`background`] and
@page.foreground[`foreground`], relative lengths are resolved against the
page size including @page.bleed[`bleed`]. This choice is made for
convenience, as creating a proper bleed-aware background inherently requires
extending it into the bleed area.

If you're trying to size an element so that it takes up the page's _full_
width, you have a few options (this highly depends on your exact use case):

+ Set page margins to `{0pt}` (`[#set page(margin: 0pt)]`)
+ Multiply the ratio by the known full page width (`{21cm * 69%}`)
+ Use padding which will negate the margins (`[#pad(x: -2.5cm, ...)]`)
+ Use the page @page.background[`background`] or
  @page.foreground[`foreground`] field as those don't take margins into
  account (note that it will render the content outside of the document
  flow, see @place to control the content position)

= Relative to a container <relative-to-a-container>
When a layout element (e.g. a @rect[rect]) is nested in another layout
container (e.g. a @block[block]) instead of being a direct descendant of the
page, relative widths become relative to the container:

```example
#block(
  width: 100pt,
  fill: aqua,
  rect(width: 50%),
)
```

= Scripting <scripting>
You can multiply relative lengths by @ratio[ratios], @int[integers], and
@float[floats].

A relative length has the following fields:
- `length`: Its @length[length] component.
- `ratio`: Its @ratio[ratio] component.

```example
#(100% - 50pt).length \
#(100% - 50pt).ratio
```
    #[ty(cast, name = "relative", title = "Relative Length")]
    #[derive(Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Rel<T: NumericLength = Length> {

The relative part.
    pub rel: Ratio,

The absolute part.
    pub abs: T,

The zero relative.
    pub fn zero() -> Self {

A relative with a ratio of `100%` and no absolute part.
    pub fn one() -> Self {

Create a new relative from its parts.
    pub const fn new(rel: Ratio, abs: T) -> Self {

Whether both parts are zero.
    pub fn is_zero(self) -> bool {

Whether the relative part is one and the absolute part is zero.
    pub fn is_one(self) -> bool {

Evaluate this relative to the given `whole`.
    pub fn relative_to(self, whole: T) -> T {

Map the absolute part with `f`.
    pub fn map<F, U>(self, f: F) -> Rel<U>

Try to divide two relative lengths.
    pub fn try_div(self, other: Self) -> Option<f64> {


## layout/repeat.rs

Repeats content to the available space.

This can be useful when implementing a custom index, reference, or outline.

Space may be inserted between the instances of the body parameter, so be
sure to adjust the @repeat.justify[`justify`] parameter accordingly.

Errors if there are no bounds on the available space, as it would create
infinite content.

= Example <example>
```example
Sign on the dotted line:
#box(width: 1fr, repeat[.])

#set text(10pt)
#v(8pt, weak: true)
#align(right)[
  Berlin, the 22nd of December, 2022
]
```

= Accessibility <accessibility>
Repeated content is automatically marked as an @pdf.artifact[artifact] and
hidden from Assistive Technology (AT). Do not use this function to create
content that contributes to the meaning of your document.
    #[elem(Tagged)]
    pub struct RepeatElem {

The content to repeat.
    #[required]
    pub body: Content,

The gap between each instance of the body.
    #[default]
    pub gap: Length,

Whether to increase the gap between instances to completely fill the
available space.
    #[default(true)]
    pub justify: bool,


## layout/sides.rs

A container with left, top, right and bottom components.
    #[derive(Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Sides<T> {

The value for the left side.
    pub left: T,

The value for the top side.
    pub top: T,

The value for the right side.
    pub right: T,

The value for the bottom side.
    pub bottom: T,

Create a new instance from the four components.
    pub const fn new(left: T, top: T, right: T, bottom: T) -> Self {

Create an instance with four equal components.
    pub fn splat(value: T) -> Self

Map the individual fields with `f`.
    pub fn map<F, U>(self, mut f: F) -> Sides<U>

Convert from `&Sides<T>` to `Sides<&T>`.
    pub fn as_ref(&self) -> Sides<&T> {

Zip two instances into one.
    pub fn zip<U>(self, other: Sides<U>) -> Sides<(T, U)> {

An iterator over the sides, starting with the left side, clockwise.
    pub fn iter(&self) -> impl Iterator<Item = &T> {

Map two adjacent sides into a corner `f`.
    pub fn map_corners<F, U>(self, mut f: F) -> Corners<U>

Whether all sides are equal.
    pub fn is_uniform(&self) -> bool

Sums up `left` and `right` into `x`, and `top` and `bottom` into `y`.
    pub fn sum_by_axis(self) -> Axes<T::Output> {

Unwrap-or the individual sides.
    pub fn unwrap_or(self, default: T) -> Sides<T>

Unwrap-or-default the individual sides.
    pub fn unwrap_or_default(self) -> Sides<T>

Evaluate the sides relative to the given `size`.
    pub fn relative_to(&self, size: Size) -> Sides<Abs> {

Whether all sides are zero.
    pub fn is_zero(&self) -> bool {

The four sides of objects.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Side {

The left side.
    Left,

The top side.
    Top,

The right side.
    Right,

The bottom side.
    Bottom,

The opposite side.
    pub fn inv(self) -> Self {

The next side, clockwise.
    pub fn next_cw(self) -> Self {

The next side, counter-clockwise.
    pub fn next_ccw(self) -> Self {

The first corner of the side in clockwise order.
    pub fn start_corner(self) -> Corner {

The second corner of the side in clockwise order.
    pub fn end_corner(self) -> Corner {

Return the corresponding axis.
    pub fn axis(self) -> Axis {


## layout/size.rs

A size in 2D.
    pub type Size = Axes<Abs>;

The zero value.
    pub const fn zero() -> Self {

Whether the other size fits into this one (smaller width and height).
    pub fn fits(self, other: Self) -> bool {

Convert to a point.
    pub fn to_point(self) -> Point {

Converts to a ratio of width to height.
    pub fn aspect_ratio(self) -> Ratio {


## layout/spacing.rs

Inserts horizontal spacing into a paragraph.

The spacing can be absolute, relative, or fractional. In the last case, the
remaining space on the line is distributed among all fractional spacings
according to their relative fractions.

= Example <example>
```example
First #h(1cm) Second \
First #h(30%) Second
```

= Fractional spacing <fractional-spacing>
With fractional spacing, you can align things within a line without forcing
a paragraph break (like @align would). Each fractionally sized element gets
space based on the ratio of its fraction to the sum of all fractions.

```example
First #h(1fr) Second \
First #h(1fr) Second #h(1fr) Third \
First #h(2fr) Second #h(1fr) Third
```

= #short-or-long[Math Spacing][Mathematical Spacing] <math-spacing>
In @math[mathematical formulas], you can additionally use these constants to
add spacing between elements: `thin` (1/6 em), `med` (2/9 em), `thick`
(5/18 em), `quad` (1 em), `wide` (2 em).
    #[elem(title = "Spacing (H)")]
    pub struct HElem {

How much spacing to insert.
    #[required]
    pub amount: Spacing,

If `{true}`, the spacing collapses at the start or end of a paragraph.
Moreover, from multiple adjacent weak spacings all but the largest one
collapse.

Weak spacing in markup also causes all adjacent markup spaces to be
removed, regardless of the amount of spacing inserted. To force a space
next to weak spacing, you can explicitly write `[#" "]` (for a normal
space) or `[~]` (for a non-breaking space). The latter can be useful to
create a construct that always attaches to the preceding word with one
non-breaking space, independently of whether a markup space existed in
front or not.

```example
#h(1cm, weak: true)
We identified a group of _weak_
specimens that fail to manifest
in most cases. However, when
#h(8pt, weak: true) supported
#h(8pt, weak: true) on both sides,
they do show up.

Further #h(0pt, weak: true) more,
even the smallest of them swallow
adjacent markup spaces.
```
    #[default(false)]
    pub weak: bool,

Zero-width horizontal weak spacing that eats surrounding spaces.
    pub fn hole() -> &'static Content {

Inserts vertical spacing into a flow of blocks.

The spacing can be absolute, relative, or fractional. In the last case, the
remaining space on the page is distributed among all fractional spacings
according to their relative fractions.

= Example <example>
```example
#grid(
  rows: 3cm,
  columns: 6,
  gutter: 1fr,
  [A #parbreak() B],
  [A #v(0pt) B],
  [A #v(10pt) B],
  [A #v(0pt, weak: true) B],
  [A #v(40%, weak: true) B],
  [A #v(1fr) B],
)
```
    #[elem(title = "Spacing (V)")]
    pub struct VElem {

How much spacing to insert.
    #[required]
    pub amount: Spacing,

If `{true}`, the spacing collapses at the start or end of a flow.
Moreover, from multiple adjacent weak spacings all but the largest one
collapse. Weak spacings will always collapse adjacent paragraph spacing,
even if the paragraph spacing is larger.

```example
The following theorem is
foundational to the field:
#v(4pt, weak: true)
$ x^2 + y^2 = r^2 $
#v(4pt, weak: true)
The proof is simple:
```
    pub weak: bool,

Whether the spacing collapses if not immediately preceded by a
paragraph.
    #[internal]
    #[parse(Some(false))]
    pub attach: bool,

Kinds of spacing.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Spacing {

Spacing specified in absolute terms and relative to the parent's size.
    Rel(Rel<Length>),

Spacing specified as a fraction of the remaining free space in the
parent.
    Fr(Fr),

Whether this is fractional spacing.
    pub fn is_fractional(self) -> bool {

Whether the spacing is actually no spacing.
    pub fn is_zero(&self) -> bool {


## layout/stack.rs

Arranges content and spacing horizontally or vertically.

The stack places a list of items along an axis, with optional spacing
between each item.

= Example <example>
```example
#stack(
  dir: ttb,
  rect(width: 40pt),
  rect(width: 120pt),
  rect(width: 90pt),
)
```

= Accessibility <accessibility>
Stacks do not carry any special semantics. The contents of the stack are
read by Assistive Technology (AT) in the order in which they have been
passed to this function.
    #[elem]
    pub struct StackElem {

The direction along which the items are stacked. Possible values are:

- `{ltr}`: Left to right.
- `{rtl}`: Right to left.
- `{ttb}`: Top to bottom.
- `{btt}`: Bottom to top.

You can use the `start` and `end` methods to obtain the initial and
final points (respectively) of a direction, as `alignment`. You can also
use the `axis` method to determine whether a direction is
`{"horizontal"}` or `{"vertical"}`. The `inv` method returns a
direction's inverse direction.

For example, `{ttb.start()}` is `top`, `{ttb.end()}` is `bottom`,
`{ttb.axis()}` is `{"vertical"}` and `{ttb.inv()}` is equal to `btt`.
    #[default(Dir::TTB)]
    pub dir: Dir,

Spacing to insert between items where no explicit spacing was provided.
    pub spacing: Option<Spacing>,

The children to stack along the axis.
    #[variadic]
    pub children: Vec<StackChild>,

A child of a stack element.
    #[derive(Clone, PartialEq, Hash)]
    pub enum StackChild {

Spacing between other children.
    Spacing(Spacing),

Arbitrary block-level content.
    Block(Content),


## layout/transform.rs

Moves content without affecting layout.

The `move` function allows you to move content while the layout still 'sees'
it at the original positions. Containers will still be sized as if the
content was not moved.

= Example <example>
```example
#rect(inset: 0pt, fill: gray, move(
  dx: 4pt, dy: 6pt,
  rect(
    inset: 8pt,
    fill: white,
    stroke: black,
    [Abra cadabra]
  )
))
```

= Accessibility <accessibility>
Moving is transparent to Assistive Technology (AT). Your content will be
read in the order it appears in the source, regardless of any visual
movement. If you need to hide content from AT altogether in PDF export,
consider using @pdf.artifact.
    #[elem]
    pub struct MoveElem {

The horizontal displacement of the content.
    pub dx: Rel<Length>,

The vertical displacement of the content.
    pub dy: Rel<Length>,

The content to move.
    #[required]
    pub body: Content,

Rotates content without affecting layout.

Rotates an element by a given angle. The layout will act as if the element
was not rotated unless you specify `{reflow: true}`.

= Example <example>
```example
#stack(
  dir: ltr,
  spacing: 1fr,
  ..range(16)
    .map(i => rotate(24deg * i)[X]),
)
```
    #[elem]
    pub struct RotateElem {

The amount of rotation.

```example
#rotate(-1.571rad)[Space!]
```
    #[positional]
    pub angle: Angle,

The origin of the rotation.

If, for instance, you wanted the bottom left corner of the rotated
element to stay aligned with the baseline, you would set it to
`bottom + left` instead.

```example
#set text(spacing: 8pt)
#let square = square.with(width: 8pt)

#box(square())
#box(rotate(30deg, origin: center, square()))
#box(rotate(30deg, origin: top + left, square()))
#box(rotate(30deg, origin: bottom + right, square()))
```
    #[fold]
    #[default(HAlignment::Center + VAlignment::Horizon)]
    pub origin: Alignment,

Whether the rotation impacts the layout.

If set to `{false}`, the rotated content will retain the bounding box of
the original content. If set to `{true}`, the bounding box will take the
rotation of the content into account and adjust the layout accordingly.

```example
Hello #rotate(90deg, reflow: true)[World]!
```
    #[default(false)]
    pub reflow: bool,

The content to rotate.
    #[required]
    pub body: Content,

Scales content without affecting layout.

Lets you mirror content by specifying a negative scale on a single axis.

= Example <example>
```example
#set align(center)
#scale(x: -100%)[This is mirrored.]
#scale(x: -100%, reflow: true)[This is mirrored.]
```
    #[elem]
    pub struct ScaleElem {

The scaling factor for both axes, as a positional argument. This is just
an optional shorthand notation for setting `x` and `y` to the same
value.
    #[external]
    #[positional]
    #[default(Smart::Custom(ScaleAmount::Ratio(Ratio::one())))]
    pub factor: Smart<ScaleAmount>,

The horizontal scaling factor.

The body will be mirrored horizontally if the parameter is negative.
    #[parse(
    let all = args.find()?;
    args.named("x")?.or(all)
    )]
    #[default(Smart::Custom(ScaleAmount::Ratio(Ratio::one())))]
    pub x: Smart<ScaleAmount>,

The vertical scaling factor.

The body will be mirrored vertically if the parameter is negative.
    #[parse(args.named("y")?.or(all))]
    #[default(Smart::Custom(ScaleAmount::Ratio(Ratio::one())))]
    pub y: Smart<ScaleAmount>,

The origin of the transformation.

```example
A#box(scale(75%)[A])A \
B#box(scale(75%, origin: bottom + left)[B])B
```
    #[fold]
    #[default(HAlignment::Center + VAlignment::Horizon)]
    pub origin: Alignment,

Whether the scaling impacts the layout.

If set to `{false}`, the scaled content will be allowed to overlap other
content. If set to `{true}`, it will compute the new size of the scaled
content and adjust the layout accordingly.

```example
Hello #scale(x: 20%, y: 40%, reflow: true)[World]!
```
    #[default(false)]
    pub reflow: bool,

The content to scale.
    #[required]
    pub body: Content,

To what size something shall be scaled.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum ScaleAmount {

Skews content.

Skews an element in horizontal and/or vertical direction. The layout will
act as if the element was not skewed unless you specify `{reflow: true}`.

= Example <example>
```example
#skew(ax: -12deg)[
  This is some fake italic text.
]
```
    #[elem]
    pub struct SkewElem {

The horizontal skewing angle.

```example
#skew(ax: 30deg)[Skewed]
```
    #[default(Angle::zero())]
    pub ax: Angle,

The vertical skewing angle.

```example
#skew(ay: 30deg)[Skewed]
```
    #[default(Angle::zero())]
    pub ay: Angle,

The origin of the skew transformation.

The origin will stay fixed during the operation.

```example
X #box(skew(ax: -30deg, origin: center + horizon)[X]) X \
X #box(skew(ax: -30deg, origin: bottom + left)[X]) X \
X #box(skew(ax: -30deg, origin: top + right)[X]) X
```
    #[fold]
    #[default(HAlignment::Center + VAlignment::Horizon)]
    pub origin: Alignment,

Whether the skew transformation impacts the layout.

If set to `{false}`, the skewed content will retain the bounding box of
the original content. If set to `{true}`, the bounding box will take the
transformation of the content into account and adjust the layout
accordingly.

```example
Hello #skew(ay: 30deg, reflow: true, "World")!
```
    #[default(false)]
    pub reflow: bool,

The content to skew.
    #[required]
    pub body: Content,

A scale-skew-translate transformation.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Transform {

The identity transformation.
    pub const fn identity() -> Self {

A translate transform.
    pub const fn translate(tx: Abs, ty: Abs) -> Self {

A scale transform.
    pub const fn scale(sx: Ratio, sy: Ratio) -> Self {

A scale transform at a specific position.
    pub fn scale_at(sx: Ratio, sy: Ratio, px: Abs, py: Abs) -> Self {

A rotate transform at a specific position.
    pub fn rotate_at(angle: Angle, px: Abs, py: Abs) -> Self {

A rotate transform.
    pub fn rotate(angle: Angle) -> Self {

A skew transform.
    pub fn skew(ax: Angle, ay: Angle) -> Self {

Whether this is the identity transformation.
    pub fn is_identity(self) -> bool {

Whether this transformation only scales along the X and Y axis.
    pub fn is_only_scale(self) -> bool {

Whether this transformation only translates along the X and Y axis.
    pub fn is_only_translate(self) -> bool {

Pre-concatenate another transformation.
    pub fn pre_concat(self, prev: Self) -> Self {

Post-concatenate another transformation.
    pub fn post_concat(self, next: Self) -> Self {

Inverts the transformation.

Returns `None` if the determinant of the matrix is zero.
    pub fn invert(self) -> Option<Self> {

