# Referencia: text

## text/case.rs

Converts a string or content to lowercase.

= Example <example>
```example
#lower("ABC") \
#lower[*My Text*] \
#lower[already low]
```
    #[func(title = "Lowercase")]
    pub fn lower(

The text to convert to lowercase.
    text: Caseable,

Converts a string or content to uppercase.

= Example <example>
```example
#upper("abc") \
#upper[*my text*] \
#upper[ALREADY HIGH]
```
    #[func(title = "Uppercase")]
    pub fn upper(

The text to convert to uppercase.
    text: Caseable,

Change the case of text.
    fn case(text: Caseable, case: Case) -> Caseable {

A value whose case can be changed.
    pub enum Caseable {

A case transformation on text.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum Case {

Everything is lowercased.
    Lower,

Everything is uppercased.
    Upper,

Apply the case to a string.
    pub fn apply(self, text: &str) -> String {


## text/deco.rs

Underlines text.

= Example <example>
```example
This is #underline[important].
```
    #[elem(Locatable, Tagged)]
    pub struct UnderlineElem {

How to @stroke[stroke] the line.

If set to `{auto}`, takes on the text's color and a thickness defined in
the current font.

```example
Take #underline(
  stroke: 1.5pt + red,
  offset: 2pt,
  [care],
)
```
    #[fold]
    pub stroke: Smart<Stroke>,

The position of the line relative to the baseline, read from the font
tables if `{auto}`.

```example
#underline(offset: 5pt)[
  The Tale Of A Faraway Line I
]
```
    pub offset: Smart<Length>,

The amount by which to extend the line beyond (or within if negative)
the content.

```example
#align(center,
  underline(extent: 2pt)[Chapter 1]
)
```
    pub extent: Length,

Whether the line skips sections in which it would collide with the
glyphs.

```example
This #underline(evade: true)[is great].
This #underline(evade: false)[is less great].
```
    #[default(true)]
    pub evade: bool,

Whether the line is placed behind the content it underlines.

```example
#set underline(stroke: aqua + 5pt, evade: false)
#underline(background: true)[Fully visible.] \
#underline(background: false)[Partially hidden.]
```
    #[default(false)]
    pub background: bool,

The content to underline.
    #[required]
    pub body: Content,

Adds a line over text.

= Example <example>
```example
#overline[A line over text.]
```
    #[elem(Locatable, Tagged)]
    pub struct OverlineElem {

How to @stroke[stroke] the line.

If set to `{auto}`, takes on the text's color and a thickness defined in
the current font.

```example
#set text(fill: olive)
#overline(
  stroke: green.darken(20%),
  offset: -12pt,
  [The Forest Theme],
)
```
    #[fold]
    pub stroke: Smart<Stroke>,

The position of the line relative to the baseline. Read from the font
tables if `{auto}`.

```example
#overline(offset: -1.2em)[
  The Tale Of A Faraway Line II
]
```
    pub offset: Smart<Length>,

The amount by which to extend the line beyond (or within if negative)
the content.

```example
#set overline(extent: 4pt)
#set underline(extent: 4pt)
#overline(underline[Typography Today])
```
    pub extent: Length,

Whether the line skips sections in which it would collide with the
glyphs.

```example
#overline(
  evade: false,
  offset: -7.5pt,
  stroke: 1pt,
  extent: 3pt,
  [Temple],
)
```
    #[default(true)]
    pub evade: bool,

Whether the line is placed behind the content it overlines.

```example
#set overline(stroke: aqua + 5pt)
#overline(background: true)[Fully visible.] \
#overline(background: false)[Partially hidden.]
```
    #[default(false)]
    pub background: bool,

The content to add a line over.
    #[required]
    pub body: Content,

Strikes through text.

= Example <example>
```example
This is #strike[not] relevant.
```
    #[elem(title = "Strikethrough", Locatable, Tagged)]
    pub struct StrikeElem {

How to @stroke[stroke] the line.

If set to `{auto}`, takes on the text's color and a thickness defined in
the current font.

_Note:_ Please don't use this for real redaction as you can still copy
paste the text.

```example
This is #strike(stroke: 1.5pt + red)[very stricken through]. \
This is #strike(stroke: 10pt)[redacted].
```
    #[fold]
    pub stroke: Smart<Stroke>,

The position of the line relative to the baseline. Read from the font
tables if `{auto}`.

This is useful if you are unhappy with the offset your font provides.

```example
#set text(font: "Inria Serif")
This is #strike(offset: auto)[low-ish]. \
This is #strike(offset: -3.5pt)[on-top].
```
    pub offset: Smart<Length>,

The amount by which to extend the line beyond (or within if negative)
the content.

```example
This #strike(extent: -2pt)[skips] parts of the word.
This #strike(extent: 2pt)[extends] beyond the word.
```
    pub extent: Length,

Whether the line is placed behind the content.

```example
#set strike(stroke: red + 2pt)
#strike(background: true)[This is behind.] \
#strike(background: false)[This is in front.]
```
    #[default(false)]
    pub background: bool,

The content to strike through.
    #[required]
    pub body: Content,

Highlights text with a background color.

= Example <example>
```example
This is #highlight[important].
```
    #[elem(Locatable, Tagged)]
    pub struct HighlightElem {

The color to highlight the text with.

```example
This is #highlight(
  fill: blue
)[highlighted with blue].
```
    #[default(Some(Color::from_u8(0xFF, 0xFD, 0x11, 0xA1).into()))]
    pub fill: Option<Paint>,

The highlight's border color. See the
@rect.stroke[rectangle's documentation] for more details.

```example
This is a #highlight(
  stroke: fuchsia
)[stroked highlighting].
```
    #[fold]
    pub stroke: Sides<Option<Option<Stroke>>>,

The top end of the background rectangle.

```example
#set highlight(top-edge: "ascender")
#highlight[a] #highlight[aib]

#set highlight(top-edge: "x-height")
#highlight[a] #highlight[aib]
```
    #[default(TopEdge::Metric(TopEdgeMetric::Ascender))]
    pub top_edge: TopEdge,

The bottom end of the background rectangle.

```example
#set highlight(bottom-edge: "descender")
#highlight[a] #highlight[ap]

#set highlight(bottom-edge: "baseline")
#highlight[a] #highlight[ap]
```
    #[default(BottomEdge::Metric(BottomEdgeMetric::Descender))]
    pub bottom_edge: BottomEdge,

The amount by which to extend the background to the sides beyond (or
within if negative) the content.

```example
A long #highlight(extent: 4pt)[background].
```
    pub extent: Length,

How much to round the highlight's corners. See the
@rect.radius[rectangle's documentation] for more details.

```example
Listen #highlight(
  radius: 5pt, extent: 2pt
)[carefully], it will be on the test.
```
    #[fold]
    pub radius: Corners<Option<Rel<Length>>>,

The content that should be highlighted.
    #[required]
    pub body: Content,

A text decoration.

Can be positioned over, under, or on top of text, or highlight the text with
a background.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct Decoration {

A kind of decorative line.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    #[allow(clippy::large_enum_variant)]
    pub enum DecoLine {


## text/font/book.rs

Metadata about a collection of fonts.
    #[derive(Debug, Default, Clone, Hash)]
    pub struct FontBook {

Maps from lowercased family names to font indices.
    families: BTreeMap<String, Vec<usize>>,

Metadata about each font in the collection.
    infos: Vec<FontInfo>,

Create a new, empty font book.
    pub fn new() -> Self {

Create a font book from a collection of font infos.
    pub fn from_infos(infos: impl IntoIterator<Item = FontInfo>) -> Self {

Create a font book for a collection of fonts.
    pub fn from_fonts<'a>(fonts: impl IntoIterator<Item = &'a Font>) -> Self {

Insert metadata into the font book.
    pub fn push(&mut self, info: FontInfo) {

Get the font info for the given index.
    pub fn info(&self, index: usize) -> Option<&FontInfo> {

Returns true if the book contains a font family with the given name.
    pub fn contains_family(&self, family: &str) -> bool {

An ordered iterator over all font families this book knows and the
font indices that belong to them.
    pub fn families(

Try to find a font from the given `family` that matches the given
`variant` as closely as possible.

The `family` should be all lowercase.
    pub fn select(&self, family: &str, variant: FontVariant) -> Option<usize> {

Iterate over all variants of a family.
    pub fn select_family(&self, family: &str) -> impl Iterator<Item = usize> + '_ {

Try to find and load a fallback font that
- is as close as possible to the font `like` (if any)
- is as close as possible to the given `variant`
- is suitable for shaping the given `text`
    pub fn select_fallback(

Find the font in the passed iterator that
- is closest to the font `like` (if any), and
- is closest to the given `variant`

To do that we compute a score for all variants and select the one with the
higher score. This score prioritizes:
- If `like` is some other font:
  - Are both fonts monospaced?
  - Do both fonts have serifs?
  - How many words do the families share in their prefix? E.g. "Noto
    Sans" and "Noto Sans Arabic" share two words, whereas "IBM Plex
    Arabic" shares none with "Noto Sans", so prefer "Noto Sans Arabic"
    if `like` is "Noto Sans". In case there are two equally good
    matches, we prefer the shorter one because it is less special (e.g.
    if `like` is "Noto Sans Arabic", we prefer "Noto Sans" over "Noto
    Sans CJK HK".)
- The style (normal / italic / oblique). If we want italic or oblique
  but it doesn't exist, the other one of the two is still better than
  normal.
- The absolute distance to the target stretch.
- The absolute distance to the target weight.
- All else being equal, we prefer variable fonts over static ones.
    fn find_best_variant(

Determines a metric that scores higher if `other` is similar to `self`.
This is used to pick a closely matching face during font fallback.
    fn similarity(left: &FontInfo, right: &FontInfo) -> impl Ord + Copy {

Determines a distance metric from the given variant to
- this font's variant (if static)
- this font's closest instance (if variable)

Used to pick the most suitable font in a family.
    fn distance(info: &FontInfo, variant: FontVariant) -> impl Ord + Copy {

How many words the two strings share in their prefix.
    fn shared_prefix_words(left: &str, right: &str) -> usize {


## text/font/color.rs

Whether this glyph should be rendered via simple outlining instead of via
`glyph_frame`.
    pub fn should_outline(font: &FontInstance, glyph_id: GlyphId) -> bool {

A frame that can draw a glyph.
    #[derive(Clone)]
    pub struct GlyphFrame {

The font unit square.
    pub fn size(&self) -> Size {

The glyph item that is drawn.
    #[derive(Clone)]
    pub enum GlyphFrameItem {

A fallback rectangle.
    Tofu(Point, Shape),

An image glyph.
    Image(Point, Image, Size),

The position of the glyph item inside the parent frame.
    pub fn pos(&self) -> Point {

Returns a frame representing a glyph and whether it is a fallback tofu
frame.

Should only be called on glyphs for which [`should_outline`] returns false.

The glyphs are sized in font units, [`text.item.size`] is not taken into
account.

[`text.item.size`]: crate::text::TextItem::size
    #[comemo::memoize]
    pub fn glyph_frame(font: &FontInstance, glyph_id: u16) -> Option<GlyphFrame> {

Tries to draw a glyph.
    fn draw_glyph(font: &FontInstance, upem: Abs, glyph_id: GlyphId) -> Option<GlyphFrame> {

Draws a fallback tofu box with the advance width of the glyph.
    fn draw_fallback_tofu(font: &FontInstance, upem: Abs, glyph_id: GlyphId) -> GlyphFrame {

Draws a raster glyph in a frame.

Supports only PNG images.
    fn draw_raster_glyph(

Draws a glyph from the COLR table into the frame.
    fn draw_colr_glyph(font: &FontInstance, glyph_id: GlyphId) -> Option<GlyphFrameItem> {

Convert a COLR glyph into an SVG file.
    fn colr_glyph_to_svg(font: &FontInstance, glyph_id: GlyphId) -> Option<String> {

Draws an SVG glyph in a frame.
    fn draw_svg_glyph(font: &FontInstance, glyph_id: GlyphId) -> Option<GlyphFrameItem> {

Replace or insert the size attributes (viewBox, width and height), and
insert a group with a transform that translates the `viewBox` so that the
top-left point is at the origin (0, 0).
    fn fixup_svg(svg: &mut String, view_box: Rect) {


## text/font/exceptions.rs

A map which keys are PostScript name and values are override entries.
    static EXCEPTION_MAP: phf::Map<&'static str, Exception> = phf::phf_map! {


## text/font/info.rs

Properties of a single font.
    #[derive(Debug, Clone, PartialEq, Hash, Serialize, Deserialize)]
    pub struct FontInfo {

The typographic font family this font is part of.
    pub family: String,

Properties that distinguish this font from other fonts in the same
family. For a variable font, this designates the default instance.
    pub variant: FontVariant,

Properties of the font.
    pub flags: FontFlags,

Variation axes this font supports.
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub axes: Vec<FontAxis>,

The unicode coverage of the font.
    pub coverage: Coverage,

Bitflags describing characteristics of a font.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    #[derive(Serialize, Deserialize)]
    #[serde(transparent)]
    pub struct FontFlags: u32 {

All glyphs have the same width.
    const MONOSPACE = 1 << 0;

Glyphs have short strokes at their stems.
    const SERIF = 1 << 1;

Font face has a MATH table
    const MATH = 1 << 2;

Font face has an fvar table
    const VARIABLE = 1 << 3;

Compute metadata for font at the `index` of the given data.
    pub fn new(data: &[u8], index: u32) -> Option<Self> {

Compute metadata for all fonts in the given data.
    pub fn iter(data: &[u8]) -> impl Iterator<Item = FontInfo> + '_ {

Compute metadata for a single ttf-parser face.
    pub(super) fn from_ttf(ttf: &ttf_parser::Face) -> Option<Self> {

Whether this is the macOS LastResort font. It can yield tofus with
glyph ID != 0.
    pub fn is_last_resort(&self) -> bool {

Try to find and decode the name with the given id.
    pub(super) fn find_name(ttf: &ttf_parser::Face, name_id: u16) -> Option<String> {

Decode mac roman encoded bytes into a string.
    fn decode_mac_roman(coded: &[u8]) -> String {

Trim style naming from a family name and fix bad names.
    fn typographic_family(mut family: &str) -> &str {

A compactly encoded set of codepoints.

The set is represented by alternating specifications of how many codepoints
are not in the set and how many are in the set.

For example, for the set `{2, 3, 4, 9, 10, 11, 15, 18, 19}`, there are:
- 2 codepoints not inside (0, 1)
- 3 codepoints inside (2, 3, 4)
- 4 codepoints not inside (5, 6, 7, 8)
- 3 codepoints inside (9, 10, 11)
- 3 codepoints not inside (12, 13, 14)
- 1 codepoint inside (15)
- 2 codepoints not inside (16, 17)
- 2 codepoints inside (18, 19)

So the resulting encoding is `[2, 3, 4, 3, 3, 1, 2, 2]`.
    #[derive(Clone, Eq, PartialEq, Hash, Serialize, Deserialize)]
    #[serde(transparent)]
    pub struct Coverage(Vec<u32>);

Encode a vector of codepoints.
    pub fn from_vec(mut codepoints: Vec<u32>) -> Self {

Whether the codepoint is covered.
    pub fn contains(&self, c: u32) -> bool {

Iterate over all covered codepoints.
    pub fn iter(&self) -> impl Iterator<Item = u32> + '_ {


## text/font/metrics.rs

Metrics of a font.
    #[derive(Debug, Clone)]
    pub struct FontMetrics {

How many font units represent one em unit.
    pub units_per_em: f64,

The distance from the baseline to the typographic ascender.
    pub ascender: Em,

The approximate height of uppercase letters.
    pub cap_height: Em,

The approximate height of non-ascending lowercase letters.
    pub x_height: Em,

The distance from the baseline to the typographic descender.
    pub descender: Em,

Recommended metrics for a strikethrough line.
    pub strikethrough: LineMetrics,

Recommended metrics for an underline.
    pub underline: LineMetrics,

Recommended metrics for an overline.
    pub overline: LineMetrics,

Metrics for subscripts, if provided by the font.
    pub subscript: Option<ScriptMetrics>,

Metrics for superscripts, if provided by the font.
    pub superscript: Option<ScriptMetrics>,

Metrics for math layout.
    pub math: OnceLock<Box<MathConstants>>,

Extract the font's metrics.
    pub fn from_ttf(ttf: &ttf_parser::Face) -> Self {

Look up a vertical metric.
    pub fn vertical(&self, metric: VerticalFontMetric) -> Em {

Metrics for a decorative line.
    #[derive(Debug, Copy, Clone)]
    pub struct LineMetrics {

The vertical offset of the line from the baseline. Positive goes
upwards, negative downwards.
    pub position: Em,

The thickness of the line.
    pub thickness: Em,

Metrics for subscripts or superscripts.
    #[derive(Debug, Copy, Clone)]
    pub struct ScriptMetrics {

The width of those scripts, relative to the outer font size.
    pub width: Em,

The height of those scripts, relative to the outer font size.
    pub height: Em,

The horizontal (to the right) offset of those scripts, relative to the
outer font size.

This is used for italic correction.
    pub horizontal_offset: Em,

The vertical (to the top) offset of those scripts, relative to the outer font size.

For superscripts, this is positive. For subscripts, this is negative.
    pub vertical_offset: Em,

Constants from the OpenType MATH constants table used in Typst.

Ones not currently used are omitted.
    #[derive(Debug, Copy, Clone)]
    pub struct MathConstants {

Most of these fallback constants are from the MathML Core
spec, with the exceptions of
- `flattened_accent_base_height` from Building Math Fonts
- `overbar_rule_thickness` and `underbar_rule_thickness`
  from our best guess
- `skewed_fraction_vertical_gap` and `skewed_fraction_horizontal_gap`
  from our best guess
- `script_percent_scale_down` and
  `script_script_percent_scale_down` from Building Math
  Fonts as the defaults given in MathML Core have more
  precision than i16.

<https://www.w3.org/TR/mathml-core/#layout-constants-mathconstants>
<https://github.com/notofonts/math/blob/main/documentation/building-math-fonts/index.md>
    fn fallback(font: &FontInstance, space_width: Em) -> Box<Self> {

Identifies a vertical metric of a font.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum VerticalFontMetric {

The font's ascender, which typically exceeds the height of all glyphs.
    Ascender,

The approximate height of uppercase letters.
    CapHeight,

The approximate height of non-ascending lowercase letters.
    XHeight,

The baseline on which the letters rest.
    Baseline,

The font's ascender, which typically exceeds the depth of all glyphs.
    Descender,

Defines how to resolve a `Bounds` text edge.
    #[derive(Debug, Copy, Clone)]
    pub enum TextEdgeBounds<'a> {

Set the bounds to zero.
    Zero,

Use the bounding box of the given glyph for the bounds.
    Glyph(u16),

Use the dimension of the given frame for the bounds.
    Frame(&'a Frame),


## text/font/mod.rs

An OpenType font.

Values of this type are cheap to clone and hash.
    #[derive(Clone)]
    pub struct Font(Arc<FontInner>);

The internal representation of a [`Font`].
    struct FontInner {

The font's index in the buffer.
    index: u32,

Metadata about the font.
    info: FontInfo,

The underlying ttf-parser face.
    ttf: ttf_parser::Face<'static>,

The raw font data, possibly shared with other fonts from the same
collection. The vector's allocation must not move, because `ttf`
points into it using unsafe code.
    data: Bytes,

Parse a font from data and collection index.
    pub fn new(data: Bytes, index: u32) -> Option<Self> {

Parse all fonts in the given data.
    pub fn iter(data: Bytes) -> impl Iterator<Item = Self> {

The underlying buffer.
    pub fn data(&self) -> &Bytes {

The font's index in the buffer.
    pub fn index(&self) -> u32 {

The font's metadata.
    pub fn info(&self) -> &FontInfo {

Determine the font's PostScript name.
    pub fn post_script_name(&self) -> Option<String> {

Instantiates the font with specific text properties. The resulting
type allows access to methods that depend on coordinates.
    #[comemo::memoize]
    pub fn instantiate(

Instantiates the font with specific variation coordinates. The resulting
type allows access to methods that depend on coordinates.
    #[comemo::memoize]
    fn instantiate_impl(self, variations: FontVariations) -> FontInstance {

An OpenType font with fixed variation coordinates.

Values of this type are cheap to clone and hash.
    #[derive(Clone)]
    pub struct FontInstance(Arc<FontInstanceInner>);

The internal representation of a [`FontInstance`].
    struct FontInstanceInner {

The font's metrics.
    metrics: FontMetrics,

The underlying rustybuzz face.
    rusty: rustybuzz::Face<'static>,

The underlying font.
    font: Font,

The instance's underlying font.
    pub fn font(&self) -> &Font {

The instance's variation coordinates.
    pub fn variations(&self) -> &FontVariations {

The font's metrics.
    pub fn metrics(&self) -> &FontMetrics {

The font's math constants.
    #[inline]
    pub fn math(&self) -> &MathConstants {

The number of font units per one em.
    pub fn units_per_em(&self) -> f64 {

Convert from font units to an em length.
    pub fn to_em(&self, units: impl Into<f64>) -> Em {

Look up the horizontal advance width of a glyph.
    pub fn x_advance(&self, glyph: u16) -> Option<Em> {

Look up the vertical advance width of a glyph.
    pub fn y_advance(&self, glyph: u16) -> Option<Em> {

A reference to the underlying `ttf-parser` face.
    pub fn ttf(&self) -> &ttf_parser::Face<'_> {

A reference to the underlying `rustybuzz` face.
    pub fn rusty(&self) -> &rustybuzz::Face<'_> {

Resolve the top and bottom edges of text.
    pub fn edges(


## text/font/tag.rs

A 4-byte OpenType tag.
    #[derive(Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Tag([u8; 4]);

Creates a new tag from exactly four bytes.
    pub const fn from_bytes(bytes: &[u8; 4]) -> Self {

Creates a new tag from any number of bytes, padding with spaces
or filling
    pub fn from_bytes_lossy(bytes: &[u8]) -> Self {

Return the four bytes making up the tag.
    pub const fn to_bytes(self) -> [u8; 4] {

Turns this into a string.
    pub fn to_str_lossy(&self) -> Cow<'_, str> {


## text/font/variant.rs

Properties that distinguish a font from other fonts in the same family.
    #[derive(Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    #[derive(Serialize, Deserialize)]
    pub struct FontVariant {

The style of the font (normal / italic / oblique).
    pub style: FontStyle,

How heavy the font is (100 - 900).
    pub weight: FontWeight,

How condensed or expanded the font is (0.5 - 2.0).
    pub stretch: FontStretch,

Create a variant from its three components.
    pub fn new(style: FontStyle, weight: FontWeight, stretch: FontStretch) -> Self {

The style of a font.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    #[derive(Cast, Serialize, Deserialize)]
    #[serde(rename_all = "kebab-case")]
    pub enum FontStyle {

The default, typically upright style.
    #[default]
    Normal,

A cursive style with custom letterform.
    Italic,

Just a slanted version of the normal style.
    Oblique,

The conceptual distance between the styles, expressed as a number.
    pub fn distance(self, other: Self) -> u16 {

The weight of a font.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    #[derive(Serialize, Deserialize)]
    #[serde(transparent)]
    pub struct FontWeight(pub(super) u16);

Font weight names and numbers.
See `<https://developer.mozilla.org/en-US/docs/Web/CSS/@font-face/font-weight#common_weight_name_mapping>`
    impl FontWeight {

Thin weight (100).
    pub const THIN: Self = Self(100);

Extra light weight (200).
    pub const EXTRALIGHT: Self = Self(200);

Light weight (300).
    pub const LIGHT: Self = Self(300);

Regular weight (400).
    pub const REGULAR: Self = Self(400);

Medium weight (500).
    pub const MEDIUM: Self = Self(500);

Semibold weight (600).
    pub const SEMIBOLD: Self = Self(600);

Bold weight (700).
    pub const BOLD: Self = Self(700);

Extrabold weight (800).
    pub const EXTRABOLD: Self = Self(800);

Black weight (900).
    pub const BLACK: Self = Self(900);

Create a font weight from a number between 100 and 900, clamping it if
necessary.
    pub fn from_number(weight: u16) -> Self {

Maps an OpenType `wght` font variation value to a weight.
    pub fn from_wght(value: AxisValue) -> Self {

The number between 100 and 900.
    pub fn to_number(self) -> u16 {

Maps a weight to an OpenType `wght` font variation value.
    pub fn to_wght(self) -> AxisValue {

Add (or remove) weight, saturating at the boundaries of 100 and 900.
    pub fn thicken(self, delta: i16) -> Self {

The absolute number distance between this and another font weight.
    pub fn distance(self, other: Self) -> u16 {

Thin weight (100).
    "thin" => Self::THIN,

Extra light weight (200).
    "extralight" => Self::EXTRALIGHT,

Light weight (300).
    "light" => Self::LIGHT,

Regular weight (400).
    "regular" => Self::REGULAR,

Medium weight (500).
    "medium" => Self::MEDIUM,

Semibold weight (600).
    "semibold" => Self::SEMIBOLD,

Bold weight (700).
    "bold" => Self::BOLD,

Extrabold weight (800).
    "extrabold" => Self::EXTRABOLD,

Black weight (900).
    "black" => Self::BLACK,

The width of a font.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    #[derive(Serialize, Deserialize)]
    #[serde(transparent)]
    pub struct FontStretch(pub(super) u16);

Ultra-condensed stretch (50%).
    pub const ULTRA_CONDENSED: Self = Self(500);

Extra-condensed stretch weight (62.5%).
    pub const EXTRA_CONDENSED: Self = Self(625);

Condensed stretch (75%).
    pub const CONDENSED: Self = Self(750);

Semi-condensed stretch (87.5%).
    pub const SEMI_CONDENSED: Self = Self(875);

Normal stretch (100%).
    pub const NORMAL: Self = Self(1000);

Semi-expanded stretch (112.5%).
    pub const SEMI_EXPANDED: Self = Self(1125);

Expanded stretch (125%).
    pub const EXPANDED: Self = Self(1250);

Extra-expanded stretch (150%).
    pub const EXTRA_EXPANDED: Self = Self(1500);

Ultra-expanded stretch (200%).
    pub const ULTRA_EXPANDED: Self = Self(2000);

Create a font stretch from a ratio between 0.5 and 2.0, clamping it if
necessary.
    pub fn from_ratio(ratio: Ratio) -> Self {

Create a font stretch from an OpenType-style number between 1 and 9,
clamping it if necessary.
    pub fn from_number(stretch: u16) -> Self {

Maps an OpenType `wdth` font variation value to a stretch.
    pub fn from_wdth(value: AxisValue) -> Self {

The ratio between 0.5 and 2.0 corresponding to this stretch.
    pub fn to_ratio(self) -> Ratio {

Maps an OpenType `wdth` font variation value to a stretch.
    pub fn to_wdth(self) -> AxisValue {

Round to one of the pre-defined variants.
    pub fn round(self) -> Self {

The absolute ratio distance between this and another font stretch.
    pub fn distance(self, other: Self) -> Ratio {


## text/font/variations.rs

A variation axis in a font.
    #[derive(Debug, Clone, PartialEq, Hash, Serialize, Deserialize)]
    pub struct FontAxis {

The OpenType tag that identifies the axis. May be a standard tag like
`wght` or a custom tag.
    pub tag: Tag,

The minimum value the font supports for this axis.
    pub min: AxisValue,

The maximum value the font supports for this axis.
    pub max: AxisValue,

The default value the font has set for this axis.
    pub default: AxisValue,

Determines the distance from the `target` value to the closest value
that lies within the axis' range.
    pub(super) fn distance<T, N>(

A value for an OpenType font variation.
    #[derive(Debug, Copy, Clone, PartialEq, PartialOrd, Serialize, Deserialize)]
    #[serde(transparent)]
    pub struct AxisValue(pub f32);

Clamps this value into the allowed range for the given `axis`.
    pub fn clamp(self, axis: &FontAxis) -> Self {

Well-known variation axes that are used for font selection and/or affected
by text properties during instantiation.
    #[derive(Default, Copy, Clone)]
    pub struct StandardAxes<'a> {

Extracts the standard axes from the given axes.
    pub fn parse(axes: &'a [FontAxis]) -> Self {

Whether the given tag is one of the standard ones.
    pub fn knows(tag: Tag) -> bool {

Returns a metric with which axes can be sorted for user-facing display.
    pub fn order(tag: Tag) -> impl Ord {

Variable font axis values.

This stores axis tag to value mappings for variable fonts. Unlike font
features which are integers, axis values are floating-point numbers.
    #[derive(Debug, Default, Clone, PartialEq, Hash)]
    pub struct FontVariations(pub SmallVec<[(Tag, AxisValue); 2]>);

Resolves which variations to set given the `axes` supported by a font
and a desired font `variant` and point `size`.
    pub fn resolve(axes: &[FontAxis], variant: FontVariant, size: Abs) -> Self {

Adds additional font variations to the end.
    pub fn chain(mut self, other: &FontVariations) -> Self {

Sorts and deduplicates variations so that we have one canonical
font instance for each combination.
    pub fn normalized(mut self) -> Self {


## text/item.rs

A run of shaped text.
    #[derive(Clone, Eq, PartialEq, Hash)]
    pub struct TextItem {

The font the glyphs are contained in.
    pub font: FontInstance,

The font size.
    pub size: Abs,

Glyph color.
    pub fill: Paint,

Glyph stroke.
    pub stroke: Option<FixedStroke>,

The natural language of the text.
    pub lang: Lang,

The region of the text.
    pub region: Option<Region>,

The item's plain text.
    pub text: EcoString,

The glyphs. The number of glyphs may be different from the number of
characters in the plain text due to e.g. ligatures.
    pub glyphs: Vec<Glyph>,

The width of the text run.
    pub fn width(&self) -> Abs {

The height of the text run.
    pub fn height(&self) -> Abs {

The bounding box of the text run.
    #[comemo::memoize]
    pub fn bbox(&self) -> Rect {

A glyph in a run of shaped text.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct Glyph {

The glyph's index in the font.
    pub id: u16,

The advance width of the glyph.
    pub x_advance: Em,

The horizontal offset of the glyph.
    pub x_offset: Em,

The advance height (Y-up) of the glyph.
    pub y_advance: Em,

The vertical offset (Y-up) of the glyph.
    pub y_offset: Em,

The range of the glyph in its item's text. The range's length may
be more than one due to multi-byte UTF-8 encoding or ligatures.
    pub range: Range<u16>,

The source code location of the text.
    pub span: (Span, u16),

The range of the glyph in its item's text.
    pub fn range(&self) -> Range<usize> {

A slice of a [`TextItem`].
    pub struct TextItemView<'a> {

The whole item this is a part of
    pub item: &'a TextItem,

The glyphs of this slice
    pub glyph_range: Range<usize>,

Build a TextItemView for the whole contents of a TextItem.
    pub fn full(text: &'a TextItem) -> Self {

Build a new [`TextItemView`] from a [`TextItem`] and a range of glyphs.
    pub fn from_glyph_range(text: &'a TextItem, glyph_range: Range<usize>) -> Self {

Returns an iterator over the glyphs of the slice.

Note that the ranges are not remapped. They still point into the
original text.
    pub fn glyphs(&self) -> &[Glyph] {

The plain text for the given glyph from `glyphs()`. This is an
approximation since glyphs do not correspond 1-1 with codepoints.
    pub fn glyph_text(&self, glyph: &Glyph) -> EcoString {

The total width of this text slice
    pub fn width(&self) -> Abs {

The total height of this text slice
    pub fn height(&self) -> Abs {


## text/lang.rs

A locale consisting of a language and an optional region.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Locale {

An identifier for a natural language.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Lang([u8; 3], u8);

Return the language code as an all lowercase string slice.
    pub fn as_str(&self) -> &str {

The default direction for the language.
    pub fn dir(self) -> Dir {

Construct a language from a two- or three-byte ISO 639-1/2/3 code.
    fn from_str(iso: &str) -> Result<Self, Self::Err> {

An identifier for a region somewhere in the world.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Region([u8; 2]);

Return the region code as an all uppercase string slice.
    pub fn as_str(&self) -> &str {

Construct a region from its two-byte ISO 3166-1 alpha-2 code.
    fn from_str(iso: &str) -> Result<Self, Self::Err> {

An ISO 15924-type script identifier.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct WritingScript([u8; 4], u8);

Return the script as an all lowercase string slice.
    pub fn as_str(&self) -> &str {

Return the description of the script as raw bytes.
    pub fn as_bytes(&self) -> &[u8; 4] {

Construct a region from its ISO 15924 code.
    fn from_str(iso: &str) -> Result<Self, Self::Err> {

The name with which an element is referenced.
    pub trait LocalName {

The key of an element in order to get its localized name.
    const KEY: &'static str;

Get the name in the given language and (optionally) region.
    fn local_name(lang: Lang, region: Option<Region>) -> &'static str {

Gets the local name from the style chain.
    fn local_name_in(styles: StyleChain) -> &'static str

Retrieves the localized string for a given language and region.
Silently falls back to English if no fitting string exists for
the given language + region. Panics if no fitting string exists
in both given language + region and English.
    #[comemo::memoize]
    pub fn localized_str(lang: Lang, region: Option<Region>, key: &str) -> &'static str {

Parses the translation file for a given language and region.
Only returns an error if the language file is malformed.
    #[comemo::memoize]
    fn parse_language_bundle(

Convert language + region to a string to be able to get a file name.
    fn lang_str(lang: Lang, region: Option<Region>) -> EcoString {


## text/linebreak.rs

Inserts a line break.

Advances the paragraph to the next line. A single trailing line break at the
end of a paragraph is ignored, but more than one creates additional empty
lines.

= Example <example>
```example
*Date:* 26.12.2022 \
*Topic:* Infrastructure Test \
*Severity:* High \
```

= Syntax <syntax>
This function also has dedicated syntax: To insert a line break, simply
write a backslash followed by whitespace. This always creates an unjustified
break.
    #[elem(title = "Line Break")]
    pub struct LinebreakElem {

Whether to justify the line before the break.

This is useful if you found a better line break opportunity in your
justified text than Typst did.

```example
#set par(justify: true)
#let jb = linebreak(justify: true)

I have manually tuned the #jb
line breaks in this paragraph #jb
for an _interesting_ result. #jb
```
    #[default(false)]
    pub justify: bool,

Get the globally shared linebreak element.
    pub fn shared() -> &'static Content {


## text/lorem.rs

Creates blind text.

This function yields a Latin-like _Lorem Ipsum_ blind text with the given
number of words. The sequence of words generated by the function is always
the same but randomly chosen. As usual for blind texts, it does not make any
sense. Use it as a placeholder to try layouts.

= Example <example>
```example
= Blind Text
#lorem(30)

= More Blind Text
#lorem(15)
```
    #[func(keywords = ["Blind Text"])]
    pub fn lorem(

The length of the blind text in words.
    words: usize,

Generates `n` words of Lorem Ipsum text, treating `--` as a non-word
separator that is replaced with an en-dash (`–`).

This reimplements the joining logic from lipsum's private `join_words`
function, but skips `--` entries in the Markov chain output without
counting them toward the requested word count.
    fn lorem_impl(n: usize) -> EcoString {


## text/mod.rs

Hook up all `text` definitions.
    pub(super) fn define(global: &mut Scope) {

Customizes the look and layout of text in a variety of ways.

This function is used frequently, both with set rules and directly. While
the set rule is often the simpler choice, calling the `text` function
directly can be useful when passing text as an argument to another function.

= Example <example>
```example
#set text(18pt)
With a set rule.

#emph(text(blue)[
  With a function call.
])
```
    #[elem(Debug, Construct, PlainText, Repr)]
    pub struct TextElem {

A font family descriptor or priority list of font family descriptors.

A font family descriptor can be a plain string representing the family
name or a dictionary with the following keys:

- `name` (required): The font family name.
- `covers` (optional): Defines the Unicode codepoints for which the
  family shall be used. This can be:
  - A predefined coverage set:
    - `{"latin-in-cjk"}` covers all codepoints except for those which
      exist in Latin fonts, but should preferably be taken from CJK
      fonts.
  - A @regex[regular expression] that defines exactly which codepoints
    shall be covered. Accepts only the subset of regular expressions
    which consist of exactly one dot, letter, or character class.

When processing text, Typst tries all specified font families in order
until it finds a font that has the necessary glyphs. In the example
below, the font `Inria Serif` is preferred, but since it does not
contain Arabic glyphs, the arabic text uses `Noto Sans Arabic` instead.

Typst aims to unify different fonts from the same family under a single
family name. To that effect, it automatically trims common style
suffixes like "Bold" or "Condensed" from font family names. Instead of
selecting these through the name, access them through Typst's built-in
mechanisms (such as the @text.weight[`weight`] and
@text.stretch[`stretch`] parameters). Similarly, when using a variable
font with Typst, the suffixes "Variable", "Var", and "VF" should be
omitted as Typst trims them to unify static and variable fonts into a
single family.

Between fonts from the same family, Typst picks the one that is the
closest match to the configured text @text.style[`style`],
@text.weight[`weight`], and @text.stretch[`stretch`]. If both a static
and a variable font support a specific configuration, the variable font
is preferred.

The collection of available fonts differs by platform:

- In the web app, you can see the list of available fonts by clicking on
  the "Ag" button. You can provide additional fonts by uploading `.ttf`
  or `.otf` files into your project. They will be discovered
  automatically. The priority is: project fonts > server fonts.

- Locally, Typst uses your installed system fonts or embedded fonts in
  the CLI, which are `Libertinus Serif`, `New Computer Modern`,
  `New Computer Modern Math`, and `DejaVu Sans Mono`. In addition, you
  can use the `--font-path` argument or `TYPST_FONT_PATHS` environment
  variable to add directories that should be scanned for fonts. The
  priority is: `--font-path` > system fonts > embedded fonts. Run
  `typst fonts` to see the fonts that Typst has discovered on your
  system. Note that you can pass the `--ignore-system-fonts` parameter
  to the CLI to ensure Typst won't search for system fonts.

```example
#set text(font: "PT Sans")
This is sans-serif.

#set text(font: (
  "Inria Serif",
  "Noto Sans Arabic",
))

This is Latin. \
هذا عربي.

// Change font only for numbers.
#set text(font: (
  (name: "PT Sans", covers: regex("[0-9]")),
  "Libertinus Serif"
))

The number 123.

// Mix Latin and CJK fonts.
#set text(font: (
  (name: "Inria Serif", covers: "latin-in-cjk"),
  "Noto Serif CJK SC"
))
分别设置“中文”和English字体
```
    #[parse({
    let font_list: Option<Spanned<FontList>> = args.named("font")?;
    if let Some(list) = &font_list {
    check_font_list(engine, list);
    }
    font_list.map(|font_list| font_list.v)
    })]
    #[default(FontList(vec![FontFamily::new("Libertinus Serif")]))]
    #[ghost]
    pub font: FontList,

Whether to allow last resort font fallback when the primary font list
contains no match. This lets Typst search through all available fonts
for the most similar one that has the necessary glyphs.

_Note:_ Currently, there are no warnings when fallback is disabled and
no glyphs are found. Instead, your text shows up in the form of "tofus":
Small boxes that indicate the lack of an appropriate glyph. In the
future, you will be able to instruct Typst to issue warnings so you know
something is up.

```example
#set text(font: "Inria Serif")
هذا عربي

#set text(fallback: false)
هذا عربي
```
    #[default(true)]
    #[ghost]
    pub fallback: bool,

The desired font style.

When an italic style is requested and only an oblique one is available,
it is used. Similarly, the other way around, an italic style can stand
in for an oblique one. When neither an italic nor an oblique style is
available, Typst selects the normal style. Since most fonts are only
available either in an italic or oblique style, the difference between
italic and oblique style is rarely observable.

When used with a suitable variable font, Typst will automatically
configure the `ital` (for an italic style) or `slnt` (for an oblique
style) @text.variations[font variation] based on this property.

_Note:_ If you want to emphasize your text, you should do so using the
@emph[emph] function instead. This makes it easy to adapt the style
later if you change your mind about how to signify the emphasis.

```example
#text(font: "Libertinus Serif", style: "italic")[Italic]
#text(font: "DejaVu Sans", style: "oblique")[Oblique]
```
    #[ghost]
    pub style: FontStyle,

The desired thickness of the font's glyphs. Accepts an integer between
`{100}` and `{900}` or one of the predefined weight names. When the
desired weight is not available, Typst selects the font from the family
that is closest in weight.

When used with a suitable variable font, Typst will automatically
configure the `wght` @text.variations[font variation] based on this
property.

_Note:_ If you want to strongly emphasize your text, you should do so
using the @strong[strong] function instead. This makes it easy to adapt
the style later if you change your mind about how to signify the strong
emphasis.

```example
#set text(font: "IBM Plex Sans")

#text(weight: "light")[Light] \
#text(weight: "regular")[Regular] \
#text(weight: "medium")[Medium] \
#text(weight: 500)[Medium] \
#text(weight: "bold")[Bold]
```
    #[ghost]
    pub weight: FontWeight,

The desired width of the glyphs. Accepts a ratio between `{50%}` and
`{200%}`. When the desired width is not available, Typst selects the
font from the family that is closest in stretch. This will only stretch
the text if a condensed or expanded version of the font is available.

When used with a suitable variable font, Typst will automatically
configure the `wdth` @text.variations[font variation] based on this
property.

If you want to adjust the amount of space between characters instead of
stretching the glyphs itself, use the @text.tracking[`tracking`]
property instead.

```example
#set text(font: "IBM Plex Sans")
#text(stretch: 75%)[Condensed] \
#text(stretch: 100%)[Normal]
```
    #[ghost]
    pub stretch: FontStretch,

The size of the glyphs. This value forms the basis of the `em` unit:
`{1em}` is equivalent to the font size.

You can also give the font size itself in `em` units. Then, it is
relative to the previous font size.

When used with a suitable variable font, Typst will automatically
configure the `opsz` (optical size) @text.variations[font variation]
based on this property, optimizing legibility for the specific size.

```example
#set text(size: 20pt)
very #text(1.5em)[big] text
```
    #[parse(args.named_or_find("size")?)]
    #[fold]
    #[default(TextSize(Abs::pt(11.0).into()))]
    #[ghost]
    pub size: TextSize,

The glyph fill paint.

```example
#set text(fill: red)
This text is red.
```
    #[parse({
    let paint: Option<Spanned<Paint>> = args.named_or_find("fill")?;
    if let Some(paint) = &paint
    && paint.v.relative() == Smart::Custom(RelativeTo::Self_) {
    bail!(
    paint.span,
    "gradients and tilings on text must be relative to the parent";
    hint: "make sure to set `relative: auto` on your text fill";
    );
    }
    paint.map(|paint| paint.v)
    })]
    #[default(Color::BLACK.into())]
    #[ghost]
    pub fill: Paint,

How to stroke the text.

```example
#text(stroke: 0.5pt + red)[Stroked]
```
    #[ghost]
    pub stroke: Option<Stroke>,

The amount of space that should be added between characters.

```example
#set text(tracking: 1.5pt)
Distant text.
```
    #[ghost]
    pub tracking: Length,

The amount of space between words.

Can be given as an absolute length, but also relative to the width of
the space character in the font.

If you want to adjust the amount of space between characters rather than
words, use the @text.tracking[`tracking`] property instead.

```example
#set text(spacing: 200%)
Text with distant words.
```
    #[default(Rel::one())]
    #[ghost]
    pub spacing: Rel<Length>,

Whether to automatically insert spacing between CJK and Latin
characters.

```example
#set text(cjk-latin-spacing: auto)
第4章介绍了基本的API。

#set text(cjk-latin-spacing: none)
第4章介绍了基本的API。
```
    #[ghost]
    pub cjk_latin_spacing: Smart<Option<Never>>,

An amount to shift the text baseline by.

```example
A #text(baseline: 3pt)[lowered]
word.
```
    #[ghost]
    pub baseline: Length,

Whether certain glyphs can hang over into the margin in justified text.
This can make justification visually more pleasing.

```example
#set page(width: 220pt)

#set par(justify: true)
This justified text has a hyphen in
the paragraph's second line. Hanging
the hyphen slightly into the margin
results in a clearer paragraph edge.

#set text(overhang: false)
This justified text has a hyphen in
the paragraph's second line. Hanging
the hyphen slightly into the margin
results in a clearer paragraph edge.
```
    #[default(true)]
    #[ghost]
    pub overhang: bool,

The top end of the conceptual frame around the text used for layout and
positioning. This affects the size of containers that hold text.

```example
#set rect(inset: 0pt)
#set text(size: 20pt)

#set text(top-edge: "ascender")
#rect(fill: aqua)[Typst]

#set text(top-edge: "cap-height")
#rect(fill: aqua)[Typst]
```
    #[default(TopEdge::Metric(TopEdgeMetric::CapHeight))]
    #[ghost]
    pub top_edge: TopEdge,

The bottom end of the conceptual frame around the text used for layout
and positioning. This affects the size of containers that hold text.

```example
#set rect(inset: 0pt)
#set text(size: 20pt)

#set text(bottom-edge: "baseline")
#rect(fill: aqua)[Typst]

#set text(bottom-edge: "descender")
#rect(fill: aqua)[Typst]
```
    #[default(BottomEdge::Metric(BottomEdgeMetric::Baseline))]
    #[ghost]
    pub bottom_edge: BottomEdge,

An #link("https://en.wikipedia.org/wiki/ISO_639")[ISO 639-1/2/3 language code.]

Setting the correct language affects various parts of Typst:

- The text processing pipeline can make more informed choices.
- Hyphenation will use the correct patterns for the language.
- @smartquote[Smart quotes] turns into the correct quotes for the
  language.
- And all other things which are language-aware.

Choosing the correct language is important for accessibility. For
example, screen readers will use it to choose a voice that matches the
language of the text. If your document is in another language than
English (the default), you should set the text language at the start of
your document, before any other content. You can, for example, put it
right after the `[#set document(/* ... */)]` rule that
@document.title[sets your document's title].

If your document contains passages in a different language than the main
language, you should locally change the text language just for those
parts, either with a set rule
@reference:scripting:blocks[scoped to a block] or using a direct text
function call such as `[#text(lang: "de")[...]]`.

If multiple codes are available for your language, you should prefer the
two-letter code (ISO 639-1) over the three-letter codes (ISO 639-2/3).
When you have to use a three-letter code and your language differs
between ISO 639-2 and ISO 639-3, use ISO 639-2 for PDF 1.7 (Typst's
default for PDF export) and below and ISO 639-3 for PDF 2.0 and HTML
export.

The language code is case-insensitive, and will be lowercased when
accessed through @reference:context[context].

#example(
  title: "Setting the text language to German",
  ```
  #set text(lang: "de")
  #outline()

  = Einleitung
  In diesem Dokument, ...
  ```
)
    #[default(Lang::ENGLISH)]
    #[ghost]
    pub lang: Lang,

An #link("https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2")[ISO 3166-1
alpha-2 region code.]

This lets the text processing pipeline make more informed choices.

The region code is case-insensitive, and will be uppercased when
accessed through @reference:context[context].
    #[ghost]
    pub region: Option<Region>,

The OpenType writing script.

The combination of `{lang}` and `{script}` determine how font features,
such as glyph substitution, are implemented. Frequently the value is a
modified (all-lowercase) ISO 15924 script identifier, and the `math`
writing script is used for features appropriate for mathematical
symbols.

When set to `{auto}`, the default and recommended setting, an
appropriate script is chosen for each block of characters sharing a
common Unicode script property.

```example
#set text(
  font: "IBM Plex Sans",
  size: 20pt,
)

#let scedilla = [Ş]
#scedilla // S with a cedilla

#set text(lang: "ro", script: "latn")
#scedilla // S with a subscript comma

#set text(lang: "ro", script: "grek")
#scedilla // S with a cedilla
```
    #[ghost]
    pub script: Smart<WritingScript>,

The dominant direction for text and inline objects. Possible values are:

- `{auto}`: Automatically infer the direction from the `lang` property.
- `{ltr}`: Layout text from left to right.
- `{rtl}`: Layout text from right to left.

When writing in right-to-left scripts like Arabic or Hebrew, you should
set the @text.lang[text language] or direction. While individual runs of
text are automatically layouted in the correct direction, setting the
dominant direction gives the bidirectional reordering algorithm the
necessary information to correctly place punctuation and inline objects.
Furthermore, setting the direction affects the alignment values `start`
and `end`, which are equivalent to `left` and `right` in `ltr` text and
the other way around in `rtl` text.

If you set this to `rtl` and experience bugs or in some way bad looking
output, please get in touch with us through the
#link("https://forum.typst.app/")[Forum],
#link("https://discord.gg/2uDybryKPe")[Discord server], or our
#link("https://typst.app/contact")[contact form].

```example
#set text(dir: rtl)
هذا عربي.
```
    #[ghost]
    pub dir: TextDir,

Whether to hyphenate text to improve line breaking. When `{auto}`, text
will be hyphenated if and only if justification is enabled.

Setting the @text.lang[text language] ensures that the correct
hyphenation patterns are used.

```example
#set page(width: 200pt)

#set par(justify: true)
This text illustrates how
enabling hyphenation can
improve justification.

#set text(hyphenate: false)
This text illustrates how
enabling hyphenation can
improve justification.
```
    #[ghost]
    pub hyphenate: Smart<bool>,

The "cost" of various choices when laying out text. A higher cost means
the layout engine will make the choice less often. Costs are specified
as a ratio of the default cost, so `{50%}` will make text layout twice
as eager to make a given choice, while `{200%}` will make it half as
eager.

Currently, the following costs can be customized:
- `hyphenation`: splitting a word across multiple lines
- `runt`: ending a paragraph with a line with a single word
- `widow`: leaving a single line of paragraph on the next page
- `orphan`: leaving single line of paragraph on the previous page

Hyphenation is generally avoided by placing the whole word on the next
line, so a higher hyphenation cost can result in awkward justification
spacing. Note: Hyphenation costs will only be applied when the
@par.linebreaks[`linebreaks`] are set to "optimized". (For example by
default implied by @par.justify[`justify`].)

Runts are avoided by placing more or fewer words on previous lines, so a
higher runt cost can result in more awkward in justification spacing.

Text layout prevents widows and orphans by default because they are
generally discouraged by style guides. However, in some contexts they
are allowed because the prevention method, which moves a line to the
next page, can result in an uneven number of lines between pages. The
`widow` and `orphan` costs allow disabling these modifications.
(Currently, `{0%}` allows widows/orphans; anything else, including the
default of `{100%}`, prevents them. More nuanced cost specification for
these modifications is planned for the future.)

```example
#set text(hyphenate: true, size: 11.4pt)
#set par(justify: true)

#lorem(10)

// Set hyphenation to ten times the normal cost.
#set text(costs: (hyphenation: 1000%))

#lorem(10)
```
    #[fold]
    #[ghost]
    pub costs: Costs,

Whether to apply kerning.

When enabled, specific letter pairings move closer together or further
apart for a more visually pleasing result. The example below
demonstrates how decreasing the gap between the "T" and "o" results in a
more natural look. Setting this to `{false}` disables kerning by turning
off the OpenType `kern` font feature.

```example
#set text(size: 25pt)
Totally

#set text(kerning: false)
Totally
```
    #[default(true)]
    #[ghost]
    pub kerning: bool,

Whether to apply stylistic alternates.

Sometimes fonts contain alternative glyphs for the same codepoint.
Setting this to `{true}` switches to these by enabling the OpenType
`salt` font feature. An integer may be used to select between multiple
alternates.

```example
#set text(
  font: "IBM Plex Sans",
  size: 20pt,
)

0, a, g, ß

#set text(alternates: true)
0, a, g, ß
```
    #[ghost]
    pub alternates: Alternates,

Which stylistic sets to apply. Font designers can categorize alternative
glyphs forms into stylistic sets. As this value is highly font-specific,
you need to consult your font to know which sets are available.

This can be set to an integer or an array of integers, all of which must
be between `{1}` and `{20}`, enabling the corresponding OpenType
feature(s) from `ss01` to `ss20`. Setting this to `{none}` will disable
all stylistic sets.

```example
#set text(font: "IBM Plex Serif")
ß vs #text(stylistic-set: 5)[ß] \
10 years ago vs #text(stylistic-set: (1, 2, 3))[10 years ago]
```
    #[ghost]
    pub stylistic_set: StylisticSets,

Whether standard ligatures are active.

Certain letter combinations like "fi" are often displayed as a single
merged glyph called a _ligature._ Setting this to `{false}` disables
these ligatures by turning off the OpenType `liga` and `clig` font
features.

```example
#set text(size: 20pt)
A fine ligature.

#set text(ligatures: false)
A fine ligature.
```

Note that some programming fonts use other OpenType font features to
implement "ligatures," including the contextual alternates (`calt`)
feature, which is also enabled by default. Use the general
@text.features[`features`] parameter to control such features.
    #[default(true)]
    #[ghost]
    pub ligatures: bool,

Whether ligatures that should be used sparingly are active. Setting this
to `{true}` enables the OpenType `dlig` font feature.
    #[default(false)]
    #[ghost]
    pub discretionary_ligatures: bool,

Whether historical ligatures are active. Setting this to `{true}`
enables the OpenType `hlig` font feature.
    #[default(false)]
    #[ghost]
    pub historical_ligatures: bool,

Which kind of numbers / figures to select. When set to `{auto}`, the
default numbers for the font are used.

```example
#set text(font: "Noto Sans", 20pt)
#set text(number-type: "lining")
Number 9.

#set text(number-type: "old-style")
Number 9.
```
    #[ghost]
    pub number_type: Smart<NumberType>,

The width of numbers / figures. When set to `{auto}`, the default
numbers for the font are used.

```example
#set text(font: "Noto Sans", 20pt)
#set text(number-width: "proportional")
A 12 B 34. \
A 56 B 78.

#set text(number-width: "tabular")
A 12 B 34. \
A 56 B 78.
```
    #[ghost]
    pub number_width: Smart<NumberWidth>,

Whether to have a slash through the zero glyph. Setting this to `{true}`
enables the OpenType `zero` font feature.

```example
0, #text(slashed-zero: true)[0]
```
    #[default(false)]
    #[ghost]
    pub slashed_zero: bool,

Whether to turn numbers into fractions. Setting this to `{true}` enables
the OpenType `frac` font feature.

It is not advisable to enable this property globally as it will mess
with all appearances of numbers after a slash (e.g., in URLs). Instead,
enable it locally when you want a fraction.

```example
1/2 \
#text(fractions: true)[1/2]
```
    #[default(false)]
    #[ghost]
    pub fractions: bool,

Raw OpenType features to apply.

- If given an array of strings, sets the features identified by the
  strings to `{1}`.
- If given a dictionary mapping to numbers, sets the features identified
  by the keys to the values. This allows interacting with non-boolean
  features such as `swsh`.

#example(
  title: "Give an array of strings",
  ```
  // Enable the `frac` feature manually.
  #set text(features: ("frac",))
  1/2
  ```
)

#example(
  title: "Give a dictionary mapping to numbers",
  ```
  #set text(font: "Cascadia Code")
  =>
  // Disable the contextual alternates (`calt`) feature.
  #set text(features: (calt: 0))
  =>
  ```
)
    #[fold]
    #[ghost]
    pub features: FontFeatures,

Raw OpenType font variations to apply.

While classic static fonts require a separate font file for each style
combination, variable fonts have _variation axes_ from which many
different styles can be instanced. Variation axes are identified by
case-sensitive four-letter strings.

There are a few well-known variation axes, for which Typst will
automatically set suitable values based on the text
@text.weight[`weight`], @text.stretch[`stretch`], @text.style[`style`],
and @text.size[`size`]. This includes:
- `wght`: Weight (e.g., 400 for regular, 700 for bold)
- `wdth`: Width (percentage, e.g., 100 for normal)
- `slnt`: Slant (degrees, negative for right-leaning)
- `ital`: Italic (0 for upright, 1 for italic)
- `opsz`: Optical size (in points)

Fonts can also define custom variation axes to realize arbitrary visual
effects. For example, a font's appearance could become more whimsical
the higher a particular axis value is set.

With the `variations` parameter, you can directly set values for the
axes supported by the active font. It only has an effect when used with
a suitable variable font that supports the specified axes. You can use
the parameter both to override automatically set values for the
well-known axes and to set values for custom axes.

The value should be a dictionary mapping axis tags (four-character
@str[strings]) to their values (@float[floating-point numbers]).

#example(
  title: "Setting values for custom axes",
  ```
  >>> #set page(width: 500pt, margin: 40pt)
  #set text(font: "Fraunces", size: 60pt)

  #text(variations: (SOFT: 0))[Soft? No.] \
  #text(variations: (SOFT: 100))[Soft? Yes.]
  ```
)

#example(
  title: "Overriding automatically set values",
  ```
  #set text(
    font: "Roboto Flex",
    weight: 900,
    stretch: 150%,
  )

  Wide and Heavy

  #text(variations: (wght: 400))[
    Forced back to normal,
    but still wide.
  ]
  ```
)
    #[fold]
    #[ghost]
    pub variations: FontVariations,

Content in which all text is styled according to the other arguments.
    #[external]
    #[required]
    pub body: Content,

The text.
    #[required]
    pub text: EcoString,

The offset of the text in the text syntax node referenced by this
element's span.
    #[internal]
    #[ghost]
    pub span_offset: usize,

A delta to apply on the font weight.
    #[internal]
    #[fold]
    #[ghost]
    pub delta: WeightDelta,

Whether the font style should be inverted.
    #[internal]
    #[fold]
    #[default(ItalicToggle(false))]
    #[ghost]
    pub emph: ItalicToggle,

Decorative lines.
    #[internal]
    #[fold]
    #[ghost]
    pub deco: SmallVec<[Decoration; 1]>,

A case transformation that should be applied to the text.
    #[internal]
    #[ghost]
    pub case: Option<Case>,

Whether small capital glyphs should be used. ("smcp", "c2sc")
    #[internal]
    #[ghost]
    pub smallcaps: Option<Smallcaps>,

The configuration for superscripts or subscripts, if one of them is
enabled.
    #[internal]
    #[ghost]
    pub shift_settings: Option<ShiftSettings>,

Creates a new text element and directly packs it into type-erased
content.
    pub fn packed(text: impl Into<EcoString>) -> Content {

A lowercased font family like "arial".
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct FontFamily {

Create a named font family variant.
    pub fn new(string: &str) -> Self {

Create a font family by name and optional Unicode coverage.
    pub fn with_coverage(string: &str, covers: Option<Covers>) -> Self {

The lowercased family name.
    pub fn as_str(&self) -> &str {

The user-set coverage of the font family.
    pub fn covers(&self) -> Option<&Regex> {

Defines which codepoints a font family will be used for.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum Covers {

Covers all codepoints except those used both in Latin and CJK fonts.
    LatinInCjk,

Covers the set of codepoints for which the regex matches.
    Regex(Regex),

Retrieve the regex for the coverage.
    pub fn as_regex(&self) -> &Regex {

Covers all codepoints except those used both in Latin and CJK fonts.
    "latin-in-cjk" => Covers::LatinInCjk,

Font family fallback list.

Must contain at least one font.
    #[derive(Debug, Default, Clone, PartialEq, Hash)]
    pub struct FontList(pub Vec<FontFamily>);

Resolve a prioritized iterator over the font families.
    pub fn families(styles: StyleChain<'_>) -> impl Iterator<Item = &'_ FontFamily> + Clone {

Resolve the font variant.
    pub fn variant(styles: StyleChain) -> FontVariant {

The size of text.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct TextSize(pub Length);

Specifies the top edge of text.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum TopEdge {

An edge specified via font metrics or bounding box.
    Metric(TopEdgeMetric),

An edge specified as a length.
    Length(Length),

Metrics that describe the top edge of text.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum TopEdgeMetric {

The font's ascender, which typically exceeds the height of all glyphs.
    Ascender,

The approximate height of uppercase letters.
    CapHeight,

The approximate height of non-ascending lowercase letters.
    XHeight,

The baseline on which the letters rest.
    Baseline,

The top edge of the glyph's bounding box.
    Bounds,

Specifies the top edge of text.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum BottomEdge {

An edge specified via font metrics or bounding box.
    Metric(BottomEdgeMetric),

An edge specified as a length.
    Length(Length),

Metrics that describe the bottom edge of text.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum BottomEdgeMetric {

The baseline on which the letters rest.
    Baseline,

The font's descender, which typically exceeds the depth of all glyphs.
    Descender,

The bottom edge of the glyph's bounding box.
    Bounds,

The direction of text and inline objects in their line.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct TextDir(pub Smart<Dir>);

A selection into the Stylistic Alternates.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Alternates(u32);

A set of stylistic sets to enable.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct StylisticSets(u32);

Converts this set into a Typst array of values.
    pub fn into_array(self) -> Array {

Returns whether this set contains a particular stylistic set.
    pub fn has(self, ss: u8) -> bool {

Returns an iterator over all stylistic sets to enable.
    pub fn sets(self) -> impl Iterator<Item = u8> {

Which kind of numbers / figures to select.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum NumberType {

Numbers that fit well with capital text (the OpenType `lnum`
font feature).
    Lining,

Numbers that fit well into a flow of upper- and lowercase text (the
OpenType `onum` font feature).
    OldStyle,

The width of numbers / figures.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum NumberWidth {

Numbers with glyph-specific widths (the OpenType `pnum` font feature).
    Proportional,

Numbers of equal width (the OpenType `tnum` font feature).
    Tabular,

OpenType font features settings.
    #[derive(Debug, Default, Clone, Eq, PartialEq, Hash)]
    pub struct FontFeatures(pub SmallVec<[(Tag, u32); 2]>);

Collect the OpenType features to apply.
    pub fn features(styles: StyleChain) -> Vec<Feature> {

Process the language and region of a style chain into a
rustybuzz-compatible BCP 47 language.
    pub fn language(styles: StyleChain) -> rustybuzz::Language {

A toggle that turns on and off alternatingly if folded.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct ItalicToggle(pub bool);

A delta that is summed up when folded.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct WeightDelta(pub i64);

Costs for various layout decisions.

Costs are updated (prioritizing the later value) when folded.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    #[non_exhaustive]
    pub struct Costs {

Whether a codepoint is Unicode `Default_Ignorable`.
    pub fn is_default_ignorable(c: char) -> bool {

The set of Unicode default ignorables.
    const DEFAULT_IGNORABLE_DATA: CodePointSetDataBorrowed =

Checks for font families that are not available.
    fn check_font_list(engine: &mut Engine, list: &Spanned<FontList>) {


## text/raw.rs

Raw text with optional syntax highlighting.

Displays the text verbatim and in a monospace font. This is typically used
to embed computer code into a document.

Text given to this element will ignore markup syntax, such as `[*strong*]`
or `[_emphasis_]`, and will be displayed verbatim. If you would like to
display content with a monospace font while still allowing markup syntax,
instead of using @raw, you can explicitly set the text font to a monospace
font with the @text.font parameter.

Raw elements are mainly produced with their @raw:syntax[dedicated syntax] by
enclosing text with either one or three-plus backtick characters (``` ` ```)
on both sides. When using three or more backticks, text immediately after
the initial backticks will be treated as a @raw.lang[language tag] used for
syntax highlighting, and the raw text begins after the first whitespace.

= Example <example>
````example
Adding `rbx` to `rcx` gives
the desired result.

What is ```rust fn main()``` in Rust
would be ```c int main()``` in C.

```rust
fn main() {
    println!("Hello World!");
}
```

This has ``` `backticks` ``` in it
(but the spaces are trimmed). And
``` here``` the leading space is
also trimmed.
````

You can also construct a @raw element programmatically from a string (and
provide the language tag via the optional @raw.lang[`lang`] parameter).

```example
#raw("fn " + "main() {}", lang: "rust")
```

If no syntax highlighting is available by default for your specified
language tag (or if you want to override the built-in definition), you may
provide a custom syntax specification file to the @raw.syntaxes[`syntaxes`]
parameter.

= Styling <styling>
By default, the `raw` element uses the `DejaVu Sans Mono` font (included
with Typst), with a smaller font size of `{0.8em}` (that is, 80% of the
global font size). This is because monospace fonts tend to be visually
larger than non-monospace fonts.

You can customize these properties with show-set rules:

````example
// Switch to Cascadia Code for both
// inline and block raw.
#show raw: set text(font: "Cascadia Code")

// Reset raw blocks to the same size as normal text,
// but keep inline raw at the reduced size.
#show raw.where(block: true): set text(1em / 0.8)

Now using the `Cascadia Code` font for raw text.
Here's some Python code. It looks larger now:

```py
def python():
  return 5 + 5
```
````

In addition, you can customize the syntax highlighting colors by setting a
custom theme through the @raw.theme[`theme`] parameter.

For complete customization of the appearance of a raw block, a show rule on
@raw.line could be helpful, such as to add line numbers.

Note that in raw text, typesetting features like
@text.hyphenate[hyphenation], @text.overhang[overhang],
@text.cjk-latin-spacing[CJK-Latin spacing], and (for raw blocks)
@par.justify[justification] will be disabled by default.

= Syntax <syntax>
This function has dedicated syntax that produces a raw element in both
markup and code mode. You can enclose text in one or three-plus backtick
characters (``` ` ```) on both sides to make it raw. The number of backticks
must be the same on both sides, and the enclosed text cannot contain a group
of that many backticks in a row. Writing just two backticks (``` `` ```)
produces empty raw text.

Notable differences from Markdown include that single backticks can enclose
text spanning multiple lines without removing indentation, and that the
three-plus backtick syntax still interprets language tags when used inline.

Raw text enclosed in _single_ backticks has no way to specify a language tag
and is always treated as inline for use within a paragraph, i.e. the
@raw.block[`block`] parameter is `{false}`.

Raw syntax using _three or more_ backticks has the following properties:

- *After the initial backticks, the raw block is only terminated by a
  sequence of the same number of backticks*

  To include text containing a sequence of backticks, the initial and final
  backticks must have at least one more backtick than the sequence.

- *If the raw text contains a linebreak, it will be block-level, otherwise
  it will be inline*

  This sets the @raw.block[`block`] parameter to `{true}` or `{false}`
  accordingly.

- *Text immediately after the initial backticks, up to the first whitespace,
  is treated as a _language tag_ used for syntax highlighting*

  The specific rules for which text can be treated as the language tag are
  planned to change, and are @raw:language-tag-changes[explained in detail
  below.]

- *The initial and final lines have special trimming behavior*

  For the initial line, if all characters following the initial backticks or
  language tag are whitespace, the entire line will be trimmed. However, if
  there are non-whitespace characters on that line, only a single space
  immediately following the initial backticks or language tag will be
  trimmed if present.

  If the final line is entirely whitespace up to the closing backticks, it
  will be trimmed. Otherwise, if the last non-whitespace character of the
  final line is a backtick, then one space character will be trimmed from
  the end of the line if present.

- *Common indentation at the beginning of lines is trimmed*

  Typst will remove initial whitespace at the beginning of lines in the raw
  text that is shared between all lines, i.e. common indentation. Although
  this excludes text on the line with the initial backticks.

  Typst first finds the line with the fewest initial whitespace characters
  that contains some non-whitespace characters, including the line with the
  closing backticks. Then Typst trims characters from every line equal to
  the number of initial whitespace characters in that line. Lines which are
  only whitespace will remove the same number of characters until they are
  empty, but will keep any extra trailing whitespace.

  #let code-point = "https://www.unicode.org/glossary/#code_point"

  Note that this check treats tabs and spaces as equivalent characters for
  simplicity, and that it operates on numbers of #link(code-point)[Unicode
  code points], i.e. characters, not on byte lengths.

These properties of the three-plus backtick syntax allow for some use cases
that may not be obvious:

- To write text containing a sequence of backticks, enclose it with one or
  more backticks than the sequence:
  ````` ```` enclosed```backticks```` `````

- To write text that starts or ends with a backtick, add a space inside the
  opening and closing backticks: ```` ``` `backticks` ``` ````

- To write inline text highlighted with a language tag, add a space between
  the language tag and the text ````rust ```rust fn main() {}``` ````

- To write inline text without any language tag, add a space after the
  initial backticks: ```` ``` text``` ```` or use the single backtick
  syntax: ``` `text` ```

== Embedding strings with raw syntax <embedding-strings>
A common use-case for raw syntax is to embed data as strings with formatting
by accessing the `.text` field on raw content to get the underlying string.
This may also be paired with the @bytes constructor to convert the string to
bytes.

````example
An inline YAML dictionary via `.text`

#yaml(bytes(
  ```yaml
  Magic:
    limited-by: Mana
  Pokémon:
    limited-by: Energy
  Yu-Gi-Oh:
    limited-by: false
  ```.text
  //  ^^^^ used as a string
))
````

== Language tag changes <language-tag-changes>

When using raw syntax with three or more backticks, text immediately after
the initial backticks (up to the first whitespace) is treated as a
@raw.lang[language tag]. However in the current version of Typst, only text
that would be a valid Typst identifier is treated as the language tag. The
first character not valid for an identifier will be interpreted as starting
the raw text.

For example, in the current verion of Typst, if a raw block starts with
`C++`, the identifier `C` will be the language tag, and the raw text will
start with `++`. If a raw block starts with `++C`, it will have no language
tag and the raw text will start with `++C`.

To use language tags that are not valid as identifiers in the current
version of Typst, you must use the @raw.lang[`lang`] parameter, either by
calling the constructor with a string: ```typ #raw("text", lang: "...")```,
or by writing a set rule: ```typ #set raw(lang: "...")```.

In the next version of Typst, _all text_ up to the first whitespace or
backtick will be treated as the language tag, allowing a wider character set
for language tags. Tags including spaces or backticks will still need to be
set manually via the @raw.lang[`lang`] parameter.

Typst will alert you if your raw blocks will be interpreted differently in
the next Typst version by emitting a warning.
    #[elem(
    scope,
    title = "Raw Text / Code",
    Synthesize,
    Locatable,
    Tagged,
    ShowSet,
    LocalName,
    Figurable,
    PlainText
    )]
    pub struct RawElem {

The raw text.

You can also use raw blocks creatively to create custom syntaxes for
your automations.

#example(
  title: "Implementing a DSL using raw and show rules",
  ````
  // Parse numbers in raw blocks with the
  // `mydsl` tag and sum them up.
  #show raw.where(lang: "mydsl"): it => {
    let sum = 0
    for part in it.text.split("+") {
      sum += int(part.trim())
    }
    sum
  }

  ```mydsl
  1 + 2 + 3 + 4 + 5
  ```
  ````
)
    #[required]
    pub text: RawContent,

Whether the raw text is displayed as a separate block.

In markup mode, using one-backtick notation makes this `{false}`. Using
three-backtick notation makes it `{true}` if the enclosed content
contains at least one line break.

````example
// Display inline code in a small box
// that retains the correct baseline.
#show raw.where(block: false): box.with(
  fill: luma(240),
  inset: (x: 3pt, y: 0pt),
  outset: (y: 3pt),
  radius: 2pt,
)

// Display block code in a larger block
// with more padding.
#show raw.where(block: true): block.with(
  fill: luma(240),
  inset: 10pt,
  radius: 4pt,
)

With `rg`, you can search through your files quickly.
This example searches the current directory recursively
for the text `Hello World`:

```bash
rg "Hello World"
```
````
    #[default(false)]
    pub block: bool,

The language to interpret the raw text as for syntax highlighting.

In @html[HTML export], this sets the `data-lang` attribute of the
generated @html.code element.

Apart from typical language tags known from Markdown, this supports the
`{"typ"}`, `{"typc"}`, and `{"typm"}` tags for
@reference:syntax:markup[Typst markup],
@reference:syntax:code[Typst code], and
@reference:syntax:math[Typst math], respectively.

````example
```typ
This is *Typst!*
```

This is ```typ also *Typst*```, but inline!
````
    pub lang: Option<EcoString>,

The horizontal alignment that each line in a raw block should have. This
option is ignored if this is not a raw block (if specified
`block: false` or single backticks were used in markup mode).

By default, this is set to `{start}`, meaning that raw text is aligned
towards the start of the text direction inside the block by default,
regardless of the current context's alignment (allowing you to center
the raw block itself without centering the text inside it, for example).

````example
#set raw(align: center)

```typc
let f(x) = x
code = "centered"
```
````
    #[default(HAlignment::Start)]
    pub align: HAlignment,

Additional syntax definitions to load. The syntax definitions should be
in the
#link("https://www.sublimetext.com/docs/syntax.html")[`sublime-syntax`
file format].

You can pass any of the following values:

- A path string or @path to load a syntax file from.
- Raw bytes from which the syntax should be decoded.
- An array where each item is one of the above.

````example
#set raw(syntaxes: "SExpressions.sublime-syntax")

```sexp
(defun factorial (x)
  (if (zerop x)
    ; with a comment
    1
    (* x (factorial (- x 1)))))
```
````
    #[parse(match args.named("syntaxes")? {
    Some(sources) => Some(RawSyntax::load(engine.world, sources)?),
    None => None,
    })]
    #[fold]
    pub syntaxes: Derived<OneOrMultiple<DataSource>, Vec<RawSyntax>>,

The theme to use for syntax highlighting. Themes should be in the
#link("https://www.sublimetext.com/docs/color_schemes_tmtheme.html")[`tmTheme` file format].

You can pass any of the following values:

- `{none}`: Disables syntax highlighting.
- `{auto}`: Highlights with Typst's default theme.
- A path string or @path to load a theme file from.
- Raw bytes from which the theme should be decoded.

Applying a theme only affects the color of specifically highlighted
text. It does not consider the theme's foreground and background
properties, so that you retain control over the color of raw text. You
can apply the foreground color yourself with the @text function and the
background with a @block.fill[filled block]. You could also use the @xml
function to extract these properties from the theme.

````example
#set raw(theme: "halcyon.tmTheme")
#show raw: it => block(
  fill: rgb("#1d2433"),
  inset: 8pt,
  radius: 5pt,
  text(fill: rgb("#a2aabc"), it)
)

```typ
= Chapter 1
#let hi = "Hello World"
```
````
    #[parse(match args.named::<Spanned<Smart<Option<DataSource>>>>("theme")? {
    Some(Spanned { v: Smart::Custom(Some(source)), span }) => Some(Smart::Custom(
    Some(RawTheme::load(engine.world, Spanned::new(source, span))?)
    )),
    Some(Spanned { v: Smart::Custom(None), .. }) => Some(Smart::Custom(None)),
    Some(Spanned { v: Smart::Auto, .. }) => Some(Smart::Auto),
    None => None,
    })]
    pub theme: Smart<Option<Derived<DataSource, RawTheme>>>,

The size for a tab stop in spaces. A tab is replaced with enough spaces
to align with the next multiple of the size.

````example
#set raw(tab-size: 8)
```tsv
Year	Month	Day
2000	2	3
2001	2	1
2002	3	10
```
````
    #[default(2)]
    pub tab_size: usize,

The stylized lines of raw text.

Made accessible for the @raw.line[`raw.line` element]. Allows more
styling control in `show` rules.
    #[synthesized]
    pub lines: Vec<Packed<RawLine>>,

    #[scope]
    #[elem]
The supported language names and tags.
    pub fn languages() -> Vec<(&'static str, Vec<&'static str>)> {

The content of the raw text.
    #[derive(Debug, Clone, Hash)]
    pub enum RawContent {

From a string.
    Text(EcoString),

From lines of text.
    Lines(EcoVec<(EcoString, Span)>),

Returns or synthesizes the text content of the raw text.
    fn get(&self) -> EcoString {

A loaded syntax.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct RawSyntax(Arc<ManuallyHash<SyntaxSet>>);

Load syntaxes from sources.
    fn load(

Decode a syntax from a loaded source.
    #[comemo::memoize]
    #[typst_macros::time(name = "load syntaxes")]
    fn decode(bytes: &Bytes) -> LoadResult<RawSyntax> {

Return the underlying syntax set.
    fn get(&self) -> &SyntaxSet {

A loaded syntect theme.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct RawTheme(Arc<ManuallyHash<synt::Theme>>);

Load a theme from a data source.
    fn load(

Decode a theme from bytes.
    #[comemo::memoize]
    fn decode(bytes: &Bytes) -> LoadResult<RawTheme> {

Get the underlying syntect theme.
    pub fn get(&self) -> &synt::Theme {

A highlighted line of raw text.

This is a helper element that is synthesized by @raw elements.

It allows you to access various properties of the line, such as the line
number, the raw non-highlighted text, the highlighted text, and whether it
is the first or last line of the raw block.
    #[elem(name = "line", title = "Raw Text / Code Line", Tagged, PlainText)]
    pub struct RawLine {

The line number of the raw line inside of the raw block, starts at 1.
    #[required]
    pub number: i64,

The total number of lines in the raw block.
    #[required]
    pub count: i64,

The line of raw text.
    #[required]
    pub text: EcoString,

The highlighted raw text.
    #[required]
    pub body: Content,

Wrapper struct for the state required to highlight Typst code.
    struct ThemedHighlighter<'a> {

The code being highlighted.
    code: &'a str,

The current node being highlighted.
    node: LinkedNode<'a>,

The highlighter.
    highlighter: synt::Highlighter<'a>,

The current scopes.
    scopes: Vec<syntect::parsing::Scope>,

The current highlighted line.
    current_line: Vec<Content>,

The range of the current line.
    range: Range<usize>,

The current line number.
    line: usize,

The function to style a piece of text.
    style_fn: StyleFn<'a>,

The function to append a line.
    line_fn: LineFn<'a>,

Style a piece of text with a syntect style.
    fn styled(

Create a syntect theme item.
    fn item(

Replace tabs with spaces to align with multiples of `tab_size`.
    fn align_tabs(text: &str, tab_size: usize) -> EcoString {

The syntect syntax definitions.

Syntax set is generated from the syntaxes from the `bat` project
<https://github.com/sharkdp/bat/tree/master/assets/syntaxes>
    pub static RAW_SYNTAXES: LazyLock<syntect::parsing::SyntaxSet> =

The default theme used for syntax highlighting.
    pub static RAW_THEME: LazyLock<synt::Theme> = LazyLock::new(|| synt::Theme {


## text/shift.rs

Renders text in subscript.

The text is rendered smaller and its baseline is lowered.

= Example <example>
```example
Revenue#sub[yearly]
```
    #[elem(title = "Subscript", Tagged)]
    pub struct SubElem {

Whether to use subscript glyphs from the font if available.

Ideally, subscripts glyphs are provided by the font (using the `subs`
OpenType feature). Otherwise, Typst is able to synthesize subscripts by
lowering and scaling down regular glyphs.

When this is set to `{false}`, synthesized glyphs will be used
regardless of whether the font provides dedicated subscript glyphs. When
`{true}`, synthesized glyphs may still be used in case the font does not
provide the necessary subscript glyphs.

```example
N#sub(typographic: true)[1]
N#sub(typographic: false)[1]
```
    #[default(true)]
    pub typographic: bool,

The downward baseline shift for synthesized subscripts.

This only applies to synthesized subscripts. In other words, this has no
effect if `typographic` is `{true}` and the font provides the necessary
subscript glyphs.

If set to `{auto}`, the baseline is shifted according to the metrics
provided by the font, with a fallback to `{0.2em}` in case the font does
not define the necessary metrics.

When using multiple fonts, it might be necessary to set `baseline` and
@sub.size[`size`] explicitly. See @super.baseline[`super`] for an
example.
    pub baseline: Smart<Length>,

The font size for synthesized subscripts.

This only applies to synthesized subscripts. In other words, this has no
effect if `typographic` is `{true}` and the font provides the necessary
subscript glyphs.

If set to `{auto}`, the size is scaled according to the metrics provided
by the font, with a fallback to `{0.6em}` in case the font does not
define the necessary metrics.
    pub size: Smart<TextSize>,

The text to display in subscript.
    #[required]
    pub body: Content,

Renders text in superscript.

The text is rendered smaller and its baseline is raised.

= Example <example>
```example
1#super[st] try!
```
    #[elem(title = "Superscript", Tagged)]
    pub struct SuperElem {

Whether to use superscript glyphs from the font if available.

Ideally, superscripts glyphs are provided by the font (using the `sups`
OpenType feature). Otherwise, Typst is able to synthesize superscripts
by raising and scaling down regular glyphs.

When this is set to `{false}`, synthesized glyphs will be used
regardless of whether the font provides dedicated superscript glyphs.
When `{true}`, synthesized glyphs may still be used in case the font
does not provide the necessary superscript glyphs.

```example
N#super(typographic: true)[1]
N#super(typographic: false)[1]
```
    #[default(true)]
    pub typographic: bool,

The downward baseline shift for synthesized superscripts.

This only applies to synthesized superscripts. In other words, this has
no effect if `typographic` is `{true}` and the font provides the
necessary superscript glyphs.

If set to `{auto}`, the baseline is shifted according to the metrics
provided by the font, with a fallback to `{-0.5em}` in case the font
does not define the necessary metrics.

Note that, since the baseline shift is applied downward, you will need
to provide a negative value for the content to appear as raised above
the normal baseline.

Sometimes it is necessary to set `baseline` and @super.size[`size`]
explicitly. In the following example, the superscripted text uses
multiple fonts with incompatible metrics. To avoid misalignment, we
override the metrics for all fonts.

```example
#let tz(timezone) = text(
  font: "Roboto",
  smallcaps(timezone, all: true),
)

/ Per-font metrics:
  14:00#super[#tz[UTC], not #tz[CET]]

#set super(
  baseline: -0.4em,
  size: 0.6em,
  typographic: false,
)
/ Unified metrics:
  14:00#super[#tz[UTC], not #tz[CET]]
```
    pub baseline: Smart<Length>,

The font size for synthesized superscripts.

This only applies to synthesized superscripts. In other words, this has
no effect if `typographic` is `{true}` and the font provides the
necessary superscript glyphs.

If set to `{auto}`, the size is scaled according to the metrics provided
by the font, with a fallback to `{0.6em}` in case the font does not
define the necessary metrics.
    pub size: Smart<TextSize>,

The text to display in superscript.
    #[required]
    pub body: Content,

Configuration values for sub- or superscript text.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct ShiftSettings {

Whether the OpenType feature should be used if possible.
    pub typographic: bool,

The baseline shift of the script, relative to the outer text size.

For superscripts, this is positive. For subscripts, this is negative. A
value of [`Smart::Auto`] indicates that the value should be obtained
from font metrics.
    pub shift: Smart<Em>,

The size of the script, relative to the outer text size.

A value of [`Smart::Auto`] indicates that the value should be obtained
from font metrics.
    pub size: Smart<Em>,

The kind of script (either a subscript, or a superscript).

This is used to know which OpenType table to use to resolve
[`Smart::Auto`] values.
    pub kind: ScriptKind,

Returns the default metrics for this script kind.

This can be used as a last resort if neither the user nor the font
provided those metrics.
    pub fn default_metrics(self) -> &'static ScriptMetrics {

Reads the script metrics from the font table for to this script kind.
    pub fn read_metrics(self, font_metrics: &FontMetrics) -> &ScriptMetrics {

The corresponding OpenType feature.
    pub const fn feature(self) -> Tag {


## text/smallcaps.rs

Displays text in small capitals.

= Example <example>
```example
Hello \
#smallcaps[Hello]
```

= Smallcaps fonts <smallcaps-fonts>
By default, this uses the `smcp` and `c2sc` OpenType features on the font.
Not all fonts support these features. Sometimes, smallcaps are part of a
dedicated font. This is, for example, the case for the _Latin Modern_ family
of fonts. In those cases, you can use a show-set rule to customize the
appearance of the text in smallcaps:

```typ
#show smallcaps: set text(font: "Latin Modern Roman Caps")
```

In the future, this function will support synthesizing smallcaps from normal
letters, but this is not yet implemented.

= Smallcaps headings <smallcaps-headings>
You can use a @reference:styling:show-rules[show rule] to apply smallcaps
formatting to all your headings. In the example below, we also center-align
our headings and disable the standard bold font.

```example
#set par(justify: true)
#set heading(numbering: "I.")

#show heading: smallcaps
#show heading: set align(center)
#show heading: set text(
  weight: "regular"
)

= Introduction
#lorem(40)
```
    #[elem(title = "Small Capitals")]
    pub struct SmallcapsElem {

Whether to turn uppercase letters into small capitals as well.

Unless overridden by a show rule, this enables the `c2sc` OpenType
feature.

```example
#smallcaps(all: true)[UNICEF] is an
agency of #smallcaps(all: true)[UN].
```
    #[default(false)]
    pub all: bool,

The content to display in small capitals.
    #[required]
    pub body: Content,

What becomes small capitals.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Smallcaps {

Minuscules become small capitals.
    Minuscules,

All letters become small capitals.
    All,


## text/smartquote.rs

A language-aware quote that reacts to its context.

Automatically turns into an appropriate opening or closing quote based on
the active @text.lang[text language].

= Example <example>
```example
"This is in quotes."

#set text(lang: "de")
"Das ist in Anführungszeichen."

#set text(lang: "fr")
"C'est entre guillemets."
```

= Syntax <syntax>
This function also has dedicated syntax: The normal quote characters (`'`
and `"`). Typst automatically makes your quotes smart.
    #[elem(name = "smartquote", PlainText)]
    pub struct SmartQuoteElem {

Whether this should be a double quote.
    #[default(true)]
    pub double: bool,

Whether smart quotes are enabled.

To disable smartness for a single quote, you can also escape it with a
backslash.

```example
#set smartquote(enabled: false)

These are "dumb" quotes.
```
    #[default(true)]
    pub enabled: bool,

Whether to use alternative quotes.

Does nothing for languages that don't have alternative quotes, or if
explicit quotes were set.

```example
#set text(lang: "de")
#set smartquote(alternative: true)

"Das ist in anderen Anführungszeichen."
```
    #[default(false)]
    pub alternative: bool,

The quotes to use.

- When set to `{auto}`, the appropriate single quotes for the
  @text.lang[text language] will be used. This is the default.
- Custom quotes can be passed as a string, array, or dictionary of
  either
  - @str[string]: a string consisting of two characters containing the
    opening and closing double quotes (characters here refer to Unicode
    grapheme clusters)
  - @array[array]: an array containing the opening and closing double
    quotes
  - @dictionary[dictionary]: a dictionary containing the double and
    single quotes, each specified as either `{auto}`, string, or array

```example
#set text(lang: "de")
'Das sind normale Anführungszeichen.'

#set smartquote(quotes: "()")
"Das sind eigene Anführungszeichen."

#set smartquote(quotes: (single: ("[[", "]]"),  double: auto))
'Das sind eigene Anführungszeichen.'
```
    pub quotes: Smart<SmartQuoteDict>,

A smart quote substitutor with zero lookahead.
    #[derive(Debug, Clone)]
    pub struct SmartQuoter {

The amount of quotes that have been opened.
    depth: u8,

Each bit indicates whether the quote at this nesting depth is a double.
Maximum supported depth is thus 32.
    kinds: u32,

Start quoting.
    pub fn new() -> Self {

Determine which smart quote to substitute given this quoter's nesting
state and the character immediately preceding the quote.
    pub fn quote<'a>(

The top of our quotation stack. Returns `Some(double)` for the most
recently opened quote or `None` if we didn't open one.
    fn top(&self) -> Option<bool> {

Push onto the quotation stack.
    fn push(&mut self, double: bool) {

Pop from the quotation stack.
    fn pop(&mut self) {

Whether the character is an opening bracket, parenthesis, or brace.
    fn is_opening_bracket(c: char) -> bool {

Decides which quotes to substitute smart quotes with.
    pub struct SmartQuotes<'s> {

The opening single quote.
    pub single_open: &'s str,

The closing single quote.
    pub single_close: &'s str,

The opening double quote.
    pub double_open: &'s str,

The closing double quote.
    pub double_close: &'s str,

Retrieve the smart quotes as configured by the current styles.
    pub fn get_in(styles: StyleChain<'s>) -> Self {

Create a new `Quotes` struct with the given quotes, optionally falling
back to the defaults for a language and region.

The language should be specified as an all-lowercase ISO 639-1 code, the
region as an all-uppercase ISO 3166-alpha2 code.

Currently, the supported languages are: English, Czech, Danish, German,
Swiss / Liechtensteinian German, Estonian, Icelandic, Italian, Latin,
Lithuanian, Latvian, Slovak, Slovenian, Spanish, Bosnian, Finnish,
Swedish, French, Swiss French, Hungarian, Polish, Romanian, Japanese,
Traditional Chinese, Russian, Norwegian, Hebrew, Galician and Croatian.

For unknown languages, the English quotes are used as fallback.
    pub fn get(

The opening quote.
    pub fn open(&self, double: bool) -> &'s str {

The closing quote.
    pub fn close(&self, double: bool) -> &'s str {

Get the fallback "dumb" quotes for when smart quotes are disabled.
    pub fn fallback(double: bool) -> &'static str {

An opening and closing quote.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct SmartQuoteSet {

A dict of single and double quotes.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct SmartQuoteDict {


## text/space.rs

A text space.
    #[elem(Unlabellable, PlainText, Repr)]
    pub struct SpaceElem {}

Get the globally shared space element.
    pub fn shared() -> &'static Content {

