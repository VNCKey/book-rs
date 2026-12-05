# Referencia: math

## math/accent.rs

How much the accent can be shorter than the base.
    pub const ACCENT_SHORT_FALL: Em = Em::new(0.5);

Attaches an accent to a base.

In math mode, common accents are also available as named @symbol[symbols]
that can be directly called (like @function[functions]) to attach them to
some content.

= Example <example>
```example
$grave(a) = accent(a, `)$ \
$arrow(a) = accent(a, arrow)$ \
$tilde(a) = accent(a, \u{0303})$
```
    #[elem(Mathy)]
    pub struct AccentElem {

The base to which the accent is applied. May consist of multiple
letters.

```example
$arrow(A B C)$
```
    #[required]
    pub base: Content,

The accent to apply to the base.

Supported accents include:

#docs-table(
  table.header[Accent][Name][Codepoint],

  [Grave],
  [`grave`],
  [``` ` ```],

  [Acute],
  [`acute`],
  [`´`],

  [Circumflex],
  [`hat`],
  [`^`],

  [Tilde],
  [`tilde`],
  [`~`],

  [Macron],
  [`macron`],
  [`¯`],

  [Dash],
  [`dash`],
  [`‾`],

  [Breve],
  [`breve`],
  [`˘`],

  [Dot],
  [`dot`],
  [`.`],

  [Double dot, Diaeresis],
  [`dot.double`, `diaer`],
  [`¨`],

  [Triple dot],
  [`dot.triple`],
  raw(lang: "typ", "\\u{20db}"),

  [Quadruple dot],
  [`dot.quad`],
  raw(lang: "typ", "\\u{20dc}"),

  [Circle],
  [`circle`],
  [`∘`],

  [Double acute],
  [`acute.double`],
  [`˝`],

  [Caron],
  [`caron`],
  [`ˇ`],

  [Right arrow],
  [`arrow`, `->`],
  [`→`],

  [Left arrow],
  [`arrow.l`, `<-`],
  [`←`],

  [Left/Right arrow],
  [`arrow.l.r`],
  [`↔`],

  [Right harpoon],
  [`harpoon`],
  [`⇀`],

  [Left harpoon],
  [`harpoon.lt`],
  [`↼`],
)
    #[required]
    pub accent: Accent,

The size of the accent, relative to the width of the base.

#example(
  title: "Basic usage",
  ```
  $dash(A, size: #150%)$
  ```
)

Note that the resulting accent may not have the exact desired size. For
example, an arrow may be either a pre-defined short glyph, or a long
glyph assembled from building blocks (arrowhead + line) provided by the
font. The sizes of the two possibilities may not cover the entire span.
Consequently, arrows of certain intermediate sizes cannot be
constructed.

#example(
  title: "Size of arrow growing discontinuously",
  ```
  >>> #set par(spacing: 0.3em)
  #for i in range(6) {
    $ arrow(#box(
      width: 0.4em + 0.3em * i,
      fill: aqua,
      height: 0.4em,
    )) $
  }
  ```
)
    #[default(Rel::one())]
    pub size: Rel<Length>,

Whether to remove the dot on top of lowercase i and j when adding a top
accent.

This enables the `dtls` OpenType feature.

```example
$hat(dotless: #false, i)$
```
    #[default(true)]
    pub dotless: bool,

An accent character.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Accent(pub char);

Tries to select the appropriate combining accent for a string, falling
back to the string's lone character if there is no corresponding one.

Returns `None` if there isn't one and the string has more than one
character.
    pub fn normalize(s: &str) -> Option<Self> {

Tries to select a well-known combining accent that matches for the
value.
    pub fn combining(value: &str) -> Option<Self> {

Whether this accent is a bottom accent or not.
    pub fn is_bottom(&self) -> bool {

Gets the accent function corresponding to a symbol value, if any.
    pub fn get_accent_func(value: &str) -> Option<Func> {

A list of accents, each with a list of alternative names.
    const ACCENTS: &[(char, &[&str])] = &[

Lazily created accent functions.
    static FUNCS: LazyLock<HashMap<Accent, NativeFuncData>> = LazyLock::new(|| {

Creates metadata for an accent wrapper function.
    fn create_accent_func_data(accent: char, bump: &'static Bump) -> NativeFuncData {

Creates parameter signature metadata for an accent function.
    fn create_accent_param_info() -> Vec<NativeParamInfo> {


## math/attach.rs

A base with optional attachments.

```example
$ attach(
  Pi, t: alpha, b: beta,
  tl: 1, tr: 2+3, bl: 4+5, br: 6,
) $
```

If you want to add accents (hats, tildes, arrows, etc.) instead of scripts
or corner attachments, use the @math.accent[`accent`] function instead.
    #[elem(Mathy)]
    pub struct AttachElem {

The base to which things are attached.
    #[required]
    pub base: Content,

The top attachment, smartly positioned at top-right or above the base.

You can wrap the base in `{limits()}` or `{scripts()}` to override the
smart positioning.
    pub t: Option<Content>,

The bottom attachment, smartly positioned at the bottom-right or below
the base.

You can wrap the base in `{limits()}` or `{scripts()}` to override the
smart positioning.
    pub b: Option<Content>,

The top-left attachment (before the base).
    pub tl: Option<Content>,

The bottom-left attachment (before base).
    pub bl: Option<Content>,

The top-right attachment (after the base).
    pub tr: Option<Content>,

The bottom-right attachment (after the base).
    pub br: Option<Content>,

Grouped primes.

```example
$ a'''_b = a^'''_b $
```

= Syntax <syntax>
This function has dedicated syntax: use apostrophes instead of primes. They
will automatically attach to the previous element, moving superscripts to
the next level.
    #[elem(Mathy)]
    pub struct PrimesElem {

The number of grouped primes.
    #[required]
    pub count: usize,

Forces a base to display attachments as scripts.

```example
$ scripts(sum)_1^2 != sum_1^2 $
```
    #[elem(Mathy)]
    pub struct ScriptsElem {

The base to attach the scripts to.
    #[required]
    pub body: Content,

Forces a base to display attachments as limits.

```example
$ limits(A)_1^2 != A_1^2 $
```
    #[elem(Mathy)]
    pub struct LimitsElem {

The base to attach the limits to.
    #[required]
    pub body: Content,

Whether to also force limits in inline equations.

When applying limits globally (e.g., through a show rule), it is
typically a good idea to disable this.
    #[default(true)]
    pub inline: bool,

Stretches a glyph.

This function can also be used to automatically stretch the base of an
attachment, so that it fits the top and bottom attachments.

Note that only some glyphs can be stretched, and which ones can depend on
the math font being used. However, most math fonts are the same in this
regard.

```example
$ H stretch(=)^"define" U + p V $
$ f : X stretch(->>, size: #150%)_"surjective" Y $
$ x stretch(harpoons.ltrb, size: #3em) y
    stretch(\[, size: #150%) z $
```
    #[elem(Mathy)]
    pub struct StretchElem {

The glyph to stretch.
    #[required]
    pub body: Content,

The size to stretch to, relative to the maximum size of the glyph and
its attachments.

Note that the resulting glyph may not have the exact desired size. A
stretched glyph may be either a pre-defined glyph, or a glyph assembled
from building blocks provided by the font. The possible sizes may not
cover the entire span. In the example below, when the `size` parameter
is increased from `{101%}` to `{200%}`, the selected glyph remains the
same, so the actual size does not change.

#example(
  title: "Size of ∫ growing discontinuously",
  ```
  >>> #set align(center)
  #for size in (
    100%, // short
    101%, 200%, // tall
    201%, 300%, 400%, 500%, 600%, // taller
  ) {
    $stretch(integral, size: #size)$
  }
  ```
)
    #[default(Rel::one())]
    pub size: Rel<Length>,

Describes in which situation a frame should use limits for attachments.
    #[derive(Debug, Copy, Clone)]
    pub enum Limits {

Always scripts.
    Never,

Display limits only in `display` math.
    Display,

Always limits.
    Always,

The default limit configuration if the given character is the base.
    pub fn for_char(c: char) -> Self {

The default limit configuration for a character with a known default class.
    pub fn for_char_with_class(c: char, class: Option<MathClass>) -> Self {

The default limit configuration for a math class.
    pub fn for_class(class: MathClass) -> Self {

Whether limits should be displayed in this context.
    pub fn active(&self, styles: StyleChain) -> bool {

Determines if the character is one of a variety of integral signs.
    fn is_integral_char(c: char) -> bool {


## math/cancel.rs

Displays a diagonal line over a part of an equation.

This is commonly used to show the elimination of a term.

= Example <example>
```example
>>> #set page(width: 140pt)
Here, we can simplify:
$ (a dot b dot cancel(x)) /
    cancel(x) $
```
    #[elem(Mathy)]
    pub struct CancelElem {

The content over which the line should be placed.
    #[required]
    pub body: Content,

The length of the line, relative to the length of the diagonal spanning
the whole element being "cancelled". A value of `{100%}` would then have
the line span precisely the element's diagonal.

```example
>>> #set page(width: 140pt)
$ a + cancel(x, length: #200%)
    - cancel(x, length: #200%) $
```
    #[default(Rel::new(Ratio::one(), Em::new(0.3).into()))]
    pub length: Rel<Length>,

Whether the cancel line should be inverted (flipped along the y-axis).
For the default angle setting, inverted means the cancel line points to
the top left instead of top right.

```example
>>> #set page(width: 140pt)
$ (a cancel((b + c), inverted: #true)) /
    cancel(b + c, inverted: #true) $
```
    #[default(false)]
    pub inverted: bool,

Whether two opposing cancel lines should be drawn, forming a cross over
the element. Overrides `inverted`.

```example
>>> #set page(width: 140pt)
$ cancel(Pi, cross: #true) $
```
    #[default(false)]
    pub cross: bool,

How much to rotate the cancel line.

- If given an angle, the line is rotated by that angle clockwise with
  respect to the y-axis.
- If `{auto}`, the line assumes the default angle; that is, along the
  rising diagonal of the content box.
- If given a function `angle => angle`, the line is rotated, with
  respect to the y-axis, by the angle returned by that function. The
  function receives the default angle as its input.

```example
>>> #set page(width: 140pt)
$ cancel(Pi)
  cancel(Pi, angle: #0deg)
  cancel(Pi, angle: #45deg)
  cancel(Pi, angle: #90deg)
  cancel(1/(1+x), angle: #(a => a + 45deg))
  cancel(1/(1+x), angle: #(a => a + 90deg)) $
```
    pub angle: Smart<CancelAngle>,

How to @stroke[stroke] the cancel line.

```example
>>> #set page(width: 140pt)
$ cancel(
  sum x,
  stroke: #(
    paint: red,
    thickness: 1.5pt,
    dash: "dashed",
  ),
) $
```
    #[fold]
    #[default(Stroke {
    // Default stroke has 0.05em for better visuals.
    thickness: Smart::Custom(Em::new(0.05).into()),
    ..Default::default()
    })]
    pub stroke: Stroke,

Defines the cancel line.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum CancelAngle {


## math/equation.rs

A mathematical equation.

Can be displayed inline with text or as a separate block. An equation
becomes block-level through the presence of whitespace after the opening
dollar sign and whitespace before the closing dollar sign.

= Example <example>
```example
#set text(font: "New Computer Modern")

Let $a$, $b$, and $c$ be the side
lengths of a right-angled triangle.
Then, we know that:
$ a^2 + b^2 = c^2 $

Prove by induction:
$ sum_(k=1)^n k = (n(n+1)) / 2 $
```

By default, block-level equations will not break across pages. This can be
changed through `{show math.equation: set block(breakable: true)}`.

= Syntax <syntax>
This function also has dedicated syntax: Write mathematical markup within
dollar signs to create an equation. Starting and ending the equation with
whitespace lifts it into a separate block that is centered horizontally. For
more details about math syntax, see the @math[main math page].
    #[elem(Locatable, Tagged, Synthesize, ShowSet, Count, LocalName, Refable, Outlinable)]
    pub struct EquationElem {

Whether the equation is displayed as a separate block.
    #[default(false)]
    pub block: bool,

How to number block-level equations. Accepts a
@numbering[numbering pattern or function] taking a single number.

```example
#set math.equation(numbering: "(1)")

We define:
$ phi.alt := (1 + sqrt(5)) / 2 $ <ratio>

With @ratio, we get:
$ F_n = floor(1 / sqrt(5) phi.alt^n) $
```
    pub numbering: Option<Numbering>,

The alignment of the equation numbering.

By default, the alignment is `{end + horizon}`. For the horizontal
component, you can use `{right}`, `{left}`, or `{start}` and `{end}` of
the text direction; for the vertical component, you can use `{top}`,
`{horizon}`, or `{bottom}`.

```example
#set math.equation(numbering: "(1)", number-align: bottom)

We can calculate:
$ E &= sqrt(m_0^2 + p^2) \
    &approx 125 "GeV" $
```
    #[default(SpecificAlignment::Both(OuterHAlignment::End, VAlignment::Horizon))]
    pub number_align: SpecificAlignment<OuterHAlignment, VAlignment>,

A supplement for the equation.

For references to equations, this is added before the referenced number.

If a function is specified, it is passed the referenced equation and
should return content.

```example
#set math.equation(numbering: "(1)", supplement: [Eq.])

We define:
$ phi.alt := (1 + sqrt(5)) / 2 $ <ratio>

With @ratio, we get:
$ F_n = floor(1 / sqrt(5) phi.alt^n) $
```
    pub supplement: Smart<Option<Supplement>>,

An alternative description of the mathematical equation.

This should describe the full equation in natural language and will be
made available to Assistive Technology. You can learn more in the
@guides:accessibility:textual-representations[Textual Representations
section of the Accessibility Guide].

```example
#math.equation(
  alt: "integral from 1 to infinity of a x squared plus b with respect to x",
  block: true,
  $ integral_1^oo a x^2 + b dif x $,
)
```
    pub alt: Option<EcoString>,

The contents of the equation.
    #[required]
    pub body: Content,

The size of the glyphs.
    #[internal]
    #[default(MathSize::Text)]
    #[ghost]
    pub size: MathSize,

The style variant to select.
    #[internal]
    #[ghost]
    pub variant: Option<MathVariant>,

Affects the height of exponents.
    #[internal]
    #[default(false)]
    #[ghost]
    pub cramped: bool,

Whether to use bold glyphs.
    #[internal]
    #[default(false)]
    #[ghost]
    pub bold: bool,

Whether to use italic glyphs.
    #[internal]
    #[ghost]
    pub italic: Option<bool>,

Values of `scriptPercentScaleDown` and `scriptScriptPercentScaleDown`
respectively in the current font's MathConstants table.
    #[internal]
    #[default((70, 50))]
    #[ghost]
    pub script_scale: (i16, i16),

The locale of this element (used for the alternative description).
    #[internal]
    #[synthesized]
    pub locale: Locale,


## math/frac.rs

How much padding to add around each side of a fraction.
    pub const FRAC_PADDING: Em = Em::new(0.1);

A mathematical fraction.

= Example <example>
```example
$ 1/2 < (x+1)/2 $
$ ((x+1)) / 2 = frac(a, b) $
```

= Syntax <syntax>
This function also has dedicated syntax: Use a slash to turn neighbouring
expressions into a fraction. Multiple atoms can be grouped into a single
expression using round grouping parentheses. Such parentheses are removed
from the output, but you can nest multiple to force them.
    #[elem(title = "Fraction", Mathy)]
    pub struct FracElem {

The fraction's numerator.
    #[required]
    pub num: Content,

The fraction's denominator.
    #[required]
    pub denom: Content,

How the fraction should be laid out.

#example(
  title: "Styles",
  ```
  $ frac(x, y, style: "vertical") $
  $ frac(x, y, style: "skewed") $
  $ frac(x, y, style: "horizontal") $
  ```
)

#example(
  title: "Setting the default",
  ```
  #set math.frac(style: "skewed")
  $ a / b $
  ```
)

#example(
  title: "Handling of grouping parentheses",
  ```
  // Grouping parentheses are removed.
  #set math.frac(style: "vertical")
  $ (a + b) / b $

  // Grouping parentheses are removed.
  #set math.frac(style: "skewed")
  $ (a + b) / b $

  // Grouping parentheses are retained.
  #set math.frac(style: "horizontal")
  $ (a + b) / b $
  ```
)

#example(
  title: "Different styles in inline vs block equations",
  ```
  // This changes the style for inline equations only.
  #show math.equation.where(block: false): set math.frac(style: "horizontal")

  This $(x-y)/z = 3$ is inline math, and this is block math:
  $ (x-y)/z = 3 $
  ```
)

#example(
  title: "Use LaTeX-like convention",
  ```
  // Change the default style.
  #set math.frac(style: "horizontal")
  // Define a shorthand with the original style.
  #let frac = math.frac.with(style: "vertical")

  $ p/q = frac(p, q) $

  // The shadowed definition can still be accessed.
  #assert.eq($p/q$, $std.math.frac(p, q)$)
  ```
)
    #[default(FracStyle::Vertical)]
    pub style: FracStyle,

Whether the numerator was originally surrounded by parentheses that were
stripped by the parser.
    #[internal]
    #[parse(None)]
    #[default(false)]
    pub num_deparenthesized: bool,

Whether the denominator was originally surrounded by parentheses that
were stripped by the parser.
    #[internal]
    #[parse(None)]
    #[default(false)]
    pub denom_deparenthesized: bool,

Fraction style
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum FracStyle {

Stacked numerator and denominator with a bar.
    #[default]
    Vertical,

Numerator and denominator separated by a slash.
    Skewed,

Numerator and denominator placed inline and parentheses are not
absorbed.
    Horizontal,

A binomial expression.

= Example <example>
```example
$ binom(n, k) $
$ binom(n, k_1, k_2, k_3, ..., k_m) $
```
    #[elem(title = "Binomial", Mathy)]
    pub struct BinomElem {

The binomial's upper index.
    #[required]
    pub upper: Content,

The binomial's lower index.
    #[required]
    #[variadic]
    #[parse(
    let values = args.all::<Spanned<Value>>()?;
    if values.is_empty() {
    // Prevents one element binomials
    bail!(args.span, "missing argument: lower");
    }
    values.into_iter().map(|spanned| spanned.v.display()).collect()
    )]
    pub lower: Vec<Content>,


## math/ir/item.rs

An element in the resolver's item stream: either a math item, or a
`Linebreak` or `Align` item that only exist during resolution.
    #[derive(Debug)]
    pub(crate) enum RawMathItem<'a> {

A math item.
    Item(MathItem<'a>),

A line break.
    Linebreak,

An alignment point.
    Align,

Whether this item should be ignored for spacing calculations.
    pub(crate) fn is_ignorant(&self) -> bool {

Unwraps this into its inner [`MathItem`].

Returns `None` if this is a [`Linebreak`](RawMathItem::Linebreak) or
[`Align`](RawMathItem::Align).
    pub(crate) fn into_item(self) -> Option<MathItem<'a>> {

The top-level item in the math IR.
    #[derive(Debug)]
    pub enum MathItem<'a> {

A layoutable component with associated properties and styles.
    Component(MathComponent<'a>),

Explicit spacing with the font size at the point of creation. The
boolean indicates whether the spacing is weak.
    Spacing(Length, Abs, bool),

A regular space.
    Space,

An introspection tag.
    Tag(Tag),

Wraps the given items into a group item, or returns the single item if
there is only one.
    pub(crate) fn wrap(

Returns the limit placement configuration for this item.
    pub(crate) fn limits(&self) -> Limits {

Returns the math class of this item.
    pub(crate) fn class(&self) -> MathClass {

Returns the effective math class on the right side of this item.

For fenced items with a closing delimiter and no explicit class, this
returns the closing class instead of the item's overall class.
    pub(crate) fn rclass(&self) -> MathClass {

Returns the effective math class on the left side of this item.

For fenced items with an opening delimiter and no explicit class, this
returns the opening class instead of the item's overall class.
    pub(crate) fn lclass(&self) -> MathClass {

Returns the math size of this item, if it is a component.
    pub(crate) fn size(&self) -> Option<MathSize> {

Whether this item should have explicit spaces around it.
    pub(crate) fn is_spaced(&self) -> bool {

Whether this item should be ignored for spacing calculations.
    pub fn is_ignorant(&self) -> bool {

Returns the source span of this item.
    pub fn span(&self) -> Span {

Returns the style chain of this item, if it is a component.
    pub fn styles(&self) -> Option<StyleChain<'a>> {

Returns whether this glyph has been stretched as a middle delimiter.
    pub fn mid_stretched(&self) -> Option<bool> {

Whether this item is a multiline item.
    pub fn is_multiline(&self) -> bool {

Returns the inner items if this is a group, or a slice containing
just this item otherwise.
    pub fn as_slice(&self) -> &[MathItem<'a>] {

Sets the limit placement configuration for this item.
    pub(crate) fn set_limits(&mut self, limits: Limits) {

Sets the effective math class of this item.
    pub(crate) fn set_class(&mut self, class: MathClass) {

Sets the effective math class and applies it to glyph layout.
    pub(crate) fn set_explicit_class(&mut self, class: MathClass) {

Sets the left spacing for this item if not already set.
    pub(crate) fn set_lspace(&mut self, lspace: Option<Em>) {

Sets the right spacing for this item if not already set.
    pub(crate) fn set_rspace(&mut self, rspace: Option<Em>) {

If this is a multiline item, sets the centered field to true.
    pub(crate) fn with_multiline_centering(mut self) -> Self {

Sets whether this glyph has been stretched as a middle delimiter.
    pub(crate) fn set_mid_stretched(&self, mid_stretched: Option<bool>) {

Sets the stretch configuration for this glyph, marking it as explicit.
    pub(crate) fn set_stretch(&self, mut stretch: Stretch) {

Sets the stretch configuration for this glyph
    pub(crate) fn replace_stretch(&self, stretch: Stretch) {

Updates the vertical stretch info for this glyph.
    pub(crate) fn set_y_stretch(&self, mut info: StretchInfo) {

Updates the stretch info for both axes of this glyph.
    pub(crate) fn update_stretch(&self, info: StretchInfo) {

Sets the reference size for relative stretching on the given axis.
    pub fn set_stretch_relative_to(&self, relative_to: Abs, axis: Axis) {

Sets the font size to use for short-fall calculations on the given axis.
    pub fn set_stretch_font_size(&self, font_size: Abs, axis: Axis) {

Enables the flac OpenType feature for this glyph.
    pub fn set_flac(&self) {

A generic component that bundles a specific math item kind with common
properties and styles.
    #[derive(Debug)]
    pub struct MathComponent<'a> {

The specific kind of math item.
    pub kind: MathKind<'a>,

The properties attached to this component.
    pub props: MathProperties,

The item's styles.
    pub styles: StyleChain<'a>,

The specific kind of a layoutable math item.

Recursive or large variants are boxed.
    #[derive(Debug)]
    pub enum MathKind<'a> {

A group of math items laid out horizontally.
    Group(GroupItem<'a>),

A multiline equation with items pre-split into rows and columns.
    Multiline(MultilineItem<'a>),

A radical (square root or nth root).
    Radical(Box<RadicalItem<'a>>),

An item enclosed in delimiters.
    Fenced(Box<FencedItem<'a>>),

A vertical fraction.
    Fraction(Box<FractionItem<'a>>),

An inline skewed fraction.
    SkewedFraction(Box<SkewedFractionItem<'a>>),

A 2D collection of math items laid out as a table/matrix.
    Table(Box<TableItem<'a>>),

A base with scripts (subscripts/superscripts) and/or limits attached.
    Scripts(Box<ScriptsItem<'a>>),

A base with an accent mark above or below.
    Accent(Box<AccentItem<'a>>),

A base with a line overlaid.
    Cancel(Box<CancelItem<'a>>),

A base with a line drawn above or below.
    Line(Box<LineItem<'a>>),

Grouped prime symbols.
    Primes(Box<PrimesItem>),

A text string.
    Text(TextItem<'a>),

A number.
    Number(NumberItem),

A single glyph (grapheme cluster).
    Glyph(Box<GlyphItem>),

Inline content.
    Box(BoxItem<'a>),

A MathML HTML element.
    Mathml(Box<MathmlItem<'a>>),

External content that needs to be laid out separately.
    External(ExternalItem<'a>),

Shared properties for all layoutable math components.
    #[derive(Debug, Copy, Clone)]
    pub struct MathProperties {

How attachments should be positioned.
    pub(crate) limits: Limits,

The math class.
    pub class: Option<MathClass>,

The current math size.
    pub size: MathSize,

Whether this item is in a cramped style.
    pub cramped: bool,

Whether this item should be ignored for spacing calculations.
    pub(crate) ignorant: bool,

Whether this item should have explicit spaces around it.
    pub(crate) spaced: bool,

The amount of spacing to the left of this item.
    pub lspace: Option<Em>,

The amount of spacing to the right of this item.
    pub rspace: Option<Em>,

Whether this item is at the start of a left-aligned column but
semantically infix.
    pub align_form_infix: bool,

The source span.
    pub span: Span,

Creates properties with an explicit class, avoiding the style lookup.
    fn new(styles: StyleChain, class: Option<MathClass>, span: Span) -> MathProperties {

Creates default properties from the given styles.

This gets the math size from the styles.
    pub fn default(styles: StyleChain, span: Span) -> MathProperties {

Returns the class, using the default normal class if None.
    pub fn class(&self) -> MathClass {

Sets how attachments should be positioned for this item.
    fn with_limits(mut self, limits: Limits) -> Self {

Sets whether this item should be ignored for spacing calculations.
    fn with_ignorant(mut self, ignorant: bool) -> Self {

Sets whether this item should have explicit spaces around it.
    fn with_spaced(mut self, spaced: bool) -> Self {

A group of math items laid out horizontally.
    #[derive(Debug)]
    pub struct GroupItem<'a> {

The items in the group.
    pub items: Vec<MathItem<'a>>,

Creates a new group item.
    pub(crate) fn create(

A multiline equation with items pre-split into rows and columns.
    #[derive(Debug)]
    pub struct MultilineItem<'a> {

The cells, organized by row.

Rows correspond to linebreaks in the source. Columns within each row
correspond to alignment points. All rows are padded to have the same
number of columns.
    pub rows: Vec<AlignedRow<'a>>,

Whether the resulting frame should be aligned on the math axis.

Only used in paged export.
    pub centered: bool,

Creates a new multiline item.
    pub(crate) fn create(

A radical (square root or nth root).
    #[derive(Debug)]
    pub struct RadicalItem<'a> {

The item under the radical symbol.
    pub radicand: MathItem<'a>,

The index for nth roots. `None` for square roots.
    pub index: Option<MathItem<'a>>,

The radical symbol.

Only used in paged export.
    pub sqrt: MathItem<'a>,

Creates a new radical item.
    pub(crate) fn create(

An item enclosed in delimiters.
    #[derive(Debug)]
    pub struct FencedItem<'a> {

The optional opening delimiter.
    pub open: Option<MathItem<'a>>,

The optional closing delimiter.
    pub close: Option<MathItem<'a>>,

The item between the delimiters.
    pub body: FencedBody<'a>,

How the target height for the delimiters should be calculated.

If true, the height for each body item is two times the maximum of its
ascent and descent. If false, the height for each body item is simply
its height.

Only used in paged export.
    pub balanced: bool,

Creates a new fenced item.
    pub(crate) fn create(

A vertical fraction.
    #[derive(Debug)]
    pub struct FractionItem<'a> {

The item in the top part of the fraction.
    pub numerator: MathItem<'a>,

The item in the bottom part of the fraction.
    pub denominator: MathItem<'a>,

Whether to draw a fraction line between the numerator and denominator.
    pub line: bool,

The amount of padding added before and after the fraction.
    pub padding: Em,

Creates a new fraction item.
    pub(crate) fn create(

An inline skewed fraction.
    #[derive(Debug)]
    pub struct SkewedFractionItem<'a> {

The item in the top-left part of the fraction.
    pub numerator: MathItem<'a>,

The item in the bottom-right part of the fraction.
    pub denominator: MathItem<'a>,

The fraction slash symbol.

Only used in paged export.
    pub slash: MathItem<'a>,

Creates a new skewed fraction item.
    pub(crate) fn create(

A 2D collection of math items laid out as a table/matrix.
    #[derive(Debug)]
    pub struct TableItem<'a> {

The cells of the table, organized by row.
    pub cells: Vec<Vec<AlignedRow<'a>>>,

The gap between rows and columns.
    pub gap: Axes<Rel<Abs>>,

Optional augmentation lines to draw.
    pub augment: Option<Augment<Abs>>,

The alignment for cells.
    pub align: FixedAlignment,

How to perform left/right alternation for alignment.
    pub alternator: LeftRightAlternator,

Creates a new table item.
    pub(crate) fn create(

A base with scripts (subscripts/superscripts) and/or limits attached.
    #[derive(Debug)]
    pub struct ScriptsItem<'a> {

The base item.
    pub base: MathItem<'a>,

The top attachment (limit above).
    pub top: Option<MathItem<'a>>,

The bottom attachment (limit below).
    pub bottom: Option<MathItem<'a>>,

The top-left attachment (pre-superscript).
    pub top_left: Option<MathItem<'a>>,

The bottom-left attachment (pre-subscript).
    pub bottom_left: Option<MathItem<'a>>,

The top-right attachment (post-superscript).
    pub top_right: Option<MathItem<'a>>,

The bottom-right attachment (post-subscript).
    pub bottom_right: Option<MathItem<'a>>,

Creates a new scripts item.

The resulting item inherits its math class from the base.
    pub(crate) fn create(

A base with an accent mark above or below.
    #[derive(Debug)]
    pub struct AccentItem<'a> {

The base item.
    pub base: MathItem<'a>,

The accent mark item.
    pub accent: MathItem<'a>,

Whether this is a top or bottom accent.
    pub position: Position,

Whether dotless styles have been added.
    pub dotless: bool,

Whether the item's width should include the accent's width.

Only used in paged export.
    pub exact_frame_width: bool,

Creates a new accent item.

The resulting item inherits its math class from the base.
    pub(crate) fn create(

A base with a line overlaid.
    #[derive(Debug)]
    pub struct CancelItem<'a> {

The base item.
    pub base: MathItem<'a>,

The length of the line.
    pub length: Rel<Abs>,

The stroke for the line.
    pub stroke: FixedStroke,

Whether a cross (two lines) is drawn instead of a single line.
    pub cross: bool,

Whether to invert the angle of the first line.
    pub invert_first_line: bool,

The angle of the line.
    pub angle: Smart<CancelAngle>,

Creates a new cancel item.

The resulting item inherits its math class from the base.
    pub(crate) fn create(

A base with a line drawn above or below.
    #[derive(Debug)]
    pub struct LineItem<'a> {

The base item.
    pub base: MathItem<'a>,

Whether the line is drawn above or below the base.
    pub position: Position,

Creates a new line item.

The resulting item inherits its math class from the base.
    pub(crate) fn create(

The prime character used by [`PrimesItem`].
    pub const PRIME_CHAR: char = '′';

Grouped prime symbols.

This is for more than four prime symbols, since there are only dedicated
Unicode codepoints up to four.
    #[derive(Debug)]
    pub struct PrimesItem {

The number of primes to display. Always at least five.
    pub count: usize,

Creates a new primes item.
    pub(crate) fn create<'a>(count: usize, styles: StyleChain<'a>) -> MathItem<'a> {

A text string.
    #[derive(Debug)]
    pub struct TextItem<'a> {

The text content.
    pub text: EcoString,

The item's locator.
    pub locator: Locator<'a>,

Creates a new text item.

The resulting item is spaced and has alphabetic math class.
    pub(crate) fn create(

A number.
    #[derive(Debug)]
    pub struct NumberItem {

The number's text content.
    pub text: EcoString,

Creates a new number item.
    pub(crate) fn create<'a>(

A single glyph (grapheme cluster).
    #[derive(Debug)]
    pub struct GlyphItem {

The text content.
    pub text: EcoString,

The math class to use for layout.

When the math class is large, the glyph is centered vertically and, in
display style, stretched vertically. This value is not necessarily the
same as the item's associated `MathProperties::class`, which is used
for determining spacing between items.
    pub class: MathClass,

How the glyph should be stretched.
    pub stretch: Cell<Stretch>,

Whether this glyph has been stretched as a middle delimiter.
    pub mid_stretched: Cell<Option<bool>>,

Whether to apply the flac OpenType feature.
    pub flac: Cell<bool>,

Creates a new glyph item.

The `dtls` parameter indicates that a dotless character was converted
to its non-dotless version.
    pub(crate) fn create<'a>(

Inline content.
    #[derive(Debug)]
    pub struct BoxItem<'a> {

The [`BoxElem`] to layout.
    pub elem: &'a Packed<BoxElem>,

The item's locator.
    pub locator: Locator<'a>,

Creates a new box item.

The resulting item is spaced.
    pub(crate) fn create(

A MathML HTML element with resolved children.
    #[derive(Debug)]
    pub struct MathmlItem<'a> {

The original MathML HTML element content.

This is always a `HtmlElem`.
    pub elem: &'a Content,

The element's resolved IR body.
    pub body: Option<MathItem<'a>>,

Creates a new MathML HTML element item.
    pub(crate) fn create(

External content that needs to be laid out separately.
    #[derive(Debug)]
    pub struct ExternalItem<'a> {

The content to layout externally.
    pub content: &'a Content,

The item's locator.
    pub locator: Locator<'a>,

Creates a new external item.

The resulting item is spaced and, if the content is a [`PlaceElem`], is
ignorant.
    pub(crate) fn create(

Shared sizing information for split fence segments.
    #[derive(Debug)]
    pub struct SharedFenceSizing<'a> {

The body items of all fence segments.
    items: Vec<MathItem<'a>>,

Relative to height for stretch size calculation.
    relative_to: Cell<Option<Abs>>,

The fence's styles.
    styles: StyleChain<'a>,

Creates a new shared sizing information.
    pub(crate) fn new(items: Vec<MathItem<'a>>, styles: StyleChain<'a>) -> Rc<Self> {

Retrieves or sets the relative to height by applying `f` to the body
items.
    pub fn try_get_or_update(

The body of a [`FencedItem`].
    #[derive(Debug)]
    pub enum FencedBody<'a> {

Owned body.
    Owned(MathItem<'a>),

Shared body stored in [`SharedFenceSizing`].
    Shared { index: usize, sizing: Rc<SharedFenceSizing<'a>> },

Shared sizing info for split fence segments.
    pub fn sizing(&self) -> Option<&SharedFenceSizing<'a>> {

Stretch configuration for a glyph on both axes.
    #[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
    pub struct Stretch(Axes<Option<StretchInfo>>);

Creates a new empty stretch configuration.
    pub(crate) fn new() -> Self {

Adds horizontal stretch information.
    pub(crate) fn with_x(mut self, info: StretchInfo) -> Self {

Adds vertical stretch information.
    pub(crate) fn with_y(mut self, info: StretchInfo) -> Self {

Updates stretch info for both axes, combining with existing info and
marking them as explicit.
    pub(crate) fn update(mut self, mut info: StretchInfo) -> Self {

Sets the reference size for relative stretching on the given axis.

Only sets the value if not already set.
    pub(crate) fn relative_to(mut self, relative_to: Abs, axis: Axis) -> Self {

Sets the font size for short-fall calculations on the given axis.

Only sets the value if not already set.
    pub(crate) fn font_size(mut self, font_size: Abs, axis: Axis) -> Self {

Returns the stretch info for the given axis, if any.
    pub fn resolve(mut self, axis: Axis) -> Option<StretchInfo> {

Returns the user-requested stretch target for the given axis, if any.
    pub fn resolve_requested(self, axis: Axis) -> Option<Rel<Length>> {

Whether the stretch along the given axis should be represented
explicitly.
    pub fn is_explicit(self, axis: Axis) -> bool {

Information about how to stretch a glyph on one axis.
    #[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
    pub struct StretchInfo {

The target size to stretch to.
    pub target: Rel<Abs>,

A buffer to store the latest stretch added, in case it needs to be
relative to something else.
    buffer: Option<Rel<Abs>>,

Whether this stretch is explicit. That is, the stretch was not from a
large operator in display math.
    pub(crate) explicit: bool,

The user-requested stretch target, if any.
    pub(crate) requested_target: Option<Rel<Length>>,

The short-fall amount for glyph assembly.
    pub short_fall: Em,

The reference size for relative targets.

Only used in paged export.
    pub relative_to: Option<Abs>,

The font size to use for short-fall.

Only used in paged export.
    pub font_size: Option<Abs>,

Creates new stretch info with the given target and short-fall.
    pub(crate) fn new(target: Rel<Abs>, short_fall: Em) -> Self {

Creates stretch info from a user-specified size.
    pub(crate) fn from_size(size: Rel<Length>, short_fall: Em, font_size: Abs) -> Self {

A marker representing the positioning of something above or below a base.
    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
    pub enum Position {

Placed above the base.
    Above,

Placed below the base.
    Below,


## math/ir/mod.rs

Resolves an equation's body into a [`MathItem`].

The returned `MathItem` has the same lifetime as the provided arenas.
    #[typst_macros::time(name = "math ir creation")]
    pub fn resolve_equation<'a>(


## math/ir/multiline.rs

A row split at alignment points into grouped (single-item) columns.
    #[derive(Debug)]
    pub struct AlignedRow<'a>(Vec<MathItem<'a>>);

Create a row from aligned columns.
    pub(crate) fn new(columns: Vec<MathItem<'a>>) -> Self {

The number of columns in this row.
    pub fn len(&self) -> usize {

Whether this row is empty.
    pub fn is_empty(&self) -> bool {

Pad the row with empty group items until its length reaches `length`.
    pub(super) fn pad_to(&mut self, length: usize, styles: StyleChain<'a>) {

Returns an iterator over references to the math items.
    pub fn iter(&self) -> std::slice::Iter<'_, MathItem<'a>> {

Returns a reference to the item at the given index.
    pub fn get(&self, index: usize) -> Option<&MathItem<'a>> {

Splits a fenced item's body by alignment points and linebreaks into
segments.
    pub(super) fn expand_multiline_fence<'a>(

Splits preprocessed items at alignment point markers into columns, marking
items which should have their spacing moved in different columns of a
(right-aligned, left-aligned) pair to the right-aligned column.
    pub(crate) fn split_at_align<'a, I>(items: I, styles: StyleChain<'a>) -> AlignedRow<'a>


## math/ir/process.rs

The result of processing items for grouping.
    pub(crate) enum GroupResult<'a> {

Linebreaks weren't present and alignment points were pruned giving plain
items.
    Flat(Vec<MathItem<'a>>),

Linebreaks were present, and items are split into padded rows and
alignment columns.
    Multiline(Vec<AlignedRow<'a>>),

Processes raw items for grouping.

The `closing` parameter indicates whether a closing delimiter follows the
items. The `pad` parameter indicates whether, when linebreaks are present,
the resulting rows should be padded to have the same length. The `split`
parameter indicates whether alignment points should split the items into
columns, even when no linebreaks are present.
    pub(crate) fn process_group<'a, I>(

The result of processing items for a table cell.
    pub(crate) struct TableCellResult<'a> {

Linebreaks stripped, and items split at alignment points.
    pub sub_columns: AlignedRow<'a>,

Whether the original input contained any linebreaks.
    pub had_linebreaks: bool,

Processes raw items for a table cell.
    pub(crate) fn process_table_cell<'a, I>(

Internal result of the preprocessing logic.
    struct Preprocessed<'a> {

Takes the given [`RawMathItem`]s and processes the spacing between them.

The `closing` parameter indicates whether a closing delimiter follows the
items. The `strip_linebreaks` parameter indicates whether linebreaks should
be discarded.

The behavior of spacing around alignment points is subtle and differs from
the `align` environment in amsmath. The current policy is:
> always put the correct spacing between items separated by an alignment
> point, and move the spacing between items in different columns of a
> (right-aligned, left-aligned) pair to the right-aligned column

This is handled in the [`split_at_align`] function.
    fn preprocess<'a, I>(items: I, closing: bool, strip_linebreaks: bool) -> Preprocessed<'a>

Computes the spacing between two adjacent math items.
    fn spacing<'a>(

A wrapper around `SmallVec<[RawMathItem; 8]>` that ignores ignorant items in
some access methods.
    struct MathBuffer<'a>(SmallVec<[RawMathItem<'a>; 8]>);

Creates a new buffer with the given capacity.
    fn with_capacity(size: usize) -> Self {

Returns a mutable reference to the last non-ignorant item.
    fn last_mut(&mut self) -> Option<&mut RawMathItem<'a>> {

Returns the physical index of the last non-ignorant item.
    fn last_index(&self) -> Option<usize> {


## math/ir/resolve.rs

Base styles chained to the style chain for text items.
    static TEXT_BASE_LOCAL_STYLES: LazyLock<[LazyHash<Style>; 3]> = LazyLock::new(|| {

The math IR builder.
    pub(crate) struct MathResolver<'a, 'v, 'e> {

External engine.
    engine: &'v mut Engine<'e>,

External locator.
    locator: SplitLocator<'a>,

External arenas for bump allocation.
    arenas: &'a Arenas,

The working buffer of resolved items.
    items: Vec<RawMathItem<'a>>,

Create a new math builder.
    pub(crate) fn new(

Lifetime-extends some styles.
    fn store_styles(&self, styles: impl Into<Styles>) -> &'a Styles {

Lifetime-extends a style chain and chains a style onto it.
    fn chain_styles(

Lifetime-extends some style chain.
    fn store_chain<'c>(&self, styles: StyleChain<'c>) -> &'a StyleChain<'c> {

Lifetime-extends some content.
    fn store(&self, content: Content) -> &'a Content {

Push an item.
    fn push(&mut self, item: impl Into<RawMathItem<'a>>) {

Resolve the given element and return the start index of the resulting
[`RawMathItem`]s.
    fn resolve_into_items(

Resolve the given element and return the result as a [`MathItem`].
    pub(crate) fn resolve_into_item(

Resolve arbitrary content.
    fn resolve_into_self(

Resolves a leaf element resulting from realization.
    fn resolve_realized<'a, 'v, 'e>(

Resolves a MathML HTML element.
    fn resolve_mathml<'a, 'v, 'e>(

Resolves horizontal spacing.
    fn resolve_h(

Resolves text content.
    fn resolve_text<'a, 'v, 'e>(

Resolves a symbol element into glyph items.

Each grapheme cluster in the symbol becomes a separate glyph item.
    fn resolve_symbol<'a, 'v, 'e>(

Resolves an accent element.

The base is resolved in cramped style if the accent is above.
    fn resolve_accent<'a, 'v, 'e>(

Resolves an attach element.

Deals with primes, merges nested attachements, and decides the final
positioning based on limits/scripts.
    fn resolve_attach<'a, 'v, 'e>(

This is a mutable stack-allocated linked list used for attachment merging.

Consider: `attach(attach(attach(a, t: 1), b: 2), t: 3, b: 4)`.
We would like this to become `attach(attach(a, t: 1, b: 2), t: 3, b: 4)`.

However if we only consider attachments in adjacent levels, we won't merge
`b:4` inward because `b:2` is already present (but we will merge `t:3` in).
But at the next step `b:2` would merge inwards, leaving us with the sorry
state of `attach(attach(attach(a, t: 1, b: 2), t: 3), b: 4)` with `t:3` and
`b:4` separated, despite originally starting at the same level!

So for correct handling we need a proper list of attachments, for which I am
using a stack-allocated linked list to avoid allocations and because it's
relatively straightforward.

Unfortunately, this does require the complication of interior mutability,
i.e. the `Cell` type, due to lifetime variance. See the linked section of
"Learning Rust With Entirely Too Many Linked Lists" for more explanation:
<https://rust-unofficial.github.io/too-many-lists/infinity-stack-allocated.html>
    enum AttachmentList<'a> {

We use `Option<Content>` instead of just `Content` to allow for the
"unmerging" operation used by primes in tr position.
    data: Cell<Option<Content>>,

Recursively resolve the base of an `AttachElem`, merging outer attachments
inwards.
    fn resolve_inner_attach<'a, 'v, 'e>(

Resolves grouped primes.
    fn resolve_primes<'a, 'v, 'e>(

Resolves a scripts element.
    fn resolve_scripts<'a, 'v, 'e>(

Resolves a limits element.
    fn resolve_limits<'a, 'v, 'e>(

Resolves a stretch element.
    fn resolve_stretch<'a, 'v, 'e>(

Resolves a cancel element.
    fn resolve_cancel<'a, 'v, 'e>(

Resolves a fraction element.
    fn resolve_frac<'a, 'v, 'e>(

Resolves a binomial element.
    fn resolve_binom<'a, 'v, 'e>(

Resolve a vertical fraction or binomial.
    fn resolve_vertical_frac_like<'a, 'v, 'e>(

Resolves a skewed (inline) fraction.
    fn resolve_skewed_frac<'a, 'v, 'e>(

Resolves a left/right element.
    fn resolve_lr<'a, 'v, 'e>(

Resolves a middle element (in a left/right element).
    fn resolve_mid<'a, 'v, 'e>(

Resolves a vector element.
    fn resolve_vec<'a, 'v, 'e>(

Resolves a matrix element.
    fn resolve_mat<'a, 'v, 'e>(

Resolves a cases element.
    fn resolve_cases<'a, 'v, 'e>(

Resolves the inner contents of a matrix, vector, or cases.

The contents of the cells are resolved in denominator style.
    #[allow(clippy::too_many_arguments)]
    fn resolve_cells<'a, 'v, 'e>(

Resolves the delimiters around the body of a vector, matrix, or cases.
    fn resolve_delimiters<'a, 'v, 'e>(

Resolves a class element.
    fn resolve_class<'a, 'v, 'e>(

Resolves an operator element.
    fn resolve_op<'a, 'v, 'e>(

Resolves a root (radical) element.

The radicand is resolved in cramped style, and the index in
scriptscript size and cramped style.
    fn resolve_root<'a, 'v, 'e>(

Resolves an under line element.
    fn resolve_underline<'a, 'v, 'e>(

Resolves an over line element.

The base is resolved in cramped style.
    fn resolve_overline<'a, 'v, 'e>(

Resolves an unde rbrace element.
    fn resolve_underbrace<'a, 'v, 'e>(

Resolves an over brace element.
    fn resolve_overbrace<'a, 'v, 'e>(

Resolves an under bracket element.
    fn resolve_underbracket<'a, 'v, 'e>(

Resolves an over bracket element.
    fn resolve_overbracket<'a, 'v, 'e>(

Resolves an under parenthesis element.
    fn resolve_underparen<'a, 'v, 'e>(

Resolves an over parenthesis element.
    fn resolve_overparen<'a, 'v, 'e>(

Resolves an under shell element.
    fn resolve_undershell<'a, 'v, 'e>(

Resolves an over shell element.
    fn resolve_overshell<'a, 'v, 'e>(

Resolves an over- or underbrace-like object.

It is resolved as an accent, nested inside a scripts item if there is an
annotation.
    fn resolve_underoverspreader<'a, 'v, 'e>(


## math/lr.rs

How much less high scaled delimiters can be than what they wrap.
    pub const DELIM_SHORT_FALL: Em = Em::new(0.1);

Scales delimiters.

While matched delimiters scale by default, this can be used to scale
unmatched delimiters and to control the delimiter scaling more precisely.
    #[elem(title = "Left/Right", Mathy)]
    pub struct LrElem {

The size of the brackets, relative to the height of the wrapped content.
    #[default(Rel::one())]
    pub size: Rel<Length>,

The delimited content, including the delimiters.
    #[required]
    #[parse(
    let mut arguments = args.all::<Content>()?.into_iter();
    let mut body = arguments.next().unwrap_or_default();
    arguments.for_each(|arg| body += SymbolElem::packed(',') + arg);
    body
    )]
    pub body: Content,

Scales delimiters vertically to the nearest surrounding `{lr()}` group.

```example
$ { x mid(|) sum_(i=1)^n w_i abs(f_i (x)) < 1 } $
```
    #[elem(Mathy)]
    pub struct MidElem {

The content to be scaled.
    #[required]
    pub body: Content,

Floors an expression.

```example
$ floor(x/2) $
```
    #[func]
    pub fn floor(

The size of the brackets, relative to the height of the wrapped content.

Default: The current value of @math.lr.size[`lr.size`].
    #[named]
    size: Option<Rel<Length>>,

The expression to floor.
    body: Content,

Ceils an expression.

```example
$ ceil(x/2) $
```
    #[func]
    pub fn ceil(

The size of the brackets, relative to the height of the wrapped content.

Default: The current value of @math.lr.size[`lr.size`].
    #[named]
    size: Option<Rel<Length>>,

The expression to ceil.
    body: Content,

Rounds an expression.

```example
$ round(x/2) $
```
    #[func]
    pub fn round(

The size of the brackets, relative to the height of the wrapped content.

Default: The current value of @math.lr.size[`lr.size`].
    #[named]
    size: Option<Rel<Length>>,

The expression to round.
    body: Content,

Takes the absolute value of an expression.

```example
$ abs(x/2) $
```
    #[func]
    pub fn abs(

The size of the brackets, relative to the height of the wrapped content.

Default: The current value of @math.lr.size[`lr.size`].
    #[named]
    size: Option<Rel<Length>>,

The expression to take the absolute value of.
    body: Content,

Takes the norm of an expression.

```example
$ norm(x/2) $
```
    #[func]
    pub fn norm(

The size of the brackets, relative to the height of the wrapped content.

Default: The current value of @math.lr.size[`lr.size`].
    #[named]
    size: Option<Rel<Length>>,

The expression to take the norm of.
    body: Content,

Gets the Left/Right wrapper function corresponding to a symbol value, if
any.
    pub fn get_lr_wrapper_func(value: &str) -> Option<Func> {

The delimiter pairings supported for use as callable symbols.
    const DELIMS: &[(char, char)] = &[

Lazily created left/right wrapper functions.
    static FUNCS: LazyLock<HashMap<char, NativeFuncData>> = LazyLock::new(|| {

Creates metadata for an L/R wrapper function.
    fn create_lr_func_data(left: char, right: char, bump: &'static Bump) -> NativeFuncData {

Creates parameter signature metadata for an L/R function.
    fn create_lr_param_info() -> Vec<NativeParamInfo> {

Creates an L/R element with the given delimiters.
    fn delimited(


## math/matrix.rs

A column vector.

Content in the vector's elements can be aligned with the
@math.vec.align[`align`] parameter, or the `&` symbol.

This function is for typesetting vector components. To typeset a symbol that
represents a vector, @math.accent[`arrow`] and @math.bold[`bold`] are
commonly used.

= Example <example>
```example
$ vec(a, b, c) dot vec(1, 2, 3)
    = a + 2b + 3c $
```
    #[elem(title = "Vector", Mathy)]
    pub struct VecElem {

The delimiter to use.

Can be a single character specifying the left delimiter, in which case
the right delimiter is inferred. Otherwise, can be an array containing a
left and a right delimiter.

```example
#set math.vec(delim: "[")
$ vec(1, 2) $
```
    #[default(DelimiterPair::PAREN)]
    pub delim: DelimiterPair,

The horizontal alignment that each element should have.

```example
#set math.vec(align: right)
$ vec(-1, 1, -1) $
```
    #[default(HAlignment::Center)]
    pub align: HAlignment,

The gap between elements.

```example
#set math.vec(gap: 1em)
$ vec(1, 2) $
```
    #[default(DEFAULT_ROW_GAP.into())]
    pub gap: Rel<Length>,

The elements of the vector.
    #[variadic]
    pub children: Vec<Content>,

A matrix.

The elements of a row should be separated by commas, while the rows
themselves should be separated by semicolons. The semicolon syntax merges
preceding arguments separated by commas into an array. You can also use this
special syntax of math function calls to define custom functions that take
2D data.

Content in cells can be aligned with the @math.mat.align[`align`] parameter,
or content in cells that are in the same row can be aligned with the `&`
symbol.

= Example <example>
```example
$ mat(
  1, 2, ..., 10;
  2, 2, ..., 10;
  dots.v, dots.v, dots.down, dots.v;
  10, 10, ..., 10;
) $
```
    #[elem(title = "Matrix", Mathy)]
    pub struct MatElem {

The delimiter to use.

Can be a single character specifying the left delimiter, in which case
the right delimiter is inferred. Otherwise, can be an array containing a
left and a right delimiter.

```example
#set math.mat(delim: "[")
$ mat(1, 2; 3, 4) $
```
    #[default(DelimiterPair::PAREN)]
    pub delim: DelimiterPair,

The horizontal alignment that each cell should have.

```example
#set math.mat(align: right)
$ mat(-1, 1, 1; 1, -1, 1; 1, 1, -1) $
```
    #[default(HAlignment::Center)]
    pub align: HAlignment,

Draws augmentation lines in a matrix.

- `{none}`: No lines are drawn.
- A single number: A vertical augmentation line is drawn after the
  specified column number. Negative numbers start from the end.
- A dictionary: With a dictionary, multiple augmentation lines can be
  drawn both horizontally and vertically. Additionally, the style of the
  lines can be set. The dictionary can contain the following keys:
  - `hline`: The offsets at which horizontal lines should be drawn. For
    example, an offset of `2` would result in a horizontal line being
    drawn after the second row of the matrix. Accepts either an integer
    for a single line, or an array of integers for multiple lines. Like
    for a single number, negative numbers start from the end.
  - `vline`: The offsets at which vertical lines should be drawn. For
    example, an offset of `2` would result in a vertical line being
    drawn after the second column of the matrix. Accepts either an
    integer for a single line, or an array of integers for multiple
    lines. Like for a single number, negative numbers start from the
    end.
  - `stroke`: How to @stroke[stroke] the line. If set to `{auto}`, takes
    on a thickness of 0.05 em and square line caps.

#example(
  title: "Basic usage",
  ```
  $ mat(1, 0, 1; 0, 1, 2; augment: #2) $
  // Equivalent to:
  $ mat(1, 0, 1; 0, 1, 2; augment: #(-1)) $
  ```
)

#example(
  title: "Customizing the augmentation line",
  ```
  $ mat(0, 0, 0; 1, 1, 1; augment: #(hline: 1, stroke: 2pt + green)) $
  ```
)
    #[fold]
    pub augment: Option<Augment>,

The gap between rows and columns.

This is a shorthand to set `row-gap` and `column-gap` to the same value.

```example
#set math.mat(gap: 1em)
$ mat(1, 2; 3, 4) $
```
    #[external]
    pub gap: Rel<Length>,

The gap between rows.

```example
#set math.mat(row-gap: 1em)
$ mat(1, 2; 3, 4) $
```
    #[parse(
    let gap = args.named("gap")?;
    args.named("row-gap")?.or(gap)
    )]
    #[default(DEFAULT_ROW_GAP.into())]
    pub row_gap: Rel<Length>,

The gap between columns.

```example
#set math.mat(column-gap: 1em)
$ mat(1, 2; 3, 4) $
```
    #[parse(args.named("column-gap")?.or(gap))]
    #[default(DEFAULT_COL_GAP.into())]
    pub column_gap: Rel<Length>,

An array of arrays with the rows of the matrix.

```example
#let data = ((1, 2, 3), (4, 5, 6))
#let matrix = math.mat(..data)
$ v := matrix $
```
    #[variadic]
    #[parse(
    let mut rows = vec![];
    let mut width = 0;
    
    let values = args.all::<Spanned<Value>>()?;
    if values.iter().any(|spanned| matches!(spanned.v, Value::Array(_))) {
    for Spanned { v, span } in values {
    let array = v.cast::<Array>().at(span)?;
    let row: Vec<_> = array.into_iter().map(Value::display).collect();
    width = width.max(row.len());
    rows.push(row);
    }
    } else {
    rows = vec![values.into_iter().map(|spanned| spanned.v.display()).collect()];
    }
    
    for row in &mut rows {
    if row.len() < width {
    row.resize(width, Content::empty());
    }
    }
    
    rows
    )]
    pub rows: Vec<Vec<Content>>,

A case distinction.

Content across different branches can be aligned with the `&` symbol.

= Example <example>
```example
$ f(x, y) := cases(
  1 "if" (x dot y)/2 <= 0,
  2 "if" x "is even",
  3 "if" x in NN,
  4 "else",
) $
```
    #[elem(Mathy)]
    pub struct CasesElem {

The delimiter to use.

Can be a single character specifying the left delimiter, in which case
the right delimiter is inferred. Otherwise, can be an array containing a
left and a right delimiter.

```example
#set math.cases(delim: "[")
$ x = cases(1, 2) $
```
    #[default(DelimiterPair::BRACE)]
    pub delim: DelimiterPair,

Whether the direction of cases should be reversed.

```example
#set math.cases(reverse: true)
$ cases(1, 2) = x $
```
    #[default(false)]
    pub reverse: bool,

The gap between branches.

```example
#set math.cases(gap: 1em)
$ x = cases(1, 2) $
```
    #[default(DEFAULT_ROW_GAP.into())]
    pub gap: Rel<Length>,

The branches of the case distinction.
    #[variadic]
    pub children: Vec<Content>,

A delimiter is a single character that is used to delimit a matrix, vector
or cases. The character has to be a Unicode codepoint tagged as a math
"opening", "closing" or "fence".

Typically, the delimiter is stretched to fit the height of whatever it
delimits.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Delimiter(Option<char>);

A pair of delimiters (one closing, one opening) used for matrices, vectors
and cases.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct DelimiterPair {

The delimiter's opening character.
    pub fn open(self) -> Option<char> {

The delimiter's closing character.
    pub fn close(self) -> Option<char> {

Parameters specifying how augmentation lines
should be drawn on a matrix.
    #[derive(Debug, Default, Clone, PartialEq, Hash)]
    pub struct Augment<T: Numeric = Length> {

The offsets at which augmentation lines should be drawn on a matrix.
    #[derive(Debug, Default, Clone, Eq, PartialEq, Hash)]
    pub struct AugmentOffsets(pub SmallVec<[isize; 1]>);


## math/mod.rs

Create a module with all math definitions.
    pub fn module() -> Module {

Trait for recognizing math elements and auto-wrapping them in equations.
    pub trait Mathy {}

A math alignment point: `&`, `&&`.
    #[elem(title = "Alignment Point", Mathy)]
    pub struct AlignPointElem {}

Get the globally shared alignment point element.
    pub fn shared() -> &'static Content {

Forced use of a certain math class.

This is useful to treat certain symbols as if they were of a different
class, e.g. to make a symbol behave like a relation. The class of a symbol
defines the way it is laid out, including spacing around it, and how its
scripts are attached by default. Note that the latter can always be
overridden using @math.limits[`{limits}`] and @math.scripts[`{scripts}`].

= Example <example>
```example
#let loves = math.class(
  "relation",
  sym.suit.heart,
)

$x loves y and y loves 5$
```
    #[elem(Mathy)]
    pub struct ClassElem {

The class to apply to the content.
    #[required]
    pub class: MathClass,

The content to which the class is applied.
    #[required]
    pub body: Content,

An iterator that alternates between the `Left` and `Right` values, if the
initial value is not `None`.
    #[derive(Debug, Copy, Clone, Eq, PartialEq)]
    pub enum LeftRightAlternator {

Resolve a prioritized iterator over the font families for math.
    pub fn families(styles: StyleChain<'_>) -> impl Iterator<Item = &'_ FontFamily> + Clone {


## math/op.rs

A text operator in an equation.

= Example <example>
```example
$ tan x = (sin x)/(cos x) $
$ op("custom",
     limits: #true)_(n->oo) n $
```

= #short-or-long[Predefined][Predefined Operators] <predefined>
Typst predefines the operators `arccos`, `arcsin`, `arctan`, `arg`, `cos`,
`cosh`, `cot`, `coth`, `csc`, `csch`, `ctg`, `deg`, `det`, `dim`, `exp`,
`gcd`, `lcm`, `hom`, `id`, `im`, `inf`, `ker`, `lg`, `lim`, `liminf`,
`limsup`, `ln`, `log`, `max`, `min`, `mod`, `Pr`, `sec`, `sech`, `sin`,
`sinc`, `sinh`, `sup`, `tan`, `tanh`, `tg` and `tr`.
    #[elem(title = "Text Operator", Mathy)]
    pub struct OpElem {

The operator's text.
    #[required]
    pub text: Content,

Whether the operator should show attachments as limits in display mode.
    #[default(false)]
    pub limits: bool,


## math/root.rs

A square root.

```example
$ sqrt(3 - 2 sqrt(2)) = sqrt(2) - 1 $
```
    #[func(title = "Square Root")]
    pub fn sqrt(

The expression to take the square root of.
    radicand: Content,

A general root.

```example
$ root(3, x) $
```
    #[elem(Mathy)]
    pub struct RootElem {

Which root of the radicand to take.
    #[positional]
    pub index: Option<Content>,

The expression to take the root of.
    #[required]
    pub radicand: Content,


## math/style.rs

Bold font style in math.

```example
$ bold(A) := B^+ $
```
    #[func(keywords = ["mathbf"])]
    pub fn bold(

The content to style.
    body: Content,

Upright (non-italic) font style in math.

```example
$ upright(A) != A $
```
    #[func(keywords = ["mathup"])]
    pub fn upright(

The content to style.
    body: Content,

Italic font style in math.

For roman letters and greek lowercase letters, this is already the default.
    #[func(keywords = ["mathit"])]
    pub fn italic(

The content to style.
    body: Content,

Serif (roman) font style in math.

This is already the default.
    #[func(keywords = ["mathrm"])]
    pub fn serif(

The content to style.
    body: Content,

Sans-serif font style in math.

```example
$ sans(A B C) $
```
    #[func(title = "Sans Serif", keywords = ["mathsf"])]
    pub fn sans(

The content to style.
    body: Content,

Calligraphic (chancery) font style in math.

```example
Let $cal(P)$ be the set of ...
```

This is the default calligraphic/script style for most math fonts. See
@math.scr[`scr`] for more on how to get the other style (roundhand).
    #[func(title = "Calligraphic", keywords = ["mathcal", "chancery"])]
    pub fn cal(

The content to style.
    body: Content,

Script (roundhand) font style in math.

```example
$scr(L)$ is not the set of linear
maps $cal(L)$.
```

There are two ways that fonts can support differentiating `cal` and `scr`.
The first is using Unicode variation sequences. This works out of the box in
Typst, however only a few math fonts currently support this.

The other way is using @text.features[font features]. For example, the
roundhand style might be available in a font through the
_@text.stylistic-set[stylistic set] 1_ (`ss01`) feature. To use it in Typst,
you could then define your own version of `scr` like in the example below.

#example(
  title: "Recreation using stylistic set 1",
  ```
  #let scr(it) = text(
    stylistic-set: 1,
    $cal(it)$,
  )

  We establish $cal(P) != scr(P)$.
  ```
)
    #[func(title = "Script Style", keywords = ["mathscr", "roundhand"])]
    pub fn scr(

The content to style.
    body: Content,

Fraktur font style in math.

```example
$ frak(P) $
```
    #[func(title = "Fraktur", keywords = ["mathfrak"])]
    pub fn frak(

The content to style.
    body: Content,

Monospace font style in math.

```example
$ mono(x + y = z) $
```
    #[func(title = "Monospace", keywords = ["mathtt"])]
    pub fn mono(

The content to style.
    body: Content,

Blackboard bold (double-struck) font style in math.

For uppercase latin letters, blackboard bold is additionally available
through @sym[symbols] of the form `NN` and `RR`.

```example
$ bb(b) $
$ bb(N) = NN $
$ f: NN -> RR $
```
    #[func(title = "Blackboard Bold", keywords = ["mathbb"])]
    pub fn bb(

The content to style.
    body: Content,

Forced display style in math.

This is the normal size for block equations.

```example
$sum_i x_i/2 = display(sum_i x_i/2)$
```
    #[func(title = "Display Size", keywords = ["displaystyle"])]
    pub fn display(

The content to size.
    body: Content,

Whether to impose a height restriction for exponents, like regular sub-
and superscripts do.
    #[named]
    #[default(false)]
    cramped: bool,

Forced inline (text) style in math.

This is the normal size for inline equations.

```example
$ sum_i x_i/2
    = inline(sum_i x_i/2) $
```
    #[func(title = "Inline Size", keywords = ["textstyle"])]
    pub fn inline(

The content to size.
    body: Content,

Whether to impose a height restriction for exponents, like regular sub-
and superscripts do.
    #[named]
    #[default(false)]
    cramped: bool,

Forced script style in math.

This is the smaller size used in powers or sub- or superscripts.

```example
$sum_i x_i/2 = script(sum_i x_i/2)$
```
    #[func(title = "Script Size", keywords = ["scriptstyle"])]
    pub fn script(

The content to size.
    body: Content,

Whether to impose a height restriction for exponents, like regular sub-
and superscripts do.
    #[named]
    #[default(true)]
    cramped: bool,

Forced second script style in math.

This is the smallest size, used in second-level sub- and superscripts
(script of the script).

```example
$sum_i x_i/2 = sscript(sum_i x_i/2)$
```
    #[func(title = "Script-Script Size", keywords = ["scriptscriptstyle"])]
    pub fn sscript(

The content to size.
    body: Content,

Whether to impose a height restriction for exponents, like regular sub-
and superscripts do.
    #[named]
    #[default(true)]
    cramped: bool,

The size of elements in an equation.

See the TeXbook p. 141.

In MathML Core the attributes `displaystyle` and `scriptlevel` correspond
to the CSS properties `math-style` and `math-depth`.
- `displaystyle="true"` is equivalent to `math-style: normal`
- `displaystyle="false"` is equivalent to `math-style: compact`
- `scriptlevel="n"` is equivalent to `math-depth: n`
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash, Cast)]
    pub enum MathSize {

Second-level sub- and superscripts.

This is equivalent (in MathML Core) to `displaystyle` and `scriptlevel`
as `false` and `2`.
    ScriptScript,

Sub- and superscripts.

This is equivalent (in MathML Core) to `displaystyle` and `scriptlevel`
as `false` and `1`.
    Script,

Math in text.

This is equivalent (in MathML Core) to `displaystyle` and `scriptlevel`
as `false` and `0`.
    Text,

Math on its own line.

This is equivalent (in MathML Core) to `displaystyle` and `scriptlevel`
as `true` and `0`.
    Display,

Sets flac OpenType feature.
    pub fn style_flac() -> LazyHash<Style> {

Sets dtls OpenType feature.
    pub fn style_dtls() -> LazyHash<Style> {

Styles something as cramped.

This is equivalent (in MathML Core) to the following CSS:
```css
math-shift: compact;
```
    pub fn style_cramped() -> LazyHash<Style> {

The style for superscripts in the current style.

This is equivalent (in MathML Core) to the following CSS:
```css
math-style: compact;
math-depth: add(1);
```
    pub fn style_for_superscript(styles: StyleChain) -> LazyHash<Style> {

The style for subscripts in the current style.

This is equivalent (in MathML Core) to the following CSS:
```css
math-style: compact;
math-depth: add(1);
math-shift: compact;
```
    pub fn style_for_subscript(styles: StyleChain) -> [LazyHash<Style>; 2] {

The style for numerators in the current style.

This is equivalent (in MathML Core) to the following CSS:
```css
math-style: compact;
math-depth: auto-add;
```
    pub fn style_for_numerator(styles: StyleChain) -> LazyHash<Style> {

The style for denominators in the current style.

This is equivalent (in MathML Core) to the following CSS:
```css
math-style: compact;
math-depth: auto-add;
math-shift: compact;
```
    pub fn style_for_denominator(styles: StyleChain) -> [LazyHash<Style>; 2] {


## math/underover.rs

A horizontal line under content.

```example
$ underline(1 + 2 + ... + 5) $
```
    #[elem(Mathy)]
    pub struct UnderlineElem {

The content above the line.
    #[required]
    pub body: Content,

A horizontal line over content.

```example
$ overline(1 + 2 + ... + 5) $
```
    #[elem(Mathy)]
    pub struct OverlineElem {

The content below the line.
    #[required]
    pub body: Content,

A horizontal brace under content, with an optional annotation below.

```example
$ underbrace(0 + 1 + dots.c + n, n + 1 "numbers") $
```
    #[elem(Mathy)]
    pub struct UnderbraceElem {

The content above the brace.
    #[required]
    pub body: Content,

The optional content below the brace.
    #[positional]
    pub annotation: Option<Content>,

A horizontal brace over content, with an optional annotation above.

```example
$ overbrace(0 + 1 + dots.c + n, n + 1 "numbers") $
```
    #[elem(Mathy)]
    pub struct OverbraceElem {

The content below the brace.
    #[required]
    pub body: Content,

The optional content above the brace.
    #[positional]
    pub annotation: Option<Content>,

A horizontal bracket under content, with an optional annotation below.

```example
$ underbracket(0 + 1 + dots.c + n, n + 1 "numbers") $
```
    #[elem(Mathy)]
    pub struct UnderbracketElem {

The content above the bracket.
    #[required]
    pub body: Content,

The optional content below the bracket.
    #[positional]
    pub annotation: Option<Content>,

A horizontal bracket over content, with an optional annotation above.

```example
$ overbracket(0 + 1 + dots.c + n, n + 1 "numbers") $
```
    #[elem(Mathy)]
    pub struct OverbracketElem {

The content below the bracket.
    #[required]
    pub body: Content,

The optional content above the bracket.
    #[positional]
    pub annotation: Option<Content>,

A horizontal parenthesis under content, with an optional annotation below.

```example
$ underparen(0 + 1 + dots.c + n, n + 1 "numbers") $
```
    #[elem(Mathy)]
    pub struct UnderparenElem {

The content above the parenthesis.
    #[required]
    pub body: Content,

The optional content below the parenthesis.
    #[positional]
    pub annotation: Option<Content>,

A horizontal parenthesis over content, with an optional annotation above.

```example
$ overparen(0 + 1 + dots.c + n, n + 1 "numbers") $
```
    #[elem(Mathy)]
    pub struct OverparenElem {

The content below the parenthesis.
    #[required]
    pub body: Content,

The optional content above the parenthesis.
    #[positional]
    pub annotation: Option<Content>,

A horizontal tortoise shell bracket under content, with an optional
annotation below.

```example
$ undershell(0 + 1 + dots.c + n, n + 1 "numbers") $
```
    #[elem(Mathy)]
    pub struct UndershellElem {

The content above the tortoise shell bracket.
    #[required]
    pub body: Content,

The optional content below the tortoise shell bracket.
    #[positional]
    pub annotation: Option<Content>,

A horizontal tortoise shell bracket over content, with an optional
annotation above.

```example
$ overshell(0 + 1 + dots.c + n, n + 1 "numbers") $
```
    #[elem(Mathy)]
    pub struct OvershellElem {

The content below the tortoise shell bracket.
    #[required]
    pub body: Content,

The optional content above the tortoise shell bracket.
    #[positional]
    pub annotation: Option<Content>,

