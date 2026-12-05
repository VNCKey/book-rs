# Referencia: model

## model/asset.rs

Adds a custom file to a bundle.

This function creates a single file in a @reference:bundle[bundle], from
@bytes[raw byte data]. Unlike @document[documents], assets will be emitted
as-is without undergoing compilation.

The `asset` function can be combined with @read to copy a file from the
project into the output bundle. The first argument to `asset` defines the
output path for the asset in the bundle, while the path passed to `read`
defines where in the project to read the data from.

```typ
// Copy the file `styles.css` into the bundle.
#asset("styles.css", read("styles.css"))
```

That said, `asset` is not tied to `read`. You can also generate bytes
directly or use a function like @json.encode to emit serialized data.

```typ
// Emits a JSON file with the number
// of headings in the document.
#context {
  let headings = query(heading)
  let meta = (
    count: headings.len(),
  )
  asset("meta.json", json.encode(meta))
}

#document("doc.pdf")[
  = Introduction
  = Conclusion
]
```

This would emit a `meta.json` file with the following contents into the
resulting bundle:

```json
{
  "count": 2
}
```

This function may only be used in the @reference:bundle[bundle] target.
    #[elem(Locatable)]
    pub struct AssetElem {

The path in the bundle at which the asset will be placed.

May contain interior slashes, in which case intermediate directories
will be automatically created.
    #[required]
    pub path: BundlePath,

The raw data that will be written into the file at the specified path.

If a string is given, it will be encoded using UTF-8.
    #[required]
    pub data: AssetData,

The raw data for an asset.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct AssetData(pub Bytes);


## model/bibliography.rs

A bibliography / reference listing.

You can create a new bibliography by calling this function with a path to a
bibliography file in either one of two formats:

- A Hayagriva `.yaml`/`.yml` file. Hayagriva is a new bibliography file
  format designed for use with Typst. Visit its
  #link("https://github.com/typst/hayagriva/blob/main/docs/file-format.md")[documentation]
  for more details.
- A BibLaTeX `.bib` file.

As soon as you add a bibliography somewhere in your document, you can start
citing things with reference syntax (`[@key]`) or explicit calls to the
@cite[citation] function (`[#cite(<key>)]`). The bibliography will only show
entries for works that were referenced in the document.

= Example <example>
```example
This was already noted by
pirates long ago. @arrgh

Multiple sources say ...
@arrgh @netwok.

#bibliography("works.bib")
```

= Styles <styles>
Typst offers a wide selection of built-in
@bibliography.style[citation and bibliography styles]. Beyond those, you can
add and use custom #link("https://citationstyles.org/")[CSL] (Citation Style
Language) files. Wondering which style to use? Here are some good defaults
based on what discipline you're working in:

#docs-table(
  table.header[Fields][Typical Styles],

  [Engineering, IT],
  [`{"ieee"}`],

  [Psychology, Life Sciences],
  [`{"apa"}`],

  [Social sciences],
  [`{"chicago-author-date"}`],

  [Humanities],
  [`{"mla"}`, `{"chicago-notes"}`, `{"harvard-cite-them-right"}`],

  [Economics],
  [`{"harvard-cite-them-right"}`],

  [Physics],
  [`{"american-physics-society"}`],
)

= Multiple bibliographies <multiple-bibliographies>
When a Typst document contains multiple bibliographies, each citation is
assigned to one of them. By default, Typst will automatically pick a
suitable bibliography (typically, the closest following one that contains
the referenced citation key). This covers common cases like by-chapter or
thematic bibliographies. For more fine-grained control, citations can be
explicitly targeted by a bibliography through a
@bibliography.target[`target`] selector.
    #[elem(Locatable, Synthesize, ShowSet, LocalName)]
    pub struct BibliographyElem {

One or multiple paths to or raw bytes for Hayagriva `.yaml` and/or
BibLaTeX `.bib` files.

This can be a:
- A path string or @path to load a bibliography file from.
- Raw bytes from which the bibliography should be decoded.
- An array where each item is one of the above.
    #[required]
    #[parse(
    let sources = args.expect("sources")?;
    Bibliography::load(engine.world, sources)?
    )]
    pub sources: Derived<OneOrMultiple<DataSource>, Bibliography>,

The title of the bibliography.

- When set to `{auto}`, an appropriate title for the
  @text.lang[text language] will be used. This is the default.
- When set to `{none}`, the bibliography will not have a title.
- A custom title can be set by passing content.

The bibliography's heading will not be numbered by default, but you can
force it to be with a show-set rule:
`{show bibliography: set heading(numbering: "1.")}`
    pub title: Smart<Option<Content>>,

Whether to include all works from the given bibliography files, even
those that weren't cited in the document.

To selectively add individual cited works without showing them, you can
also use the `cite` function with @cite.form[`form`] set to `{none}`.
    #[default(false)]
    pub full: bool,

The bibliography style.

This can be:
- A string with the name of one of the built-in styles (see below). Some
  of the styles listed below appear twice, once with their full name and
  once with a short alias.
- A path string or @path to a
  #link("https://citationstyles.org/")[CSL file].
- Raw bytes from which a CSL style should be decoded.
    #[parse(match args.named::<Spanned<CslSource>>("style")? {
    Some(source) => Some(CslStyle::load(engine, source)?),
    None => None,
    })]
    #[default({
    let default = ArchivedStyle::InstituteOfElectricalAndElectronicsEngineers;
    Derived::new(CslSource::Named(default, None), CslStyle::from_archived(default))
    })]
    pub style: Derived<CslSource, CslStyle>,

Defines which citations to include in the bibliography.

Typst will automatically assign each citation in the document to a
bibliography. Concretely, a citation will be assigned to (in order of
precedence)
+ the first bibliography that includes it in its `target` selector; or
  if no such bibliography exists
+ the closest _following_ bibliography with `{target: auto}` that
  contains its key; or if no such bibliography follows
+ the closest _preceding_ bibliography with `{target: auto}` that
  contains its key.

#example(
  title: [Local bibliography],
  ```
  #let info(body) = block(
    stroke: (left: 1.5pt + blue),
    fill: aqua.lighten(50%),
    inset: 1em,
    context {
      body
      show divider: set block(spacing: 1.2em)
      divider()
      bibliography(
        "works.bib",
        title: none,
        target: selector(cite).within(here()),
        style: "mla",
      )
    }
  )

  = On the matter of dumplings
  In recent years, we can observe an uptick in
  dumpling consumption across the board. @netwok

  #info[
    Dumplings are particularly enjoyed
    among pirates. @arrgh
  ]

  #bibliography("works.bib")
  ```
)
    pub target: Smart<LocatableSelector>,

Conceptually groups this bibliography with other bibliographies for
numbering purposes. Bibliographies in the same group will assign
consecutive citation numbers.

This can be:
- `{none}`: The bibliography will be numbered in isolation.
- `{auto}`: The bibliography will be consecutively numbered with all
  other bibliographies in the `{auto}` group.
- A @str[string]: The bibliography will be consecutively numbered with
  all other bibliographies with the same `group` value.

The `{auto}` group works just like any string group, but it is the
canonical default group.

#example(
  title: [Consecutive citation numbers],
  ```
  #show bibliography: set heading(
    offset: 1,
  )

  = First part
  Starts at one: @netwok @arrgh
  #bibliography(
    "works.bib",
    style: "ieee",
  )

  = Second part
  Continues with three: @distress
  #bibliography(
    "works.bib",
    style: "nlm-citation-sequence",
  )
  ```
)

#example(
  title: [Separate citation numbers],
  ```
  #show bibliography: set heading(
    offset: 1,
  )
  #set bibliography(group: none)

  = First part
  Starts at one: @netwok @arrgh
  #bibliography(
    "works.bib",
    style: "ieee",
  )

  = Second part
  Resets to one: @distress
  #bibliography(
    "works.bib",
    style: "nlm-citation-sequence",
  )
  ```
)
    #[default(Some(Smart::Auto))]
    pub group: Option<Smart<EcoString>>,

The language setting where the bibliography is.
    #[internal]
    #[synthesized]
    pub lang: Lang,

The region setting where the bibliography is.
    #[internal]
    #[synthesized]
    pub region: Option<Region>,

Whether any bibliography contains the given key.
    pub fn has(engine: &mut Engine, key: Label, span: Span) -> bool {

Find all bibliography keys.
    pub fn keys(

Produces the heading for the bibliography, if any.
    pub fn realize_title(&self, styles: StyleChain) -> Option<Content> {

A loaded bibliography.
    #[derive(Clone, PartialEq, Hash)]
    pub struct Bibliography(

Load a bibliography from data sources.
    fn load(

Decode a bibliography from loaded data sources.
    #[comemo::memoize]
    #[typst_macros::time(name = "load bibliography")]
    fn decode(data: &[Loaded]) -> SourceResult<Bibliography> {

Decode on library from one data source.
    fn decode_library(loaded: &Loaded) -> SourceResult<Library> {

Format a BibLaTeX loading error.
    fn format_biblatex_error(errors: Vec<BibLaTeXError>) -> LoadError {

A loaded CSL style.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct CslStyle(Arc<ManuallyHash<citationberg::IndependentStyle>>);

Load a CSL style from a data source.
    pub fn load(

Load a built-in CSL style.
    #[comemo::memoize]
    pub fn from_archived(archived: ArchivedStyle) -> CslStyle {

Load a CSL style from file contents.
    #[comemo::memoize]
    pub fn from_data(bytes: &Bytes) -> LoadResult<CslStyle> {

Get the underlying independent style.
    pub fn get(&self) -> &citationberg::IndependentStyle {

Source for a CSL style.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum CslSource {

A predefined named style and potentially a deprecation warning.
    Named(ArchivedStyle, Option<EcoString>),

A normal data source.
    Normal(DataSource),

All possible names and their short documentation for `ArchivedStyle`, including aliases.
    static ARCHIVED_STYLE_NAMES: LazyLock<Vec<(&&str, &'static str)>> =

Maps from style names to their replacements.

TODO: Fully move this into hayagriva somehow.
    fn replacement(style: &str) -> Option<&'static str> {

Fully formatted citations and references, generated once (through
memoization) for the whole document. This setup is necessary because
citation formatting is inherently stateful and we need access to all
citations to do it.
Fully formatted citation groups and bibliographies, generated once (through
memoization) for the whole document.

This setup is necessary because citation formatting is inherently stateful
and we need access to all citations to do it.
    pub struct Works {

The document's rendered [`BibliographyElem`]s, keyed by their locations.
    bibliographies: FxHashMap<Location, SourceResult<RenderedBibliography>>,

The document's rendered [`CiteGroup`]s, keyed by their locations.
    groups: FxHashMap<Location, SourceResult<Content>>,

The rendered parts for a bibliography.
    pub struct RenderedBibliography {

Lists all entries in the bibliography, with optional prefix.
    pub entries: Vec<RenderedEntry>,

Whether the bibliography should have hanging indent applied.
    pub hanging_indent: bool,

The rendered parts for a bibliography entry.
    pub struct RenderedEntry {

An optional prefix. This is exposed separately because this will go into
its own column for grid-based styles.
    pub prefix: Option<Content>,

The main content of the rendered bibliography entry.
    pub body: Content,

A location that should be attached to the rendered entry in some way.
Citations will link there.
    pub backlink: Location,

Generates and formats all bibliographies and citations.
    pub fn generate(engine: &mut Engine, span: Span) -> SourceResult<Arc<Works>> {

The internal implementation of [`Works::generate`].
    #[comemo::memoize]
    fn generate_impl(

Returns the shown content for a citation.
    pub fn citation(&self, loc: Location, span: Span) -> SourceResult<Content> {

Returns the shown content for a bibliography.
    pub fn bibliography(

Preprocessed information for all bibliographies and citation groups in the
document, ready for rendering with hayagriva.
    struct Preparation<'a> {

Preprocessed information for all bibliographies in the document, in
document order.
    bibs: Vec<PreparedBibliography<'a>>,

Preprocessed information for all [`CiteGroup`] elements in the document,
keyed by their [`Location`].
    groups: FxHashMap<Location, SourceResult<PreparedCiteGroup<'a>>>,

Preprocessed information for a bibliography and the citations assigned to
it, ready for processing by hayagriva.
    struct PreparedBibliography<'a> {

The underlying bibliography element.
    elem: &'a Packed<BibliographyElem>,

Information about citation subgroups assigned to this bibliography, in
document order. Each subgroup turns into one citation sent to hayagriva,
A single [`CiteGroup`] can comprise multiple subgroups assigned to
different bibliographies.
    subgroups: Vec<Subgroup<'a>>,

Holds consecutive citations from a `CiteGroup` that were assigned to the
same bibliography.

See [`CiteGroup`] for more details on citation grouping.
    struct Subgroup<'a> {

The underlying citation group.
    elem: &'a Packed<CiteGroup>,

The citations in this subgroup.
    citations: SmallVec<[&'a Packed<CiteElem>; 1]>,

The style picked for this subgroup. Citations are not segmented by style
(at least currently); we simply pick the style of the first citation.
    style: &'a CslStyle,

Preprocessed information for a [`CiteGroup`]. Can be used to show the group
as [`Content`] after bibliographies are processed with hayagriva.
    struct PreparedCiteGroup<'a>(SmallVec<[GroupPart<'a>; 1]>);

A segment in a preprocessed [`CiteGroup`].
    enum GroupPart<'a> {

This content should be displayed verbatim. In practice, this is only
ever a [`SpaceElem`](crate::text::SpaceElem) between subgroups.
    Content(&'a Content),

Points to a subgroup in one of the bibliographies in the document and
should be substituted by the content produced for the citation.
    Subgroup(BibIndex, SubgroupIndex),

The index of a bibliography among all bibliographies in `p.bibs` where
`p: Preparation`.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    struct BibIndex(usize);

The index of a subgroup in `bib.subgroups` where `bib: PreparedBibliography`
among those assigned to the same bibliography.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    struct SubgroupIndex(usize);

Prepares the document's bibliographies and citation groups for rendering
with hayagriva.

Primarily, this involves
- assigning citations to bibliographies (and while doing so splitting
  [`CiteGroup`]s into subgroups assigned to the same bibliography).
- retaining data structures that can be used to show the hayagriva output as
  [`Content`] for bibliography and citation group elements.
    fn prepare<'a>(engine: &mut Engine, bibs_and_groups: &'a [Content]) -> Preparation<'a> {

Prepares a [`CiteGroup`] by
- splitting it into subgroups assigned to the same bibliography
- storing a [`Subgroup`] for each of these in the approprate slot in `bibs`
- creating a [`PreparedCiteGroup`] which can be used to stitch the shown
  content for the subgroups together after it was rendered with hayagriva.
    fn prepare_cite_group<'a>(

Builds a [`Subgroup`] and stores it in the selected bibliography. Returns a
[`GroupPart`] to remember that this subgroup belongs to the [`CiteGroup`]
that's currently being prepared.
    fn save_subgroup<'a>(

Selects the appropriate bibliography for a citation that was not explicitly
targeted by a bibliography.

The priority is:
1. First following auto bibliography containing the citation key
2. First preceding auto bibliography containing the citation key

Returns `None` if no auto bibliography contains the key.
    fn select_auto_bib(

Renders the bibliography and citation groups with hayagriva.
    fn render<'a>(

Whether a rendered bibliography item displays a citation number.

For styles with `second-field-align` (like IEEE), the number resides in
the item's first field rather than in its content.
    fn displays_citation_number(item: &hayagriva::BibliographyItem) -> bool {

Creates a hayagriva citation item for a citation element.
    fn citation_item<'a>(

Produces the structured content for all [`BibliographyElem`]s in the
document. The output of this is directly stored in the [`Works`] and
consumed by the target-specific bibliography show rules.
    fn show_bibliographies(

Turns a bibliography rendered with hayagriva into a final
[`RenderedBibliography`].
    fn show_bibliography(

Produces the content for all [`CiteGroup`]s in the document. The output of
this is directly stored in the [`Works`] and consumed by [`CiteGroup`] show
rule.
    fn show_cite_groups(

Produces the content for a [`CiteGroup`] by stitching together the hayagriva
output for each subgroup and interspersing potential space elements that
were retained between subgroups.
    fn show_cite_group(

Displays a single citation subgroup.
    fn show_subgroup(

Creates a map from citation keys to the citation group containing the first
citation assigned to a particular bibliography that references the key.

This is used by bibliography entries to link back to the first citation that
references them.
    fn links_to_citations(groups: &[Subgroup]) -> FxHashMap<ResolvedPicoStr, Location> {

Creates a map from a bibliography index + citation key to the corresponding
entry in the bibliography.

This is used by citations to link forward to the bibliography entry they
reference.
    fn links_to_entries<'a>(

Each reference is assigned a manually created well-known location that is
derived from the bibliography's location. This way, citations can link to
them without having to query for them (which would incur an extra layout
iteration).
    fn entry_location(bib: &PreparedBibliography, k: usize) -> Location {

Additional data needed to show hayagriva elements as content.
    struct ShowCtx<'a> {

The world that is used to evaluate mathematical material.
    world: Tracked<'a, dyn World + 'a>,

The span that is attached to all of the resulting content.
    span: Span,

Resolves the supplement of i-th citation in the request.
    supplement: &'a dyn Fn(usize) -> Option<Content>,

Resolves where the i-th citation in the request should link to.
    link: &'a dyn Fn(usize) -> Option<Location>,

Displays rendered hayagriva elements.

The `prefix` can be a separate content storage where `left-margin`
elements will be accumulated into.

`is_citation` dictates whether whitespace at the start of the citation
will be eliminated. Some CSL styles yield whitespace at the start of
their citations, which should instead be handled by Typst.
    fn show_elem_children(

Displays a rendered hayagriva element.
    fn show_elem_child(

Displays a block-level element.
    fn show_elem(

Displays math.
    fn show_math(ctx: &ShowCtx, math: &str) -> Content {

Displays a link.
    fn show_link(

Displays transparent pass-through content.
    fn show_transparent(ctx: &ShowCtx, i: usize, format: &hayagriva::Formatting) -> Content {

Displays formatted hayagriva text as content.
    fn show_formatted(

Applies hayagriva formatting to content.
    fn show_with_formatting(mut content: Content, format: &hayagriva::Formatting) -> Content {

Creates a locale code from language and optionally region.
    fn locale(lang: Lang, region: Option<Region>) -> citationberg::LocaleCode {

Translation of `font-weight="light"` in CSL.

We translate `font-weight: "bold"` to `<strong>` since it's likely that the
CSL spec just talks about bold because it has no notion of semantic
elements. The benefits of a strict reading of the spec are also rather
questionable, while using semantic elements makes the bibliography more
accessible, easier to style, and more portable across export targets.
    #[elem]
    pub struct CslLightElem {

Translation of `display="indent"` in CSL.

A `display="block"` is simply translated to a Typst `BlockElem`. Similarly,
we could translate `display="indent"` to a `PadElem`, but (a) it does not
yet have support in HTML and (b) a `PadElem` described a fixed padding while
CSL leaves the amount of padding user-defined so it's not a perfect fit.
    #[elem]
    pub struct CslIndentElem {

Retrieves all bibliographies and citation groups in the document.

This is separate from `QueryIntrospection` so that we can customize the
diagnostic as the `CiteGroup` is internal. The default query message is also
not that helpful in this case.
    #[derive(Debug, Clone, PartialEq, Hash)]
    struct BibliographyIntrospection(Span);

The diagnostic when a citation wasn't found in the pre-formatted list.
    fn citation_could_not_be_located() -> HintedString {

The diagnostic when a bibliography wasn't found in the pre-formatted list.
    fn bibliography_could_not_be_located() -> HintedString {

The diagnostic when a citation is not picked up by any bibliography.
    fn uncovered_citation(

The diagnostic when a citation is explicitly targeted by a bibliography,
but its key does not exist in said bibliography.
    fn key_does_not_exist(

The error message when a CSL style cannot be used for bibliographies.
    #[cold]
    fn style_unsuitable(source: &CslSource) -> EcoString {


## model/cite.rs

Cite a work from the bibliography.

Before you starting citing, you need to add a @bibliography[bibliography]
somewhere in your document.

= Example <example>
```example
This was already noted by
pirates long ago. @arrgh

Multiple sources say ...
@arrgh @netwok.

You can also call `cite`
explicitly. #cite(<arrgh>)

#bibliography("works.bib")
```

If your source name contains certain characters such as slashes, which are
not recognized by the `<>` syntax, you can explicitly call `label` instead.

```typ
Computer Modern is an example of a modernist serif typeface.
#cite(label("DBLP:books/lib/Knuth86a")).
```

= Syntax <syntax>
This function indirectly has dedicated syntax. @ref[References] can be used
to cite works from the bibliography. The label then corresponds to the
citation key.
    #[elem(Locatable, Synthesize)]
    pub struct CiteElem {

The citation key that identifies the entry in the bibliography that
shall be cited, as a label.

```example
// All the same
@netwok \
#cite(<netwok>) \
#cite(label("netwok"))
>>> #set text(0pt)
>>> #bibliography("works.bib", style: "apa")
```
    #[required]
    pub key: Label,

A supplement for the citation such as page or chapter number.

In reference syntax, the supplement can be added in square brackets:

```example
This has been proven. @distress[p.~7]

#bibliography("works.bib")
```
    pub supplement: Option<Content>,

The kind of citation to produce. Different forms are useful in different
scenarios: A normal citation is useful as a source at the end of a
sentence, while a "prose" citation is more suitable for inclusion in the
flow of text.

If set to `{none}`, the cited work is included in the bibliography, but
nothing will be displayed.

```example
#cite(<netwok>, form: "prose")
show the outsized effects of
pirate life on the human psyche.
>>> #set text(0pt)
>>> #bibliography("works.bib", style: "apa")
```
    #[default(Some(CitationForm::Normal))]
    pub form: Option<CitationForm>,

The citation style.

This can be:
- `{auto}` to automatically use the
  @bibliography.style[bibliography's style] for citations.
- A string with the name of one of the built-in styles (see below). Some
  of the styles listed below appear twice, once with their full name and
  once with a short alias.
- A path string or @path to a
  #link("https://citationstyles.org/")[CSL file].
- Raw bytes from which a CSL style should be decoded.
    #[parse(match args.named::<Spanned<Smart<CslSource>>>("style")? {
    Some(Spanned { v: Smart::Custom(source), span }) => Some(Smart::Custom(
    CslStyle::load(engine, Spanned::new(source, span))?
    )),
    Some(Spanned { v: Smart::Auto, .. }) => Some(Smart::Auto),
    None => None,
    })]
    pub style: Smart<Derived<CslSource, CslStyle>>,

The text language setting where the citation is.
    #[internal]
    #[synthesized]
    pub lang: Lang,

The text region setting where the citation is.
    #[internal]
    #[synthesized]
    pub region: Option<Region>,

The form of the citation.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum CitationForm {

Display in the standard way for the active style.
    #[default]
    Normal,

Produces a citation that is suitable for inclusion in a sentence.
    Prose,

Mimics a bibliography entry, with full information about the cited work.
    Full,

Shows only the cited work's author(s).
    Author,

Shows only the cited work's year.
    Year,

A group of consecutive citations.

This element is automatically created from adjacent citations during
realization. Citations are grouped without regard to which bibliography they
end up being assigned to. They are only split into subgroups during
bibliography assignment within the call tree of [`Works::generate`].

Each subgroup created there may consist of one or multiple citations that
are processed as a union by hayagriva. If hayagriva were to support a single
citation group for multiple bibliographies, the subgroup concept could be
removed, but it's unclear whether that can be reasonably supported.

Another alternative would have been to already segment by assigned
bibliography when grouping consecutive citations into [`CiteGroup`]s during
realization. This would be quite clean, but unfortunately it would incur one
additional document iteration, which is too high a price to pay for the
conceptual cleanliness.

The citation group element is purposefully kept internal to retain
flexibility in how it is collected.
    #[elem(Locatable)]
    pub struct CiteGroup {

Holds citations and potentially spaces in between them. The spaces are
retained so that they can be correctly rendered between subgroups
assigned to different bibliographies.
    #[required]
    pub children: Vec<Content>,


## model/divider.rs

A thematic break that separates sections of content.

By default, it renders as a horizontal line, but it can be customized
through show rules.

= Example <example>
```example
She left without a word.
#divider()
Three days later, she returned.
```

= Styling <styling>
The divider can be styled through show rules.

Since the divider shows as a line by default, you can use a set rule to
adjust the line's stroke:

```example
#show divider: set line(stroke: 2pt + red)
First part
#divider()
Second part
```

You can also fully replace the divider with custom content like a floral or
asterisks, but then you should wrap it in a block to preserve spacing:

```example
#show divider: set align(center)
#show divider: block[∗ ∗ ∗]
Chapter 1
#divider()
Chapter 2
```
    #[elem(ShowSet)]
    pub struct DividerElem {}


## model/document.rs

Manages metadata and is used to add a document file to a bundle.

= Metadata <metadata>
The document element is the single source of truth for document metadata.
With it, you can specify the document's title, authors, date, etc. in one
place. Typically, the element is used with a
@reference:styling:set-rules[set rule] like this:

```example
#set document(title: [My doc])

Title is _not_ rendered, but
embedded in PDF metadata.
```

By default, the metadata is embedded into the output, but not visibly
rendered in the document. However, it becomes
@reference:context[contextually available] to the full document and can be
used by elements and templates. For instance, the built-in @title element
automatically picks up the configured document title:

```example
#set document(title: [My doc])

#title()
Title is now rendered _and_
embedded in PDF metadata.
```

In a similar fashion to the `title` element, you can also access metadata
yourself using a @reference:context[context expression].

```example
// In the document.
#set document(
  keywords: ("Typst", "Metadata")
)

// Somewhere in your template.
_Keywords:_
#context document.keywords.join(", ")
```

In single-document export formats, this function is only used with
@reference:styling:set-rules[set rules]. Such set rules must only occur at
the top level, not inside of any layout container. You can also explicitly
create a `document` element, but
@document:documents-in-bundle-export[this is only relevant in bundle export].

== Format-specific considerations <format-specific-considerations>
Metadata is embedded into the output to varying extents:

- PDF export supports the full range of metadata and emits it into the PDF
  _document information dictionary_ as well as XMP metadata.

- HTML export only supports the `title`, `description`, `author`, and
  `keywords` properties. The `date` property is not supported as the HTML
  standard has no provision for it.

- SVG and PNG export do not have any metadata support at all.

= Documents in bundle export <documents-in-bundle-export>
In @reference:bundle[bundle export], a document element represents a single
file in the bundle output, in one of Typst's other export formats. When
creating a document, you must provide an output path and some content. Typst
will compile and export the provided content with the appropriate format. By
default, the format is inferred from the file extension of the path you
specified, but you can also configure the @document.format[`format`]
explicitly.

```typ
#document("index.html", title: [Home])[
  #title()
  View #link(<list>)[my famous list].
]

#document("list.html", title: [My Famous List])[
  #title()
  - My
  - Famous
  - List
] <list>
```

== Metadata <metadata>
Document elements pick up metadata from top-level `{set document}` rules
within them. This means that documents written for single-document export
can be used with explicit `document` elements while properly retaining
metadata.

```typ
// Will pick up the title defined in `paper.typ`.
#document("paper.pdf", include "paper.typ")
```

```typ
// paper.typ
#set document(title: [My Paper])
...
```

Note that document set rules within a `document` override explicit arguments
passed to the `document` element.

Moreover, properties configured as explicit arguments to `document` are made
contextually available:

```typ
#document("index.html", title: [My title])[
  // Both of these will pick up `[My title]`
  #title()
  #context document.title
]
```
    #[elem(Locatable, ShowSet)]
    pub struct DocumentElem {

The path in the bundle at which the exported document will be placed.

May contain interior slashes, in which case intermediate directories
will be automatically created.

This property is only supported in the @reference:bundle[bundle] target.
    #[required]
    pub path: BundlePath,

Which format to export in.

If `{auto}`, Typst attempts to infer the export format from the
@document.path[`path`'s] file extension.

This property is only supported in the @reference:bundle[bundle] target.
    pub format: Smart<DocumentFormat>,

The document's title. This is rendered as the title of the PDF viewer
window or the browser tab of the page.

By default, the configured title is not visibly rendered in the
document. You can add the title to the document's contents by using the
@title element. It will automatically pick up the title configured here.

Adding a title is important for accessibility, as it makes it easier to
navigate to your document and identify it among other open documents.
When exporting to PDF/UA, a title is required.

While this can be arbitrary content, PDF viewers only support plain text
titles, so the conversion might be lossy.
    pub title: Option<Content>,

The document's authors.
    pub author: OneOrMultiple<EcoString>,

The document's description.
    pub description: Option<Content>,

The document's keywords.
    pub keywords: OneOrMultiple<EcoString>,

The document's creation date.

If this is `{auto}` (default), Typst uses the current date and time.
Setting it to `{none}` prevents Typst from embedding any creation date
into the PDF metadata.

The year component must be at least zero in order to be embedded into a
PDF.

If you want to create byte-by-byte reproducible PDFs, set this to
something other than `{auto}`.
    pub date: Smart<Option<Datetime>>,

The content that makes up the document.

This property is only supported in the @reference:bundle[bundle] target.
    #[required]
    pub body: Content,

Tries to determine the document's format based on the format that was
explicitly defined, or else the extension of the document's path.
    pub fn determine_format(

Derive the document format from the file extension of a path.
    fn determine_format_from_path(path: &VirtualPath) -> Option<DocumentFormat> {

Supported export formats for bundle documents.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum DocumentFormat {

One of the page formats.
    Paged(PagedFormat),

The document format of the web.
    Html,

The document format of the web.
    "html" => Self::Html,

Supported paged export formats for bundle documents.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum PagedFormat {

High-fidelity document and graphics format, with focus on exact
reproduction in print.
    Pdf,

Raster format for illustrations and transparent graphics.
    Png,

The vector graphics format of the web.
    Svg,

A list of authors.
    #[derive(Debug, Default, Clone, PartialEq, Hash)]
    pub struct Author(Vec<EcoString>);

A list of keywords.
    #[derive(Debug, Default, Clone, PartialEq, Hash)]
    pub struct Keywords(Vec<EcoString>);

A document resulting from compilation.
    pub trait Document {

Get the document's metadata.
    fn info(&self) -> &DocumentInfo;

Details about the document.
    #[derive(Debug, Default, Clone, PartialEq, Hash)]
    pub struct DocumentInfo {

The document's title.
    pub title: Option<EcoString>,

The document's author(s).
    pub author: Vec<EcoString>,

The document's description.
    pub description: Option<EcoString>,

The document's keywords.
    pub keywords: Vec<EcoString>,

The document's creation date.
    pub date: Smart<Option<Datetime>>,

The document's language, set from the first top-level set rule, e.g.

```typc
set text(lang: "...", region: "...")
```
    pub locale: Smart<Locale>,

Populate this document info with details from the given styles.

Document set rules are a bit special, so we need to do this manually.
    pub fn populate(&mut self, styles: StyleChain) {

Populate this document info with locale details from the given styles.
    pub fn populate_locale(&mut self, styles: StyleChain) {


## model/emph.rs

Emphasizes content by toggling italics.

- If the current @text.style[text style] is `{"normal"}`, this turns it into
  `{"italic"}`.
- If it is already `{"italic"}` or `{"oblique"}`, it turns it back to
  `{"normal"}`.

= Example <example>
```example
This is _emphasized._ \
This is #emph[too.]

#show emph: it => {
  text(blue, it.body)
}

This is _emphasized_ differently.
```

= Syntax <syntax>
This function also has dedicated syntax: To emphasize content, simply
enclose it in underscores (`_`). Note that this only works at word
boundaries. To emphasize part of a word, you have to use the function.
    #[elem(title = "Emphasis", keywords = ["italic"], Locatable, Tagged)]
    pub struct EmphElem {

The content to emphasize.
    #[required]
    pub body: Content,


## model/enum.rs

A numbered list.

Displays a sequence of items vertically and numbers them consecutively.

= Example <example>
```example
Automatically numbered:
+ Preparations
+ Analysis
+ Conclusions

Manually numbered:
2. What is the first step?
5. I am confused.
+  Moving on ...

Multiple lines:
+ This enum item has multiple
  lines because the next line
  is indented.

Function call.
#enum[First][Second]
```

You can easily switch all your enumerations to a different numbering style
with a set rule.

```example
#set enum(numbering: "a)")

+ Starting off ...
+ Don't forget step two
```

You can also use @enum.item to programmatically customize the number of each
item in the enumeration:

```example
#enum(
  enum.item(1)[First step],
  enum.item(5)[Fifth step],
  enum.item(10)[Tenth step]
)
```

= Syntax <syntax>
This functions also has dedicated syntax:

- Starting a line with a plus sign creates an automatically numbered
  enumeration item.
- Starting a line with a number followed by a dot creates an explicitly
  numbered enumeration item.

Enumeration items can contain multiple paragraphs and other block-level
content. All content that is indented more than an item's marker becomes
part of that item.
    #[elem(scope, title = "Numbered List", Locatable, Tagged)]
    pub struct EnumElem {

Defines the default @enum.spacing[spacing] of the enumeration. If it is
`{false}`, the items are spaced apart with
@par.spacing[paragraph spacing]. If it is `{true}`, they use
@par.leading[paragraph leading] instead. This makes the list more
compact, which can look better if the items are short.

In markup mode, the value of this parameter is determined based on
whether items are separated with a blank line. If items directly follow
each other, this is set to `{true}`; if items are separated by a blank
line, this is set to `{false}`. The markup-defined tightness cannot be
overridden with set rules.

```example
+ If an enum has a lot of text, and
  maybe other inline content, it
  should not be tight anymore.

+ To make an enum wide, simply
  insert a blank line between the
  items.
```
    #[default(true)]
    pub tight: bool,

How to number the enumeration. Accepts a
@numbering[numbering pattern or function].

If the numbering pattern contains multiple counting symbols, they apply
to nested enums. If given a function, the function receives one argument
if `full` is `{false}` and multiple arguments if `full` is `{true}`.

```example
#set enum(numbering: "1.a)")
+ Different
+ Numbering
  + Nested
  + Items
+ Style

#set enum(numbering: n => super[#n])
+ Superscript
+ Numbering!
```
    #[default(Numbering::Pattern(NumberingPattern::from_str("1.").unwrap()))]
    pub numbering: Numbering,

Which number to start the enumeration with.

```example
#enum(
  start: 3,
  [Skipping],
  [Ahead],
)
```
    pub start: Smart<u64>,

Whether to display the full numbering, including the numbers of all
parent enumerations.

```example
#set enum(numbering: "1.a)", full: true)
+ Cook
  + Heat water
  + Add ingredients
+ Eat
```
    #[default(false)]
    pub full: bool,

Whether to reverse the numbering for this enumeration.

```example
#set enum(reversed: true)
+ Coffee
+ Tea
+ Milk
```
    #[default(false)]
    pub reversed: bool,

The indentation of each item.
    pub indent: Length,

The space between the numbering and the body of each item.
    #[default(Em::new(0.5).into())]
    pub body_indent: Length,

The spacing between the items of the enumeration.

If set to `{auto}`, uses paragraph @par.leading[`leading`] for tight
enumerations and paragraph @par.spacing[`spacing`] for wide (non-tight)
enumerations.
    pub spacing: Smart<Length>,

The alignment that enum numbers should have.

By default, this is set to `{end}`, which aligns enum numbers
horizontally towards the end of the current text direction (in a
left-to-right script, for example, this is the same as `{right}`). In
addition, the lack of a vertical alignment places each number vertically
just above the baseline of the item, as if it were part of its first
line of text.

The choice of `{end}` for horizontal alignment of enum numbers is
usually preferred over `{start}`, as numbers then grow away from the
text instead of towards it. This option lets you override this
behaviour, however.

As for vertical alignment, it can be overridden if baseline alignment is
not desired. For example, an alignment of `{end + top}` would always
place the marker vertically near the top of the item, whereas `{end +
bottom}` would move it near the bottom.

Also to note is that the @list[unordered list] possesses a similar
option named `marker-align` instead, which also controls both axes of
marker alignment in the exact same way as `enum` numbers.

```example
#set enum(number-align: start + bottom)

Here are some powers of two:
1. One
2. Two
4. Four
8. Eight
16. Sixteen
32. Thirty two
```
    #[default(Alignment::H(HAlignment::End))]
    pub number_align: Alignment,

The numbered list's items.

When using the enum syntax, adjacent items are automatically collected
into enumerations, even through constructs like for loops.

```example
#for phase in (
   "Launch",
   "Orbit",
   "Descent",
) [+ #phase]
```
    #[variadic]
    #[parse(
    for item in args.items.iter() {
    if item.name.is_none() && Array::castable(&item.value.v) {
    engine.sink.warn(warning!(
    item.value.span,
    "implicit conversion from array to `enum.item` is deprecated";
    hint: "use `enum.item(number)[body]` instead";
    hint: "this conversion was never documented and is being phased out";
    ));
    }
    }
    args.all()?
    )]
    pub children: Vec<Packed<EnumItem>>,

The numbers of parent items.
    #[internal]
    #[fold]
    #[ghost]
    pub parents: SmallVec<[u64; 4]>,

    #[scope]
    #[elem]
An enumeration item.
    #[elem(name = "item", title = "Numbered List Item", Tagged)]
    pub struct EnumItem {

The item's number.
    #[positional]
    pub number: Smart<u64>,

The item's body.
    #[required]
    pub body: Content,


## model/figure.rs

A figure with an optional caption.

Automatically detects its kind to select the correct counting track. For
example, figures containing images will be numbered separately from figures
containing tables.

= Examples <examples>
The example below shows a basic figure with an image:

```example
@glacier shows a glacier. Glaciers
are complex systems.

#figure(
  image("glacier.jpg", width: 80%),
  caption: [A curious figure.],
) <glacier>
```

You can also insert @table[tables] into figures to give them a caption. The
figure will detect this and automatically use a separate counter.

```example
#figure(
  table(
    columns: 4,
    [t], [1], [2], [3],
    [y], [0.3s], [0.4s], [0.8s],
  ),
  caption: [Timing results],
)
```

This behaviour can be overridden by explicitly specifying the figure's
`kind`. All figures of the same kind share a common counter.

= Figure behaviour <figure-behaviour>
By default, figures are placed within the flow of content. To make them
float to the top or bottom of the page, you can use the
@figure.placement[`placement`] argument.

If your figure is too large and its contents are breakable across pages
(e.g. if it contains a large table), then you can make the figure itself
breakable across pages as well with this show rule:

```typ
#show figure: set block(breakable: true)
```

See the @block.breakable[block] documentation for more information about
breakable and non-breakable blocks.

= Caption customization <caption-customization>
You can modify the appearance of the figure's caption with its associated
@figure.caption[`caption`] function. In the example below, we emphasize all
captions:

```example
#show figure.caption: emph

#figure(
  rect[Hello],
  caption: [I am emphasized!],
)
```

By using a @function.where[`where`] selector, we can scope such rules to
specific kinds of figures. For example, to position the caption above
tables, but keep it below for all other kinds of figures, we could write the
following show-set rule:

```example
#show figure.where(
  kind: table
): set figure.caption(position: top)

#figure(
  table(columns: 2)[A][B][C][D],
  caption: [I'm up here],
)
```

= Accessibility <accessibility>
You can use the @figure.alt[`alt`] parameter to provide an
@guides:accessibility:textual-representations[alternative description] of
the figure for screen readers and other Assistive Technology (AT). Refer to
@figure.alt[its documentation] to learn more.

You can use figures to add alternative descriptions to paths, shapes, or
visualizations that do not have their own `alt` parameter. If your graphic
is purely decorative and does not have a semantic meaning, consider wrapping
it in @pdf.artifact instead, which will hide it from AT when exporting to
PDF.

AT will always read the figure at the point where it appears in the
document, regardless of its @figure.placement[`placement`]. Put its markup
where it would make the most sense in the reading order.
    #[elem(scope, Locatable, Tagged, Synthesize, Count, ShowSet, Refable, Outlinable)]
    pub struct FigureElem {

The content of the figure. Often, an @image[image].
    #[required]
    pub body: Content,

An alternative description of the figure.

When you add an alternative description, AT will read both it and the
caption (if any). However, the content of the figure itself will be
skipped.

When the body of your figure is an @image[image] with its own `alt` text
set, this parameter should not be used on the figure element. Likewise,
do not use this parameter when the figure contains a table, code, or
other content that is already accessible. In such cases, the content of
the figure will be read by AT, and adding an alternative description
would lead to a loss of information.

You can learn how to write good alternative descriptions in the
@guides:accessibility:textual-representations[Accessibility Guide].
    pub alt: Option<EcoString>,

The figure's placement on the page.

- `{none}`: The figure stays in-flow exactly where it was specified like
  other content.
- `{auto}`: The figure picks `{top}` or `{bottom}` depending on which is
  closer.
- `{top}`: The figure floats to the top of the page.
- `{bottom}`: The figure floats to the bottom of the page.

The gap between the main flow content and the floating figure is
controlled by the @place.clearance[`clearance`] argument on the `place`
function.

```example
#set page(height: 200pt)
#show figure: set place(
  clearance: 1em,
)

= Introduction
#figure(
  placement: bottom,
  caption: [A glacier],
  image("glacier.jpg", width: 60%),
)
#lorem(60)
```
    pub placement: Option<Smart<VAlignment>>,

Relative to which containing scope the figure is placed.

Set this to `{"parent"}` to create a full-width figure in a two-column
document.

Has no effect if `placement` is `{none}`.

```example
#set page(height: 250pt, columns: 2)

= Introduction
#figure(
  placement: bottom,
  scope: "parent",
  caption: [A glacier],
  image("glacier.jpg", width: 60%),
)
#lorem(60)
```
    pub scope: PlacementScope,

The figure's caption.
    pub caption: Option<Packed<FigureCaption>>,

The kind of figure this is.

All figures of the same kind share a common counter.

If set to `{auto}`, the figure will try to automatically determine its
kind based on the type of its body. Automatically detected kinds are
@table[tables] and @raw[code]. In other cases, the inferred kind is that
of an @image[image].

Setting this to something other than `{auto}` will override the
automatic detection. This can be useful if
- you wish to create a custom figure type that is not an @image[image],
  a @table[table] or @raw[code],
- you want to force the figure to use a specific counter regardless of
  its content.

You can set the kind to be an element function or a string. If you set
it to an element function other than @table, @raw, or @image, you will
need to manually specify the figure's supplement.

#example(
  title: "Customizing the figure kind",
  ```
  #figure(
    circle(radius: 10pt),
    caption: [A curious atom.],
    kind: "atom",
    supplement: [Atom],
  )
  ```
)

If you want to modify a counter to skip a number or reset the counter,
you can access the @counter[counter] of each kind of figure with a
@function.where[`where`] selector:

- For @table[tables]: `{counter(figure.where(kind: table))}`
- For @image[images]: `{counter(figure.where(kind: image))}`
- For a custom kind: `{counter(figure.where(kind: kind))}`

#example(
  title: "Modifying the figure counter for specific kinds",
  ```
  #figure(
    table(columns: 2, $n$, $1$),
    caption: [The first table.],
  )

  #counter(
    figure.where(kind: table)
  ).update(41)

  #figure(
    table(columns: 2, $n$, $42$),
    caption: [The 42nd table],
  )

  #figure(
    rect[Image],
    caption: [Does not affect images],
  )
  ```
)

To conveniently use the correct counter in a show rule, you can access
the `counter` field. There is an example of this in the documentation
@figure.caption.body[of the `figure.caption` element's `body` field].
    pub kind: Smart<FigureKind>,

The figure's supplement.

If set to `{auto}`, the figure will try to automatically determine the
correct supplement based on the `kind` and the active
@text.lang[text language]. If you are using a custom figure type, you
will need to manually specify the supplement.

If a function is specified, it is passed the first descendant of the
specified `kind` (typically, the figure's body) and should return
content.

```example
#figure(
  [The contents of my figure!],
  caption: [My custom figure],
  supplement: [Bar],
  kind: "foo",
)
```
    pub supplement: Smart<Option<Supplement>>,

How to number the figure. Accepts a
@numbering[numbering pattern or function] taking a single number.
    #[default(Some(NumberingPattern::from_str("1").unwrap().into()))]
    pub numbering: Option<Numbering>,

The vertical gap between the body and caption.
    #[default(Em::new(0.65).into())]
    pub gap: Length,

Whether the figure should appear in an @outline of figures.
    #[default(true)]
    pub outlined: bool,

Convenience field to get access to the counter for this figure.

The counter only depends on the `kind`:
- For @table[tables]: `{counter(figure.where(kind: table))}`
- For @image[images]: `{counter(figure.where(kind: image))}`
- For a custom kind: `{counter(figure.where(kind: kind))}`

These are the counters you'll need to modify if you want to skip a
number or reset the counter.
    #[synthesized]
    pub counter: Option<Counter>,

The locale of this element (used for the alternative description).
    #[internal]
    #[synthesized]
    pub locale: Locale,

    #[scope]
    #[elem]
Retrieves the locale separator.
    pub fn resolve_separator(&self, styles: StyleChain) -> Content {

The caption of a figure. This element can be used in set and show rules to
customize the appearance of captions for all figures or figures of a
specific kind.

In addition to its `position` and `body`, the `caption` also provides the
figure's `kind`, `supplement`, `counter`, and `numbering` as fields. These
parts can be used in @function.where[`where`] selectors and show rules to
build a completely custom caption.

```example
#show figure.caption: emph

#figure(
  rect[Hello],
  caption: [A rectangle],
)
```
    #[elem(name = "caption", Locatable, Tagged, Synthesize)]
    pub struct FigureCaption {

The caption's position in the figure. Either `{top}` or `{bottom}`.

```example
#show figure.where(
  kind: table
): set figure.caption(position: top)

#figure(
  table(columns: 2)[A][B],
  caption: [I'm up here],
)

#figure(
  rect[Hi],
  caption: [I'm down here],
)

#figure(
  table(columns: 2)[A][B],
  caption: figure.caption(
    position: bottom,
    [I'm down here too!]
  )
)
```
    #[default(OuterVAlignment::Bottom)]
    pub position: OuterVAlignment,

The separator which will appear between the number and body.

If set to `{auto}`, the separator will be adapted to the current
@text.lang[language] and @text.region[region].

```example
#set figure.caption(separator: [ --- ])

#figure(
  rect[Hello],
  caption: [A rectangle],
)
```
    pub separator: Smart<Content>,

The caption's body.

Can be used alongside `kind`, `supplement`, `counter`, `numbering`, and
`location` to completely customize the caption.

```example
#show figure.caption: it => [
  #underline(it.body) |
  #it.supplement
  #context it.counter.display(it.numbering)
]

#figure(
  rect[Hello],
  caption: [A rectangle],
)
```
    #[required]
    pub body: Content,

The figure's supplement.
    #[synthesized]
    pub kind: FigureKind,

The figure's supplement.
    #[synthesized]
    pub supplement: Option<Content>,

How to number the figure.
    #[synthesized]
    pub numbering: Option<Numbering>,

The counter for the figure.
    #[synthesized]
    pub counter: Option<Counter>,

The figure's location.
    #[internal]
    #[synthesized]
    pub figure_location: Option<Location>,

Realizes the textual caption content.
    pub fn realize(

Retrieves the locale separator.
    fn resolve_separator(&self, styles: StyleChain) -> Content {

Gets the default separator in the given language and (optionally)
region.
    fn local_separator_in(styles: StyleChain) -> Content {

The `kind` parameter of a [`FigureElem`].
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum FigureKind {

The kind is an element function.
    Elem(Element),

The kind is a name.
    Name(EcoString),

An element that can be auto-detected in a figure.

This trait is used to determine the type of a figure.
    pub trait Figurable {}


## model/footnote.rs

A footnote.

Includes additional remarks and references on the same page with footnotes.
A footnote will insert a superscript number that links to the note at the
bottom of the page. Notes are numbered sequentially throughout your document
and can break across multiple pages.

To customize the appearance of the entry in the footnote listing, see
@footnote.entry. The footnote itself is realized as a normal superscript, so
you can use a set rule on the @super function to customize it. You can also
apply a show rule to customize only the footnote marker (superscript number)
in the running text.

= Example <example>
```example
Check the docs for more details.
#footnote[https://typst.app/docs]
```

The footnote automatically attaches itself to the preceding word, even if
there is a space before it in the markup. To force space, you can use the
string `[#" "]` or explicit @h[horizontal spacing].

By giving a label to a footnote, you can have multiple references to it.

```example
You can edit Typst documents online.
#footnote[https://typst.app/app] <fn>
Checkout Typst's website. @fn
And the online app. #footnote(<fn>)
```

_Note:_ Set and show rules in the scope where `footnote` is called may not
apply to the footnote's content. See
#link("https://github.com/typst/typst/issues/1467#issuecomment-1588799440")[here]
for more information.

= Accessibility <accessibility>
Footnotes will be read by Assistive Technology (AT) immediately after the
spot in the text where they are referenced, just like how they appear in
markup.
    #[elem(scope, Locatable, Tagged, Count)]
    pub struct FootnoteElem {

How to number footnotes. Accepts a
@numbering[numbering pattern or function] taking a single number.

By default, the footnote numbering continues throughout your document.
If you prefer per-page footnote numbering, you can reset the footnote
@counter[counter] in the page @page.header[header]. In the future, there
might be a simpler way to achieve this.

```example
#set footnote(numbering: "*")

Footnotes:
#footnote[Star],
#footnote[Dagger]
```
    #[default(Numbering::Pattern(NumberingPattern::from_str("1").unwrap()))]
    pub numbering: Numbering,

The content to put into the footnote. Can also be the label of another
footnote this one should point to.
    #[required]
    pub body: FootnoteBody,

    #[scope]
    #[elem]
Creates a new footnote that the passed content as its body.
    pub fn with_content(content: Content) -> Self {

Creates a new footnote referencing the footnote with the specified label.
    pub fn with_label(label: Label) -> Self {

Creates a new footnote referencing the footnote with the specified label,
with the other fields from the current footnote cloned.
    pub fn into_ref(&self, label: Label) -> Self {

Tests if this footnote is a reference to another footnote.
    pub fn is_ref(&self) -> bool {

Returns the content of the body of this footnote if it is not a ref.
    pub fn body_content(&self) -> Option<&Content> {

Returns the content that holds the number and links to the
footnote entry.
    pub fn realize(

Returns the location of the definition of this footnote.
    pub fn declaration_location(&self, engine: &mut Engine) -> StrResult<Location> {

The body of a footnote can be either some content or a label referencing
another footnote.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum FootnoteBody {

An entry in a footnote list.

This function is not intended to be called directly. Instead, it is used in
set and show rules to customize footnote listings.

```example
#show footnote.entry: set text(red)

My footnote listing
#footnote[It's down here]
has red text!
```

_Note:_ Footnote entry properties must be uniform across each page run (a
page run is a sequence of pages without an explicit pagebreak in between).
For this reason, set and show rules for footnote entries should be defined
before any page content, typically at the very start of the document.
    #[elem(name = "entry", title = "Footnote Entry", Locatable, Tagged, ShowSet)]
    pub struct FootnoteEntry {

The footnote for this entry. Its location can be used to determine the
footnote counter state.

```example
#show footnote.entry: it => {
  let loc = it.note.location()
  counter(footnote).display(at: loc, "1: ")
  it.note.body
}

Customized #footnote[Hello]
listing #footnote[World! 🌏]
```
    #[required]
    pub note: Packed<FootnoteElem>,

The separator between the document body and the footnote listing.

```example
#set footnote.entry(
  separator: repeat[.]
)

Testing a different separator.
#footnote[
  Unconventional, but maybe
  not that bad?
]
```
    #[default(
    LineElem::new()
    .with_length(Ratio::new(0.3).into())
    .with_stroke(Stroke {
    thickness: Smart::Custom(Em::new(0.05).into()),
    ..Default::default()
    })
    .pack()
    )]
    pub separator: Content,

The amount of clearance between the document body and the separator.

```example
#set footnote.entry(clearance: 3em)

Footnotes also need ...
#footnote[
  ... some space to breathe.
]
```
    #[default(Em::new(1.0).into())]
    pub clearance: Length,

The gap between footnote entries.

```example
#set footnote.entry(gap: 0.8em)

Footnotes:
#footnote[Spaced],
#footnote[Apart]
```
    #[default(Em::new(0.5).into())]
    pub gap: Length,

The indent of each footnote entry.

```example
#set footnote.entry(indent: 0em)

Footnotes:
#footnote[No],
#footnote[Indent]
```
    #[default(Em::new(1.0).into())]
    pub indent: Length,

Returns the content of the superscript that holds the number and links
back to the footnote, and the entry body.
    pub fn realize(

In HTML export, this is inserted at the end of the body to display
footnotes. In the future, we can expose this to allow customizing where the
footnotes appear. It could also be exposed for paged export.
    #[elem(Locatable)]
    pub struct FootnoteContainer {}

Get the globally shared footnote container element.
    pub fn shared() -> &'static Content {

This is an empty element inserted by the HTML footnote rule to indicate the
presence of the default footnote rule. It's only used by the error in
`FootnoteContainer::unsupported_with_custom_dom` and could be removed if
that's not needed anymore.
    #[elem(Locatable)]
    pub struct FootnoteMarker {}


## model/heading.rs

A section heading.

With headings, you can structure your document into sections. Each heading
has a _level,_ which starts at one and is unbounded upwards. This level
indicates the logical role of the following content (section, subsection,
etc.) A top-level heading indicates a top-level section of the document (not
the document's title). To insert a title, use the @title element instead.

Typst can automatically number your headings for you. To enable numbering,
specify how you want your headings to be numbered with a
@numbering[numbering pattern or function].

Independently of the numbering, Typst can also automatically generate an
@outline[outline] of all headings for you. To exclude one or more headings
from this outline, you can set the `outlined` parameter to `{false}`.

When writing a @reference:styling:show-rules[show rule] that accesses the
@heading.body[`body` field] to create a completely custom look for headings,
make sure to wrap the content in a @block (which is implicitly
@block.sticky[sticky] for headings through a built-in show-set rule). This
prevents headings from becoming "orphans", i.e. remaining at the end of the
page with the following content being on the next page.

= Example <example>
```example
#set heading(numbering: "1.a)")

= Introduction
In recent years, ...

== Preliminaries
To start, ...
```

= Syntax <syntax>
Headings have dedicated syntax: They can be created by starting a line with
one or multiple equals signs, followed by a space. The number of equals
signs determines the heading's logical nesting depth. The `{offset}` field
can be set to configure the starting depth.

= Accessibility <accessibility>
Headings are important for accessibility, as they help users of Assistive
Technologies (AT) like screen readers to navigate within your document.
Screen reader users will be able to skip from heading to heading, or get an
overview of all headings in the document.

To make your headings accessible, you should not skip heading levels. This
means that you should start with a first-level heading. Also, when the
previous heading was of level 3, the next heading should be of level 3
(staying at the same depth), level 4 (going exactly one level deeper), or
level 1 or 2 (new hierarchically higher headings).

= HTML export <html-export>
As mentioned above, a top-level heading indicates a top-level section of the
document rather than its title. This is in contrast to the HTML `<h1>`
element of which there should be only one per document.

For this reason, in HTML export, a @title element will turn into an `<h1>`
and headings turn into `<h2>` and lower (a level 1 heading thus turns into
`<h2>`, a level 2 heading into `<h3>`, etc).
    #[elem(Locatable, Tagged, Synthesize, Count, ShowSet, LocalName, Refable, Outlinable)]
    pub struct HeadingElem {

The absolute nesting depth of the heading, starting from one. If set to
`{auto}`, it is computed from `{offset + depth}`.

This is primarily useful for usage in
@reference:styling:show-rules[show rules] (either with
@function.where[`where`] selectors or by accessing the level directly on
a shown heading).

```example
#show heading.where(level: 2): set text(red)

= Level 1
== Level 2

#set heading(offset: 1)
= Also level 2
== Level 3
```
    pub level: Smart<NonZeroUsize>,

The relative nesting depth of the heading, starting from one. This is
combined with `{offset}` to compute the actual `{level}`.

This is set by the heading syntax, such that `[== Heading]` creates a
heading with logical depth of 2, but actual level `{offset + 2}`. If you
construct a heading manually, you should typically prefer this over
setting the absolute level.
    #[default(NonZeroUsize::ONE)]
    pub depth: NonZeroUsize,

The starting offset of each heading's `{level}`, used to turn its
relative `{depth}` into its absolute `{level}`.

```example
= Level 1

#set heading(offset: 1, numbering: "1.1")
= Level 2

#heading(offset: 2, depth: 2)[
  I'm level 4
]
```
    #[default(0)]
    pub offset: usize,

How to number the heading. Accepts a
@numbering[numbering pattern or function] taking multiple numbers.

```example
#set heading(numbering: "1.a.")

= A section
== A subsection
=== A sub-subsection
```
    pub numbering: Option<Numbering>,

The resolved plain-text numbers.

This field is internal and only used for creating PDF bookmarks. We
don't currently have access to `World`, `Engine`, or `styles` in export,
which is needed to resolve the counter and numbering pattern into a
concrete string.

This remains unset if `numbering` is `None`.
    #[internal]
    #[synthesized]
    pub numbers: EcoString,

A supplement for the heading.

For references to headings, this is added before the referenced number.

If a function is specified, it is passed the referenced heading and
should return content.

```example
#set heading(numbering: "1.", supplement: [Chapter])

= Introduction <intro>
In @intro, we see how to turn
Sections into Chapters. And
in @intro[Part], it is done
manually.
```
    pub supplement: Smart<Option<Supplement>>,

Whether the heading should appear in the @outline[outline].

Note that this property, if set to `{true}`, ensures the heading is also
shown as a bookmark in the exported PDF's outline (when exporting to
PDF). To change that behavior, use the `bookmarked` property.

```example
#outline()

#heading[Normal]
This is a normal heading.

#heading(outlined: false)[Hidden]
This heading does not appear
in the outline.
```
    #[default(true)]
    pub outlined: bool,

Whether the heading should appear as a bookmark in the exported PDF's
outline. Doesn't affect other export formats, such as PNG.

The default value of `{auto}` indicates that the heading will only
appear in the exported PDF's outline if its `outlined` property is set
to `{true}`, that is, if it would also be listed in Typst's
@outline[outline]. Setting this property to either `{true}` (bookmark)
or `{false}` (don't bookmark) bypasses that behavior.

```example
#heading[Normal heading]
This heading will be shown in
the PDF's bookmark outline.

#heading(bookmarked: false)[Not bookmarked]
This heading won't be
bookmarked in the resulting
PDF.
```
    #[default(Smart::Auto)]
    pub bookmarked: Smart<bool>,

The indent all but the first line of a heading should have.

The default value of `{auto}` uses the width of the numbering as indent
if the heading is aligned at the @direction.start[start] of the
@text.dir[text direction], and no indent for center and other
alignments.

```example
#set heading(numbering: "1.")
= A very, very, very, very, very, very long heading

#show heading: set align(center)
== A very long heading\ with center alignment
```
    #[default(Smart::Auto)]
    pub hanging_indent: Smart<Length>,

The heading's title.
    #[required]
    pub body: Content,


## model/link.rs

Links to a URL or a location in the document.

By default, links do not look any different from normal text. However, you
can easily apply a style of your choice with a show rule.

= Example <example>
```example
#show link: underline

https://example.com \

#link("https://example.com") \
#link("https://example.com")[
  See example.com
]
```

= Syntax <syntax>
This function also has dedicated syntax: Text that starts with `http://` or
`https://` is automatically turned into a link.

= Hyphenation <hyphenation>
If you enable hyphenation or justification, by default, it will not apply to
links to prevent unwanted hyphenation in URLs. You can opt out of this
default via `{show link: set text(hyphenate: true)}`.

= Accessibility <accessibility>
The destination of a link should be clear from the link text itself, or at
least from the text immediately surrounding it. In PDF export, Typst will
automatically generate a tooltip description for links based on their
destination. For links to URLs, the URL itself will be used as the tooltip.

= Links in HTML export <links-in-html-export>
In @html[HTML export], a link to a @label[label] or @location[location] will
be turned into a fragment link to a named anchor point. To support this,
targets without an existing ID will automatically receive an ID in the DOM.
How this works varies by which kind of HTML node(s) the link target turned
into:

- If the link target turned into a single HTML element, that element will
  receive the ID. This is, for instance, typically the case when linking to
  a top-level heading (which turns into a single `<h2>` element).

- If the link target turned into a single text node, the node will be
  wrapped in a `<span>`, which will then receive the ID.

- If the link target turned into multiple nodes, the first node will receive
  the ID.

- If the link target turned into no nodes at all, an empty span will be
  generated to serve as a link target.

If you rely on a specific DOM structure, you should ensure that the link
target turns into one or multiple elements, as the compiler makes no
guarantees on the precise segmentation of text into text nodes.

If present, the automatic ID generation tries to reuse the link target's
label to create a human-readable ID. A label can be reused if:

- All characters are alphabetic or numeric according to Unicode, or a
  hyphen, or an underscore.

- The label does not start with a digit or hyphen.

These rules ensure that the label is both a valid CSS identifier and a valid
URL fragment for linking.

As IDs must be unique in the DOM, duplicate labels might need disambiguation
when reusing them as IDs. The precise rules for this are as follows:

- If a label can be reused and is unique in the document, it will directly
  be used as the ID.

- If it's reusable, but not unique, a suffix consisting of a hyphen and an
  integer will be added. For instance, if the label `<mylabel>` exists
  twice, it would turn into `mylabel-1` and `mylabel-2`.

- Otherwise, a unique ID of the form `loc-` followed by an integer will be
  generated.

= Links in bundle export <links-in-bundle-export>
In @reference:bundle[bundle export], linking still works as usual. For
instance, if you attach a label to an element in one document, links in
other documents can reference that label. In addition, documents and assets
are also directly linkable. To link to a full document or asset, you can
attach a label to it or @query[query] for it and extract its
@location[location].

```typ
#document("index.html")[
  // Link to document.
  #link(<appendix>)[To appendix]

  // Link into document.
  See the #link(<glossary>)[Glossary]
  for more information.
]

#document("appendix.html")[
  = Definitions
  ...

  = Glossary <glossary>
  ...
] <appendix>
```

Cross-document links are emitted as relative paths (potentially with
fragments). Typst automatically assigns anchor names per document based on
the same rules as in HTML export. In HTML and SVG documents, these are
emitted as `id` attributes on elements. In PDF documents, they are emitted
as _named destinations._ PNG documents do not support linking.

Note that links always use full relative paths. In some scenarios (primarily
for multi-page websites), this may not be desirable. For instance, you may
want to generate a `/blog/index.html` document while wanting to link to it
as just `/blog`. Furthermore, your web server might treat `/blog` and
`/blog/` as interchangeable and serve `/blog/index.html` for both. If a user
then navigates to `/blog`, relative links to other pages generated by Typst
will no longer work. Currently, Typst does not have a way to directly hook
into the built-in link handling. That said, in HTML export, depending on
your use case, it may be possible to adjust the built-in link handling with
a show rule on `{html.elem.where(tag: "a")}`.
    #[elem(Locatable)]
    pub struct LinkElem {

The destination the link points to.

- To link to web pages, `dest` should be a valid URL string. If the URL
  is in the `mailto:` or `tel:` scheme and the `body` parameter is
  omitted, the email address or phone number will be the link's body,
  without the scheme.

- To link to another part of the document, `dest` can take one of three
  forms:
  - A @label[label] attached to an element. If you also want automatic
    text for the link based on the element, consider using a
    @ref[reference] instead.

  - A @location (typically retrieved from @here, @locate or @query).

  - A dictionary with a `page` key of type @int[integer] and `x` and `y`
    coordinates of type @length[length]. Pages are counted from one, and
    the coordinates are relative to the page's top left corner.

```example
= Introduction <intro>
#link("mailto:hello@typst.app") \
#link(<intro>)[Go to intro] \
#link((page: 1, x: 0pt, y: 0pt))[
  Go to top
]
```
    #[required]
    #[parse(
    let dest = args.expect::<LinkTarget>("destination")?;
    dest.clone()
    )]
    pub dest: LinkTarget,

The content that should become a link.

If `dest` is an URL string, the parameter can be omitted. In this case,
the URL will be shown as the link.
    #[required]
    #[parse(match &dest {
    LinkTarget::Dest(Destination::Url(url)) => match args.eat()? {
    Some(body) => body,
    None => body_from_url(url),
    },
    _ => args.expect("body")?,
    })]
    pub body: Content,

A destination style that should be applied to elements.
    #[internal]
    #[ghost]
    pub current: Option<Destination>,

Create a link element from a URL with its bare text.
    pub fn from_url(url: Url) -> Self {

Finds all linked-to locations referenced in an introspector.
    pub fn find_destinations(

A target where a link can go.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum LinkTarget {

Resolves the destination.
    pub fn resolve_early(

Resolves the destination without an engine.
    pub fn resolve_late(

A link destination.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub enum Destination {

A link to a URL.
    Url(Url),

A link to a point on a page.
    Position(PagedPosition),

An unresolved link to a location in the document.
    Location(Location),

A uniform resource locator with a maximum length.
    #[derive(Debug, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Url(EcoString);

Create a URL from a string, checking the maximum length.
    pub fn new(url: impl Into<EcoString>) -> StrResult<Self> {

Extract the underlying [`EcoString`].
    pub fn into_inner(self) -> EcoString {

This is a temporary hack to dispatch to
- a raw link that does not go through `LinkElem` in paged
- `LinkElem` in HTML (there is no equivalent to a direct link)

We'll want to dispatch all kinds of links to `LinkElem` in the future, but
this is a visually breaking change in paged export as e.g.
`show link: underline` will suddenly also affect references, bibliography
back references, footnote references, etc. We'll want to do this change
carefully and in a way where we provide a good way to keep styling only URL
links, which is a bit too complicated to achieve right now for such a basic
requirement.
    #[elem(Construct)]
    pub struct DirectLinkElem {

An element that wraps all content that is @Content::linked to a destination.
    #[elem(Tagged, Construct)]
    pub struct LinkMarker {

The content.
    #[internal]
    #[required]
    pub body: Content,

The `mailto:` prefix.
    Mailto,

The `tel:` prefix.
    Tel,

Creates unique IDs for elements.
    pub struct AnchorGenerator<'a> {

Creates a new identificator.
    pub fn new(introspector: &'a dyn Introspector) -> Self {

Returns a reference to the underlying introspector.
    pub fn introspector(&self) -> &'a dyn Introspector {

Generates an ID, potentially based on a label.
    pub fn identify(&mut self, label: Option<Label>) -> EcoString {

Whether the label is both a valid CSS identifier and a valid URL fragment
for linking.

This is slightly more restrictive than HTML and CSS, but easier to
understand and explain.
    fn can_use_label_as_id(label: &str) -> bool {

Disambiguates `text` with the suffix `-{counter}`, while ensuring that this
does not result in a collision with an existing label.
    fn disambiguate(

Resolves location links during compilation.

This is used in HTML export as there isn't a dedicated export stage that
could make use of the [`LateLinkResolver`]. There is the HTML serialization,
but that's not an appropriate stage for meaningful DOM manipulation.
    pub struct EarlyLinkResolver {

Creates a resolver that resolves links relatively to the element with
the given location.
    pub fn new(base: Location, span: Span) -> Self {

Resolves a link to the given location.
    pub fn resolve(

Resolves location links during export.

This is used in paged exports. Compared to the [`EarlyLinkResolver`], this
one can save an introspection iteration as links don't need to be fully
resolved during compilation. Keeping the location link unresolved will also
be useful for tagging links in PDF 2.0 (linking to an element and not just a
position).

The downside is that links could be silently broken in a non-converging
scenario where HTML would instead generate an error, so it's a bit of a
trade-off and not entirely clear whether this is the best way to do it.
    pub struct LateLinkResolver<'a> {

Creates a resolver.

- In single-document export, `base` should be `None`.
- In bundle export, `base` should be the path of the document relative
  to which links shall be resolved.
    pub fn new(

Resolves a link to the given location.
    #[comemo::track]
    impl<'a> LateLinkResolver<'a> {

A resolved internal link.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub enum ResolvedLink {

Should link to an anchor in the same document.
    Local {

The anchor to link to. If empty, should link to the full current
document.
    anchor: EcoString,

Should link to an anchor in another document.
    Cross {

The path of the file containing the link.
    from: VirtualPath,

The path of the linked-to file.
    to: VirtualPath,

The anchor to link to in the `to` file. If empty, should link to the
full document.
    anchor: EcoString,

Turns the link into a relative URI, potentially with an `#` anchor
fragment.

This will percent-encode characters in relative paths if necessary.
Anchor fragments are guaranteed to be URI-compatible so they are not
encoded.
    pub fn into_relative_uri(self) -> StrResult<EcoString> {

Cross-bundle relative paths may contain characters that are not safe to use
in URIs. This function encodes them with percent encoding.
    fn percent_encode_path(relative_path: &str) -> EcoString {

This is the complement of an allow-list of alphanumeric + the listed
chars. The double negation is necessary because `percent_encode`
requires a denylist.

Everything not in the allow-list is percent-encoded. What characters in
a URI need to be percent-encoded depends a bit on the context (e.g. `?`
does not necessarily need to be escaped in all positions). However, we
use a very strict allow-list because overcautious encoding only results
in less pretty URIs while a missing encoding could result in a broken
link.
    static NOT_PATH_SAFE: percent_encoding::AsciiSet = percent_encoding::NON_ALPHANUMERIC

Resolves the anchor to reach the linked-to element with the given location.
    #[derive(Debug, Clone, PartialEq, Hash)]
    struct LinkAnchorIntrospection(Location, Span);


## model/list.rs

A bullet list.

Displays a sequence of items vertically, with each item introduced by a
marker.

= Example <example>
```example
Normal list.
- Text
- Math
- Layout
- ...

Multiple lines.
- This list item spans multiple
  lines because it is indented.

Function call.
#list(
  [Foundations],
  [Calculate],
  [Construct],
  [Data Loading],
)
```

= Syntax <syntax>
This function also has dedicated syntax: Start a line with a hyphen,
followed by a space to create a list item. A list item can contain multiple
paragraphs and other block-level content. All content that is indented more
than an item's marker becomes part of that item.
    #[elem(scope, title = "Bullet List", Locatable, Tagged)]
    pub struct ListElem {

Defines the default @list.spacing[spacing] of the list. If it is
`{false}`, the items are spaced apart with
@par.spacing[paragraph spacing]. If it is `{true}`, they use
@par.leading[paragraph leading] instead. This makes the list more
compact, which can look better if the items are short.

In markup mode, the value of this parameter is determined based on
whether items are separated with a blank line. If items directly follow
each other, this is set to `{true}`; if items are separated by a blank
line, this is set to `{false}`. The markup-defined tightness cannot be
overridden with set rules.

```example
- If a list has a lot of text, and
  maybe other inline content, it
  should not be tight anymore.

- To make a list wide, simply insert
  a blank line between the items.
```
    #[default(true)]
    pub tight: bool,

The marker which introduces each item.

Instead of plain content, you can also pass an array with multiple
markers that should be used for nested lists. If the list nesting depth
exceeds the number of markers, the markers are cycled. For total
control, you may pass a function that maps the list's nesting depth
(starting from `{0}`) to a desired marker.

```example
#set list(marker: [--])
- A more classic list
- With en-dashes

#set list(marker: ([•], [--]))
- Top-level
  - Nested
  - Items
- Items
```
    #[default(ListMarker::Content(vec![
    // These are all available in the default font, vertically centered, and
    // roughly of the same size (with the last one having slightly lower
    // weight because it is not filled).
    TextElem::packed('\u{2022}'), // Bullet
    TextElem::packed('\u{2023}'), // Triangular Bullet
    TextElem::packed('\u{2013}'), // En-dash
    ]))]
    pub marker: ListMarker,

The indent of each item.
    pub indent: Length,

The spacing between the marker and the body of each item.
    #[default(Em::new(0.5).into())]
    pub body_indent: Length,

The spacing between the items of the list.

If set to `{auto}`, uses paragraph @par.leading[`leading`] for tight
lists and paragraph @par.spacing[`spacing`] for wide (non-tight) lists.
    pub spacing: Smart<Length>,

Alignment to use for list markers.

Vertical alignment is always relative to the height of the list items
they are attached to. By default, it is unspecified, which means that
each marker will vertically align with the baseline of the item it is
attached to (which is usually its first line of text, or otherwise its
top).

Horizontal alignment, on the other hand, is relative to other markers at
the same list level. By default, it is set to `{end}`, meaning that
markers line up towards the end of the current text direction (`{right}`
for LTR, `{left}` for RTL text). However, since markers at each level
are usually identical, it is expected that horizontal alignment has no
actual effect, most of the time. Regardless, it is still possible for it
to make a difference in some cases, particularly if markers use counters
or other forms of state to display different content for each item.

```example
- Baseline \
  aligned

#set list(marker-align: horizon)

- Horizon \
  aligned
```
    #[default(Alignment::H(HAlignment::End))]
    pub marker_align: Alignment,

The bullet list's children.

When using the list syntax, adjacent items are automatically collected
into lists, even through constructs like for loops.

```example
#for letter in "ABC" [
  - Letter #letter
]
```
    #[variadic]
    pub children: Vec<Packed<ListItem>>,

The nesting depth.
    #[internal]
    #[fold]
    #[ghost]
    pub depth: Depth,

    #[scope]
    #[elem]
A bullet list item.
    #[elem(name = "item", title = "Bullet List Item", Tagged)]
    pub struct ListItem {

The item's body.
    #[required]
    pub body: Content,

A list's marker.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum ListMarker {

Resolve the marker for the given depth.
    pub fn resolve(

A list, enum, or term list.
    pub trait ListLike: NativeElement {

The kind of list item this list is composed of.
    type Item: ListItemLike;

Create this kind of list from its children and tightness.
    fn create(children: Vec<Packed<Self::Item>>, tight: bool) -> Self;

A list item, enum item, or term list item.
    pub trait ListItemLike: NativeElement {

Apply styles to the element's body.
    fn styled(item: Packed<Self>, styles: Styles) -> Packed<Self>;


## model/mod.rs

Hook up all `model` definitions.
    pub fn define(global: &mut Scope, features: &Features) {


## model/numbering.rs

Applies a numbering to a sequence of numbers.

A numbering defines how a sequence of numbers should be displayed as
content. It is defined either through a pattern string or an arbitrary
function.

A numbering pattern consists of counting symbols, for which the actual
number is substituted, their prefixes, and one suffix. The prefixes and the
suffix are displayed as-is.

= Example <example>
```example
#numbering("1.1)", 1, 2, 3) \
#numbering("1.a.i", 1, 2) \
#numbering("I – 1", 12, 2) \
#numbering(
  (..nums) => nums
    .pos()
    .map(str)
    .join(".") + ")",
  1, 2, 3,
)
```

= Numbering patterns and numbering functions <patterns-and-functions>
There are multiple instances where you can provide a numbering pattern or
function in Typst. For example, when defining how to number
@heading[headings] or @figure[figures]. Every time, the expected format is
the same as the one described below for the
@numbering.numbering[`numbering`] parameter.

The following example illustrates that a numbering function is just a
regular @function[function] that accepts numbers and returns @content.

```example
#let unary(.., last) = "|" * last
#set heading(numbering: unary)
= First heading
= Second heading
= Third heading
```
    #[func]
    pub fn numbering(

Defines how the numbering works.

*Counting symbols* are `1`, `a`, `A`, `i`, `I`, `α`, `Α`, `一`, `壹`,
`あ`, `い`, `ア`, `イ`, `א`, `가`, `ㄱ`, `*`, `١`, `۱`, `१`, `১`, `ক`,
`①`, and `⓵`. They are replaced by the number in the sequence,
preserving the original case.

The `*` character means that symbols should be used to count, in the
order of `*`, `†`, `‡`, `§`, `¶`, `‖`. If there are more than six items,
the number is represented using repeated symbols.

*Suffixes* are all characters after the last counting symbol. They are
displayed as-is at the end of any rendered number.

*Prefixes* are all characters that are neither counting symbols nor
suffixes. They are displayed as-is at in front of their rendered
equivalent of their counting symbol.

This parameter can also be an arbitrary function that gets each number
as an individual argument. When given a function, the `numbering`
function just forwards the arguments to that function. While this is not
particularly useful in itself, it means that you can just give arbitrary
numberings to the `numbering` function without caring whether they are
defined as a pattern or function.
    numbering: Numbering,

The numbers to apply the numbering to. Must be non-negative.

In general, numbers are counted from one. A number of zero indicates
that the first element has not yet appeared.

If `numbering` is a pattern and more numbers than counting symbols are
given, the last counting symbol with its prefix is repeated.
    #[variadic]
    numbers: Vec<u64>,

How to number a sequence of things.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum Numbering {

A pattern with prefix, numbering, lower / upper case and suffix.
    Pattern(NumberingPattern),

A closure mapping from an item's number to content.
    Func(Func),

Apply the pattern to the given numbers.
    pub fn apply(

Trim the prefix suffix if this is a pattern.
    pub fn trimmed(mut self) -> Self {

How to turn a number into text.

A pattern consists of a prefix, followed by one of the counter symbols (see
[`numbering()`] docs), and then a suffix.

Examples of valid patterns:
- `1)`
- `a.`
- `(I)`
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct NumberingPattern {

Apply the pattern to the given number.

If `warning_context` is not [`None`], when an error would normally be
returned, a warning is emitted instead and the returned value uses
Arabic numerals in place of the numeral system that caused the error.
    pub fn apply(

Auxiliary method for [`NumberingPattern::apply`].

Can be removed when the deprecation warnings are turned into hard
errors.
    fn apply_with<D: Display>(

Apply only the k-th segment of the pattern to a number.
    pub fn apply_kth(

How many counting symbols this pattern has.
    pub fn pieces(&self) -> usize {

Applies a numeral system to a number. In case of an error, fall back to
Arabic numerals.

This is a temporary function that should be replaced by [`apply_system`]
when the deprecation warning is turned into a hard error.
    fn apply_system_with_fallback(


## model/outline.rs

A table of contents, figures, or other elements.

This function generates a list of all occurrences of an element in the
document, up to a given @outline.depth[`depth`]. The element's numbering and
page number will be displayed in the outline alongside its title or caption.

= Example <example>
```example
#set heading(numbering: "1.")
#outline()

= Introduction
#lorem(5)

= Methods
== Setup
#lorem(10)
```

= Alternative outlines <alternative-outlines>
In its default configuration, this function generates a table of contents.
By setting the `target` parameter, the outline can be used to generate a
list of other kinds of elements than headings.

In the example below, we list all figures containing images by setting
`target` to `{figure.where(kind: image)}`. Just the same, we could have set
it to `{figure.where(kind: table)}` to generate a list of tables.

We could also set it to just `figure`, without using a
@function.where[`where`] selector, but then the list would contain _all_
figures, be it ones containing images, tables, or other material.

```example
#outline(
  title: [List of Figures],
  target: figure.where(kind: image),
)

#figure(
  image("tiger.jpg"),
  caption: [A nice figure!],
)
```

= Styling the outline <styling-the-outline>
At the most basic level, you can style the outline by setting properties on
it and its entries. This way, you can customize the outline's
@outline.title[title], how outline entries are @outline.indent[indented],
and how the space between an entry's text and its page number should be
@outline.entry.fill[filled].

Richer customization is possible through configuration of the outline's
@outline.entry[entries]. The outline generates one entry for each outlined
element.

== #short-or-long[Entry Spacing][Spacing the entries] <entry-spacing>
Outline entries are @block[blocks], so you can adjust the spacing between
them with normal block-spacing rules:

```example
#show outline.entry.where(
  level: 1
): set block(above: 1.2em)

#outline()

= About ACME Corp.
== History
=== Origins
= Products
== ACME Tools
```

== #short-or-long[Building An Entry][
  Building an outline entry from its parts
] <building-an-entry>
For full control, you can also write a transformational show rule on
`outline.entry`. However, the logic for properly formatting and indenting
outline entries is quite complex and the outline entry itself only contains
two fields: The level and the outlined element.

For this reason, various helper functions are provided. You can mix and
match these to compose an entry from just the parts you like.

The default show rule for an outline entry looks like this
#footnote[The outline of equations is the exception to this rule as it does
not have a body and thus does not use indented layout.]:

```typ
#show outline.entry: it => link(
  it.element.location(),
  it.indented(it.prefix(), it.inner()),
)
```

- The @outline.entry.indented[`indented`] function takes an optional prefix
  and inner content and automatically applies the proper indentation to it,
  such that different entries align nicely and long headings wrap properly.

- The @outline.entry.prefix[`prefix`] function formats the element's
  numbering (if any). It also appends a supplement for certain elements.

- The @outline.entry.inner[`inner`] function combines the element's
  @outline.entry.body[`body`], the filler, and the
  @outline.entry.page[`page` number].

You can use these individual functions to format the outline entry in
different ways. Let's say, you'd like to fully remove the filler and page
numbers. To achieve this, you could write a show rule like this:

```example
#show outline.entry: it => link(
  it.element.location(),
  // Keep just the body, dropping
  // the fill and the page.
  it.indented(it.prefix(), it.body()),
)

#outline()

= About ACME Corp.
== History
```
    #[elem(scope, keywords = ["Table of Contents", "toc"], ShowSet, LocalName, Locatable, Tagged)]
    pub struct OutlineElem {

The title of the outline.

- When set to `{auto}`, an appropriate title for the
  @text.lang[text language] will be used.
- When set to `{none}`, the outline will not have a title.
- A custom title can be set by passing content.

The outline's heading will not be numbered by default, but you can force
it to be with a show-set rule:
`{show outline: set heading(numbering: "1.")}`
    pub title: Smart<Option<Content>>,

The type of element to include in the outline.

To list figures containing a specific kind of element, like an image or
a table, you can specify the desired kind in a @function.where[`where`]
selector. See the section on
@outline:alternative-outlines[alternative outlines] for more details.

```example
#outline(
  title: [List of Tables],
  target: figure.where(kind: table),
)

#figure(
  table(
    columns: 4,
    [t], [1], [2], [3],
    [y], [0.3], [0.7], [0.5],
  ),
  caption: [Experiment results],
)
```
    #[default(LocatableSelector(HeadingElem::ELEM.select()))]
    pub target: LocatableSelector,

The maximum level up to which elements are included in the outline. When
this argument is `{none}`, all elements are included.

```example
#set heading(numbering: "1.")
#outline(depth: 2)

= Yes
Top-level section.

== Still
Subsection.

=== Nope
Not included.
```
    pub depth: Option<NonZeroUsize>,

How to indent the outline's entries.

- `{auto}`: Indents the numbering/prefix of a nested entry with the
  title of its parent entry. If the entries are not numbered (e.g., via
  @heading.numbering[heading numbering]), this instead simply inserts a
  fixed amount of `{1.2em}` indent per level.

- @relative[Relative length]: Indents the entry by the specified length
  per nesting level. Specifying `{2em}`, for instance, would indent
  top-level headings by `{0em}` (not nested), second level headings by
  `{2em}` (nested once), third-level headings by `{4em}` (nested twice)
  and so on.

- @function[Function]: You can further customize this setting with a
  function. That function receives the nesting level as a parameter
  (starting at 0 for top-level headings/elements) and should return a
  (relative) length. For example, `{n => n * 2em}` would be equivalent
  to just specifying `{2em}`.

```example
>>> #show heading: none
#set heading(numbering: "I-I.")
#set outline(title: none)

#outline()
#line(length: 100%)
#outline(indent: 3em)

= Software engineering technologies
== Requirements
== Tools and technologies
=== Code editors
== Analyzing alternatives
= Designing software components
= Testing and integration
```
    pub indent: Smart<OutlineIndent>,

    #[scope]
    #[elem]
Produces the heading for the outline, if any.
    pub fn realize_title(&self, styles: StyleChain) -> Option<Content> {

Realizes the entries in a flat fashion.
    pub fn realize_flat(

Realizes the entries in a tree fashion.
    pub fn realize_tree(

Realizes the entries as a lazy iterator.
    fn realize_iter(

A node in a tree of outline entry.
    #[derive(Debug)]
    pub struct OutlineNode<T = Packed<OutlineEntry>> {

The entry itself.
    pub entry: T,

The entry's level.
    pub level: NonZeroUsize,

Its descendants.
    pub children: Vec<OutlineNode<T>>,

Turns a flat list of entries into a tree.

Each entry in the iterator should be accompanied by
- a level
- a boolean indicating whether it is included (`true`) or skipped (`false`)
    pub fn build_tree(

Defines how an outline is indented.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum OutlineIndent {

Indents by the specified length per level.
    Rel(Rel),

Resolve the indent for a specific level through the given function.
    Func(Func),

Resolve the indent for an entry with the given level.
    fn resolve(

Marks an element as being able to be outlined.
    pub trait Outlinable: Refable {

Whether this element should be included in the outline.
    fn outlined(&self) -> bool;

The nesting level of this element.
    fn level(&self) -> NonZeroUsize {

Constructs the default prefix given the formatted numbering.
    fn prefix(&self, numbers: Content) -> Content;

The body of the entry.
    fn body(&self) -> Content;

Represents an entry line in an outline.

With show-set and show rules on outline entries, you can richly customize
the outline's appearance. See the
@outline:styling-the-outline[section on styling the outline] for details.
    #[elem(scope, name = "entry", title = "Outline Entry", Locatable, Tagged)]
    pub struct OutlineEntry {

The nesting level of this outline entry. Starts at `{1}` for top-level
entries.
    #[required]
    pub level: NonZeroUsize,

The element this entry refers to. Its location will be available through
the @content.location[`location`] method on the content and can be
@link[linked] to.
    #[required]
    pub element: Content,

Content to fill the space between the title and the page number. Can be
set to `{none}` to disable filling.

The `fill` will be placed into a fractionally sized box that spans the
space between the entry's body and the page number. When using show
rules to override outline entries, it is thus recommended to wrap the
fill in a @box with fractional width, i.e. `{box(width: 1fr, it.fill)}`.

When using @repeat, the @repeat.gap[`gap`] property can be useful to
tweak the visual weight of the fill.

```example
#set outline.entry(fill: line(length: 100%))
#outline()

= A New Beginning
```
    #[default(Some(
    RepeatElem::new(TextElem::packed("."))
    .with_gap(Em::new(0.15).into())
    .pack()
    ))]
    pub fill: Option<Content>,

Lets outline entries access the outline they are part of. This is a bit
of a hack and should be superseded by a proper ancestry mechanism.
    #[ghost]
    #[internal]
    pub parent: Option<Packed<OutlineElem>>,

    #[scope]
A helper function for producing an indented entry layout: Lays out a
prefix and the rest of the entry in an indent-aware way.

If the parent outline's @outline.indent[`indent`] is `{auto}`, the inner
content of all entries at level `N` is aligned with the prefix of all
entries at level `N + 1`, leaving at least `gap` space between the
prefix and inner parts. Furthermore, the `inner` contents of all entries
at the same level are aligned.

If the outline's indent is a fixed value or a function, the prefixes are
indented, but the inner contents are simply offset from the prefix by
the specified `gap`, rather than aligning outline-wide. For a visual
explanation, see @outline.indent.
    #[func(contextual)]
    pub fn indented(

The `prefix` is aligned with the `inner` content of entries that
have level one less.

In the default show rule, this is just `it.prefix()`, but it can be
freely customized.
    prefix: Option<Content>,

The formatted inner content of the entry.

In the default show rule, this is just `it.inner()`, but it can be
freely customized.
    inner: Content,

The gap between the prefix and the inner content.
    #[named]
    #[default(Em::new(0.5).into())]
    gap: Length,

Formats the element's numbering (if any).

This also appends the element's supplement in case of figures or
equations. For instance, it would output `1.1` for a heading, but
`Figure 1` for a figure, as is usual for outlines.
    #[func(contextual)]
    pub fn prefix(

Creates the default inner content of the entry.

This includes the body, the fill, and page number.
    #[func(contextual)]
    pub fn inner(

The content which is displayed in place of the referred element at its
entry in the outline. For a heading, this is its @heading.body[`body`];
for a figure a caption and for equations, it is empty.
    #[func]
    pub fn body(&self) -> StrResult<Content> {

The page number of this entry's element, formatted with the numbering
set for the referenced page.
    #[func(contextual)]
    pub fn page(

Returns the location of the outlined element.
    pub fn element_location(&self) -> HintedStrResult<Location> {

Measures the width of a prefix.
    fn measure_prefix(

Compute the base indent and hanging indent for an auto-indented outline
entry of the given level, with the given prefix inset.
    fn compute_auto_indents(

Determines the maximum prefix inset (prefix width + gap) at each outline
level, for the outline with the given `loc`. Levels for which there is no
information available yield `None`.
    #[comemo::memoize]
    fn determine_prefix_widths(elems: &[Content]) -> SmallVec<[Option<Abs>; 4]> {

Helper type for introspection-based prefix alignment.
    #[elem(Construct, Unqueriable, Locatable)]
    pub(crate) struct PrefixInfo {

The location of the outline this prefix is part of. This is used to
scope prefix computations to a specific outline.
    #[required]
    key: Location,

The level of this prefix's entry.
    #[required]
    #[internal]
    level: NonZeroUsize,

The width of the prefix, including the gap.
    #[required]
    #[internal]
    inset: Abs,


## model/par.rs

A logical subdivison of textual content.

Typst automatically collects _inline-level_ elements into paragraphs.
Inline-level elements include @text[text], @h[horizontal spacing],
@box[boxes], and @math.equation[inline equations].

To separate paragraphs, use a blank line (or an explicit @parbreak).
Paragraphs are also automatically interrupted by any block-level element
(like @block, @place, or anything that shows itself as one of these).

The `par` element is primarily used in set rules to affect paragraph
properties, but it can also be used to explicitly display its argument as a
paragraph of its own. Then, the paragraph's body may not contain any
block-level content.

= Boxes and blocks <boxes-and-blocks>
As explained above, usually paragraphs only contain inline-level content.
However, you can integrate any kind of block-level content into a paragraph
by wrapping it in a @box.

Conversely, you can separate inline-level content from a paragraph by
wrapping it in a @block. In this case, it will not become part of any
paragraph at all. Read the following section for an explanation of why that
matters and how it differs from just adding paragraph breaks around the
content.

= What becomes a paragraph? <what-becomes-a-paragraph>
When you add inline-level content to your document, Typst will automatically
wrap it in paragraphs. However, a typical document also contains some text
that is not semantically part of a paragraph, for example in a heading or
caption.

The rules for when Typst wraps inline-level content in a paragraph are as
follows:

- All text at the root of a document is wrapped in paragraphs.

- Text in a container (like a `block`) is only wrapped in a paragraph if the
  container holds any block-level content. If all of the contents are
  inline-level, no paragraph is created.

In the laid-out document, it's not immediately visible whether text became
part of a paragraph. However, it is still important for various reasons:

- Certain paragraph styling like `first-line-indent` will only apply to
  proper paragraphs, not any text. Similarly, `par` show rules of course
  only trigger on paragraphs.

- A proper distinction between paragraphs and other text helps people who
  rely on Assistive Technology (AT) (such as screen readers) navigate and
  understand the document properly.

- PDF export will generate a `P` tag only for paragraphs.

- HTML export will generate a `<p>` tag only for paragraphs.

When creating custom reusable components, you can and should take charge
over whether Typst creates paragraphs. By wrapping text in a @block instead
of just adding paragraph breaks around it, you can force the absence of a
paragraph. Conversely, by adding a @parbreak after some content in a
container, you can force it to become a paragraph even if it's just one
word. This is, for example, what @list.tight[non-`tight`] lists do to force
their items to become paragraphs.

= Example <example>
```example
#set par(
  first-line-indent: 1em,
  spacing: 0.65em,
  justify: true,
)

We proceed by contradiction.
Suppose that there exists a set
of positive integers $a$, $b$, and
$c$ that satisfies the equation
$a^n + b^n = c^n$ for some
integer value of $n > 2$.

Without loss of generality,
let $a$ be the smallest of the
three integers. Then, we ...
```
    #[elem(scope, title = "Paragraph", Locatable, Tagged)]
    pub struct ParElem {

The spacing between lines.

Leading defines the spacing between the @text.bottom-edge[bottom edge]
of one line and the @text.top-edge[top edge] of the following line. By
default, these two properties are up to the font, but they can also be
configured manually with a text set rule.

By setting top edge, bottom edge, and leading, you can also configure a
consistent baseline-to-baseline distance. You could, for instance, set
the leading to `{1em}`, the top-edge to `{0.8em}`, and the bottom-edge
to `{-0.2em}` to get a baseline gap of exactly `{2em}`. The exact
distribution of the top- and bottom-edge values affects the bounds of
the first and last line.

```preview
// Color palette
#let c = (
  par-line: aqua.transparentize(60%),
  leading-line: blue,
  leading-text: blue.darken(20%),
  spacing-line: orange.mix(red).darken(15%),
  spacing-text: orange.mix(red).darken(20%),
)

// A sample text for measuring font metrics.
#let sample-text = [A]

// Number of lines in each paragraph
#let n-lines = (4, 4, 2)
#let annotated-lines = (4, 8)

// The wide margin is for annotations
#set page(width: 350pt, margin: (x: 20%))

#context {
  let text-height = measure(sample-text).height
  let line-height = text-height + par.leading.to-absolute()

  let jumps = n-lines
    .map(n => ((text-height,) * n).intersperse(par.leading))
    .intersperse(par.spacing)
    .flatten()

  place(grid(
    ..jumps
      .enumerate()
      .map(((i, h)) => if calc.even(i) {
        // Draw a stripe for the line
        block(height: h, width: 100%, fill: c.par-line)
      } else {
        // Put an annotation for the gap
        let sw(a, b) = if h == par.leading { a } else { b }

        align(end, block(
          height: h,
          outset: (right: sw(0.5em, 1em)),
          stroke: (
            left: none,
            rest: 0.5pt + sw(c.leading-line, c.spacing-line),
          ),
          if i / 2 <= sw(..annotated-lines) {
            place(horizon, dx: 1.3em, text(
              0.8em,
              sw(c.leading-text, c.spacing-text),
              sw([leading], [spacing]),
            ))
          },
        ))
      })
  ))

  // Mark top and bottom edges
  place(
    // pos: top/bottom edge
    // dy: Δy to the last mark
    // kind: leading/spacing
    for (pos, dy, kind) in (
      (bottom, text-height, "leading"),
      (top, par.leading, "leading"),
      (bottom, (n-lines.first() - 1) * line-height - par.leading, "spacing"),
      (top, par.spacing, "spacing"),
    ) {
      v(dy)

      let c-text = c.at(kind + "-text")
      let c-line = c.at(kind + "-line")

      place(end, box(
        height: 0pt,
        grid(
          columns: 2,
          column-gutter: 0.2em,
          align: pos,
          move(
            // Compensate optical illusion
            dy: if pos == top { -0.2em } else { 0.05em },
            text(0.8em, c-text)[#repr(pos) edge],
          ),
          line(length: 1em, stroke: 0.5pt + c-line),
        ),
      ))
    },
  )
}

#set par(justify: true)
#set text(luma(25%), overhang: false)
#show ". ": it => it + parbreak()
#lorem(55)
```
    #[default(Em::new(0.65).into())]
    pub leading: Length,

The spacing between paragraphs.

Just like leading, this defines the spacing between the bottom edge of a
paragraph's last line and the top edge of the next paragraph's first
line. Spacing acts both above and below, collapsing to the greater of
the amounts defined by adjacent paragraphs.

When a paragraph is adjacent to a @block, that block's
@block.above[`above`] or @block.below[`below`] property takes precedence
over the paragraph spacing. Headings, for instance, reduce the spacing
below them by default for a better look.
    #[default(Em::new(1.2).into())]
    pub spacing: Length,

Whether to justify text in its line.

Hyphenation will be enabled for justified paragraphs if the
@text.hyphenate[text function's `hyphenate` property] is set to `{auto}`
and the current language is known.

Note that the current @align.alignment[alignment] still has an effect on
the placement of the last line except if it ends with a
@linebreak.justify[justified line break].

By default, Typst only changes the spacing between words to achieve
justification. However, you can also allow it to adjust the spacing
between individual characters using the
@par.justification-limits[`justification-limits` property].
    #[default(false)]
    pub justify: bool,

How much the spacing between words and characters may be adjusted during
justification.

When justifying text, Typst needs to stretch or shrink a line to the
full width of the measure. To achieve this, by default, it adjusts the
spacing between words. Additionally, it can also adjust the spacing
between individual characters. This property allows you to configure
lower and upper bounds for these adjustments.

The property accepts a dictionary with two entries, `spacing` and
`tracking`, each containing a dictionary with the keys `min` and `max`.
The `min` keys define down to which lower bound gaps may be shrunk while
the `max` keys define up to which upper bound they may be stretched.

- The `spacing` entry defines how much the width of spaces between words
  may be adjusted. It is closely related to @text.spacing and its `min`
  and `max` keys accept @relative[relative lengths], just like the
  `spacing` property.

  A `min` value of `{100%}` means that spaces should retain their normal
  size (i.e. not be shrunk), while a value of `{90% - 0.01em}` would
  indicate that a space can be shrunk to a width of 90% of its normal
  width minus 0.01× the current font size. Similarly, a `max` value of
  `{100% + 0.02em}` means that a space's width can be increased by 0.02×
  the current font size. The ratio part must always be positive. The
  length part, meanwhile, must not be positive for `min` and not be
  negative for `max`.

  Note that spaces may still be expanded beyond the `max` value if there
  is no way to justify the line otherwise. However, other means of
  justification (e.g. spacing apart characters if the `tracking` entry
  is configured accordingly) are first used to their maximum.

- The `tracking` entry defines how much the spacing between letters may
  be adjusted. It is closely related to @text.tracking and its `min` and
  `max` keys accept @length[lengths], just like the `tracking` property.
  Unlike `spacing`, it does not accept relative lengths because the base
  of the relative length would vary for each character, leading to an
  uneven visual appearance. The behavior compared to `spacing` is as if
  the base was `{100%}`.

  Otherwise, the `min` and `max` values work just like for `spacing`. A
  `max` value of `{0.01em}` means that additional spacing amounting to
  0.01× of the current font size may be inserted between every pair of
  characters. Note that this also includes the gaps between spaces and
  characters, so for spaces the values of `tracking` act in addition to
  the values for `spacing`.

If you only specify one of `spacing` or `tracking`, the other retains
its previously set value (or the default if it was not previously set).

If you want to enable character-level justification, a good value for
the `min` and `max` keys is around `{0.01em}` to `{0.02em}` (negated for
`min`). Using the same value for both gives a good baseline, but
tweaking the two values individually may produce more balanced results,
as demonstrated in the example below. Be careful not to set the bounds
too wide, as it quickly looks unnatural.

Using character-level justification is an impactful microtypographical
technique that can improve the appearance of justified text, especially
in narrow columns. Note though that character-level justification does
not work with every font or language. For example, cursive fonts connect
letters. Using character-level justification would lead to jagged
connections.

#example(
  title: "Character-level justification",
  ```
  #let example(name) = columns(2, gutter: 10pt)[
    #place(top, float: true, scope: "parent", strong(name))
  >>> Anne Christine Bayley (1~June 1934 – 31~December 2024) was an
  >>> English surgeon. She was awarded the Order of the British Empire
  >>> for her research into HIV/AIDS patients in Zambia and for
  >>> documenting the spread of the disease among heterosexual patients in
  >>> Africa. In addition to her clinical work, she was a lecturer and
  >>> head of the surgery department at the University of Zambia School of
  >>> Medicine. In the 1990s, she returned to England, where she was
  >>> ordained as an Anglican priest. She continued to be active in Africa
  >>> throughout her retirement years.
  <<<   /* Text from https://en.wikipedia.org/wiki/Anne_Bayley */
  ]

  #set page(width: 440pt, height: 21em, margin: 15pt)
  #set par(justify: true)
  #set text(size: 0.8em)

  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,
    {
      // These are Typst's default limits.
      set par(justification-limits: (
        spacing: (min: 100% * 2 / 3, max: 150%),
        tracking: (min: 0em, max: 0em),
      ))
      example[Word-level justification]
    },
    {
      // These are our custom character-level limits.
      set par(justification-limits: (
        tracking: (min: -0.01em, max: 0.02em),
      ))
      example[Character-level justification]
    },
  )
  ```
)
    #[fold]
    pub justification_limits: JustificationLimits,

How to determine line breaks.

When this property is set to `{auto}`, its default value, optimized line
breaks will be used for justified paragraphs. Enabling optimized line
breaks for ragged paragraphs may also be worthwhile to improve the
appearance of the text.

```example
#set page(width: 207pt)
#set par(linebreaks: "simple")
Some texts feature many longer
words. Those are often exceedingly
challenging to break in a visually
pleasing way.

#set par(linebreaks: "optimized")
Some texts feature many longer
words. Those are often exceedingly
challenging to break in a visually
pleasing way.
```
    pub linebreaks: Smart<Linebreaks>,

The indent the first line of a paragraph should have.

By default, only the first line of a consecutive paragraph will be
indented (not the first one in the document or container, and not
paragraphs immediately following other block-level elements).

If you want to indent all paragraphs instead, you can pass a dictionary
containing the `amount` of indent as a length and the pair
`{all: true}`. When `all` is omitted from the dictionary, it defaults to
`{false}`.

By typographic convention, paragraph breaks are indicated either by some
space between paragraphs or by indented first lines. Consider
- reducing the @par.spacing[paragraph `spacing`] to the
  @par.leading[`leading`] using `{set par(spacing: 0.65em)}`
- increasing the @block.spacing[block `spacing`] (which inherits the
  paragraph spacing by default) to the original paragraph spacing using
  `{set block(spacing: 1.2em)}`

```example
#set block(spacing: 1.2em)
#set par(
  first-line-indent: 1.5em,
  spacing: 0.65em,
)

The first paragraph is not affected
by the indent.

But the second paragraph is.

#line(length: 100%)

#set par(first-line-indent: (
  amount: 1.5em,
  all: true,
))

Now all paragraphs are affected
by the first line indent.

Even the first one.
```
    #[fold]
    pub first_line_indent: FirstLineIndent,

The indent that all but the first line of a paragraph should have.

```example
#set par(hanging-indent: 1em)

#lorem(15)
```
    pub hanging_indent: Length,

The contents of the paragraph.
    #[required]
    pub body: Content,

    #[scope]
    #[elem]
Configures how justification may distribute spacing.
    #[derive(Debug, Copy, Clone, PartialEq, Hash)]
    pub struct JustificationLimits {

Limits for spacing, relative to the space width.
    spacing: Option<Limits<Rel>>,

Limits for tracking, _in addition_ to the glyph width.
    tracking: Option<Limits<Length>>,

Access the spacing limits.
    pub fn spacing(&self) -> &Limits<Rel> {

Access the tracking limits.
    pub fn tracking(&self) -> &Limits<Length> {

Determines the minimum and maximum size by or to which spacing may be shrunk
and stretched.
    #[derive(Debug, Copy, Clone, PartialEq, Hash)]
    pub struct Limits<T> {

Minimum allowable adjustment.
    pub min: T,

Maximum allowable adjustment.
    pub max: T,

Not implementing `FromValue` here because we want to pass the `field`
for the error message. Ideally, the casting infrastructure would be
bit more flexible here.
    fn cast(value: Value, field: &str) -> HintedStrResult<Self>

Validation for limit components.
    trait Limit: Sized {

How to determine line breaks in a paragraph.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum Linebreaks {

Determine the line breaks in a simple first-fit style.
    Simple,

Optimize the line breaks for the whole paragraph.

Typst will try to produce more evenly filled lines of text by
considering the whole paragraph when calculating line breaks.
    Optimized,

Configuration for first line indent.

Here `None` means unspecified and fields set to it are inherited.
    #[derive(Debug, Copy, Clone, PartialEq, Hash)]
    pub struct FirstLineIndent {

The amount of indent.
    amount: Option<Length>,

Whether to indent all paragraphs, not just consecutive ones.
    all: Option<bool>,

Amount of indent, with default resolved.
    pub fn amount(&self) -> Length {

Whether to indent all paragraphs, not just consecutive ones, with
default resolved.
    pub fn all(&self) -> bool {

A paragraph break.

This starts a new paragraph. Especially useful when used within code like
@reference:scripting:loops[for loops]. Multiple consecutive paragraph breaks
collapse into a single one.

= Example <example>
```example
#for i in range(3) {
  [Blind text #i: ]
  lorem(5)
  parbreak()
}
```

= Syntax <syntax>
Instead of calling this function, you can insert a blank line into your
markup to create a paragraph break.
    #[elem(title = "Paragraph Break", Unlabellable)]
    pub struct ParbreakElem {}

Get the globally shared paragraph element.
    pub fn shared() -> &'static Content {

A paragraph line.

This element is exclusively used for line number configuration through set
rules and cannot be placed.

The @par.line.numbering[`numbering`] option is used to enable line numbers
by specifying a numbering format.

```example
>>> #set page(margin: (left: 3em))
#set par.line(numbering: "1")

Roses are red. \
Violets are blue. \
Typst is there for you.
```

The `numbering` option takes either a predefined
@numbering[numbering pattern] or a function returning styled content. You
can disable line numbers for text inside certain elements by setting the
numbering to `{none}` using show-set rules.

```example
>>> #set page(margin: (left: 3em))
// Styled red line numbers.
#set par.line(
  numbering: n => text(red)[#n]
)

// Disable numbers inside figures.
#show figure: set par.line(
  numbering: none
)

Roses are red. \
Violets are blue.

#figure(
  caption: [Without line numbers.]
)[
  Lorem ipsum \
  dolor sit amet
]

The text above is a sample \
originating from distant times.
```

This element exposes further options which may be used to control other
aspects of line numbering, such as its @par.line.number-align[alignment] or
@par.line.number-margin[margin]. In addition, you can control whether the
numbering is reset on each page through the
@par.line.numbering-scope[`numbering-scope`] option.
    #[elem(name = "line", title = "Paragraph Line", keywords = ["line numbering"], Construct, Locatable)]
    pub struct ParLine {

How to number each line. Accepts a
@numbering[numbering pattern or function] taking a single number.

```example
>>> #set page(margin: (left: 3em))
#set par.line(numbering: "I")

Roses are red. \
Violets are blue. \
Typst is there for you.
```

```example
>>> #set page(width: 200pt, margin: (left: 3em))
#set par.line(
  numbering: i => if calc.rem(i, 5) == 0 or i == 1 { i },
)

#lorem(60)
```
    #[ghost]
    pub numbering: Option<Numbering>,

The alignment of line numbers associated with each line.

The default of `{auto}` indicates a smart default where numbers grow
horizontally away from the text, considering the margin they're in and
the current text direction.

```example
>>> #set page(margin: (left: 3em))
#set par.line(
  numbering: "I",
  number-align: left,
)

Hello world! \
Today is a beautiful day \
For exploring the world.
```
    #[ghost]
    pub number_align: Smart<HAlignment>,

The margin at which line numbers appear.

_Note:_ In a multi-column document, the line numbers for paragraphs
inside the last column will always appear on the `{end}` margin (right
margin for left-to-right text and left margin for right-to-left),
regardless of this configuration. That behavior cannot be changed at
this moment.

```example
>>> #set page(margin: (right: 3em))
#set par.line(
  numbering: "1",
  number-margin: right,
)

= Report
- Brightness: Dark, yet darker
- Readings: Negative
```
    #[ghost]
    #[default(OuterHAlignment::Start)]
    pub number_margin: OuterHAlignment,

The distance between line numbers and text.

The default value of `{auto}` results in a clearance that is adaptive to
the page width and yields reasonable results in most cases.

```example
>>> #set page(margin: (left: 3em))
#set par.line(
  numbering: "1",
  number-clearance: 4pt,
)

Typesetting \
Styling \
Layout
```
    #[ghost]
    #[default]
    pub number_clearance: Smart<Length>,

Controls when to reset line numbering.

_Note:_ The line numbering scope must be uniform across each page run (a
page run is a sequence of pages without an explicit pagebreak in
between). For this reason, set rules for it should be defined before any
page content, typically at the very start of the document.

```example
>>> #set page(margin: (left: 3em))
#set par.line(
  numbering: "1",
  numbering-scope: "page",
)

First line \
Second line
#pagebreak()
First line again \
Second line again
```
    #[ghost]
    #[default(LineNumberingScope::Document)]
    pub numbering_scope: LineNumberingScope,

Possible line numbering scope options, indicating how often the line number
counter should be reset.

Note that, currently, manually resetting the line number counter is not
supported.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum LineNumberingScope {

Indicates that the line number counter spans the whole document, i.e.,
it's never automatically reset.
    Document,

Indicates that the line number counter should be reset at the start of
every new page.
    Page,

A marker used to indicate the presence of a line.

This element is added to each line in a paragraph and later searched to find
out where to add line numbers.
    #[elem(Construct, Unqueriable, Locatable, Count)]
    pub struct ParLineMarker {


## model/quote.rs

Displays a quote alongside an optional attribution.

= Example <example>
```example
Plato is often misquoted as the author of #quote[I know that I know
nothing], however, this is a derivation form his original quote:

#set quote(block: true)

#quote(attribution: [Plato])[
  ... ἔοικα γοῦν τούτου γε σμικρῷ τινι αὐτῷ τούτῳ σοφώτερος εἶναι, ὅτι
  ἃ μὴ οἶδα οὐδὲ οἴομαι εἰδέναι.
]
#quote(attribution: [from the Henry Cary literal translation of 1897])[
  ... I seem, then, in just this little thing to be wiser than this man at
  any rate, that what I do not know I do not think I know either.
]
```

By default block quotes are padded left and right by `{1em}`, alignment and
padding can be controlled with show rules:

```example
#set quote(block: true)
#show quote: set align(center)
#show quote: set pad(x: 5em)

#quote[
  You cannot pass... I am a servant of the Secret Fire, wielder of the
  flame of Anor. You cannot pass. The dark fire will not avail you,
  flame of Udûn. Go back to the Shadow! You cannot pass.
]
```
    #[elem(Locatable, Tagged, ShowSet)]
    pub struct QuoteElem {

Whether this is a block quote.

```example
An inline citation would look like
this: #quote(
  attribution: [René Descartes]
)[
  cogito, ergo sum
], and a block equation like this:
#quote(
  block: true,
  attribution: [JFK]
)[
  Ich bin ein Berliner.
]
```
    pub block: bool,

Whether double quotes should be added around this quote.

The double quotes used are inferred from the `quotes` property on
@smartquote[smartquote], which is affected by the `lang` property on
@text[text].

- `{true}`: Wrap this quote in double quotes.
- `{false}`: Do not wrap this quote in double quotes.
- `{auto}`: Infer whether to wrap this quote in double quotes based on
  the `block` property. If `block` is `{false}`, double quotes are
  automatically added.

```example
#set text(lang: "de")

Ein deutsch-sprechender Author
zitiert unter umständen JFK:
#quote[Ich bin ein Berliner.]

#set text(lang: "en")

And an english speaking one may
translate the quote:
#quote[I am a Berliner.]
```
    pub quotes: Smart<bool>,

The attribution of this quote, usually the author or source. Can be a
label pointing to a bibliography entry or any content. By default only
displayed for block quotes, but can be changed using a `{show}` rule.

```example
#quote(attribution: [René Descartes])[
  cogito, ergo sum
]

#show quote.where(block: false): it => {
  ["] + h(0pt, weak: true) + it.body + h(0pt, weak: true) + ["]
  if it.attribution != none [ (#it.attribution)]
}

#quote(
  attribution: link("https://typst.app/home")[typst.app]
)[
  Compose papers faster
]

#set quote(block: true)

#quote(attribution: <tolkien54>)[
  You cannot pass... I am a servant
  of the Secret Fire, wielder of the
  flame of Anor. You cannot pass. The
  dark fire will not avail you, flame
  of Udûn. Go back to the Shadow! You
  cannot pass.
]

#bibliography("works.bib", style: "apa")
```
    pub attribution: Option<Attribution>,

The quote.
    #[required]
    pub body: Content,

The nesting depth.
    #[internal]
    #[fold]
    #[ghost]
    pub depth: Depth,

Quotes the body content with the appropriate quotes based on the current
styles and surroundings.
    pub fn quoted(body: Content, styles: StyleChain<'_>) -> Content {

Attribution for a [quote](QuoteElem).
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum Attribution {

Realize as an em dash followed by text or a citation.
    pub fn realize(&self, span: Span) -> Content {


## model/reference.rs

A reference to a label or bibliography.

Takes a label and cross-references it. There are two kind of references,
determined by its @ref.form[`form`]: `{"normal"}` and `{"page"}`.

The default, a `{"normal"}` reference, produces a textual reference to a
label. For example, a reference to a heading will yield an appropriate
string such as "Section 1" for a reference to the first heading. The word
"Section" depends on the @text.lang[`lang`] setting and is localized
accordingly. The references are also links to the respective element.
Reference syntax can also be used to @cite[cite] from a bibliography.

As the default form requires a supplement and numbering, the label must be
attached to a _referenceable element_. Referenceable elements include
@heading[headings], @figure[figures], @math.equation[equations], and
@footnote[footnotes]. To create a custom referenceable element like a
theorem, you can create a figure of a custom @figure.kind[`kind`] and write
a show rule for it. In the future, there might be a more direct way to
define a custom referenceable element.

If you just want to link to a labelled element and not get an automatic
textual reference, consider using the @link function instead.

A `{"page"}` reference produces a page reference to a label, displaying the
page number at its location. You can use the
@page.supplement[page's supplement] to modify the text before the page
number. Unlike a `{"normal"}` reference, the label can be attached to any
element as long as the corresponding @page.numbering[page's numbering] is
set.

= Example <example>
```example
#set page(numbering: "1")
#set heading(numbering: "1.")
#set math.equation(numbering: "(1)")

= Introduction <intro>
Recent developments in
typesetting software have
rekindled hope in previously
frustrated researchers. @distress
As shown in @results (see
#ref(<results>, form: "page")),
we ...

= Results <results>
We discuss our approach in
comparison with others.

== Performance <perf>
@slow demonstrates what slow
software looks like.
$ T(n) = O(2^n) $ <slow>

#bibliography("works.bib")
```

= Syntax <syntax>
This function also has dedicated syntax: A `{"normal"}` reference to a label
can be created by typing an `[@]` followed by the name of the label (e.g.
`[= Introduction <intro>]` can be referenced by typing `[@intro]`).

To customize the supplement, add content in square brackets after the
reference: `[@intro[Chapter]]`.

= Customization <customization>
When you only ever need to reference pages of a figure/table/heading/etc. in
a document, the default `form` field value can be changed to `{"page"}` with
a set rule. If you prefer a short "p." supplement over "page", the
@page.supplement field can be used for changing this:

```example
#set page(
  numbering: "1",
  supplement: "p.",
>>> margin: (bottom: 3em),
>>> footer-descent: 1.25em,
)
#set ref(form: "page")

#figure(
  stack(
    dir: ltr,
    spacing: 1em,
    circle(),
    square(),
  ),
  caption: [Shapes],
) <shapes>

#pagebreak()

See @shapes for examples
of different shapes.
```

If you write a show rule for references, you can access the referenced
element through the `element` field of the reference. The `element` may be
`{none}` even if it exists if Typst hasn't discovered it yet, so you always
need to handle that case in your code.

```example
#set heading(numbering: "1.")
#set math.equation(numbering: "(1)")

#show ref: it => {
  let eq = math.equation
  let el = it.element
  // Skip all other references.
  if el == none or el.func() != eq { return it }
  // Override equation references.
  link(el.location(), counter(eq).display(at: el.location()))
}

= Beginnings <beginning>
In @beginning we prove @pythagoras.
$ a^2 + b^2 = c^2 $ <pythagoras>
```
    #[elem(title = "Reference", Locatable, Tagged, Synthesize)]
    pub struct RefElem {

The target label that should be referenced.

Can be a label that is defined in the document or, if the
@ref.form[`form`] is set to `["normal"]`, an entry from the
@bibliography.
    #[required]
    pub target: Label,

A supplement for the reference.

If the @ref.form[`form`] is set to `{"normal"}`:
- For references to headings or figures, this is added before the
  referenced number.
- For citations, this can be used to add a page number.

If the @ref.form[`form`] is set to `{"page"}`, then this is added before
the page number of the label referenced.

If a function is specified, it is passed the referenced element and
should return content.

```example
#set heading(numbering: "1.")
#show ref.where(
  form: "normal"
): set ref(supplement: it => {
  if it.func() == heading {
    "Chapter"
  } else {
    "Thing"
  }
})

= Introduction <intro>
In @intro, we see how to turn
Sections into Chapters. And
in @intro[Part], it is done
manually.
```
    pub supplement: Smart<Option<Supplement>>,

The kind of reference to produce.

```example
#set page(numbering: "1")

Here <here> we are on
#ref(<here>, form: "page").
```
    #[default(RefForm::Normal)]
    pub form: RefForm,

A synthesized citation.
    #[synthesized]
    pub citation: Option<Packed<CiteElem>>,

The referenced element.
    #[synthesized]
    pub element: Option<Content>,

Realize as a linked, textual reference.
    pub fn realize(

Show a reference.
    fn realize_reference(

Turn a reference into a citation.
    fn to_citation(

Additional content for a reference.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum Supplement {

Tries to resolve the supplement into its content.
    pub fn resolve<T: IntoValue>(

The form of the reference.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum RefForm {

Produces a textual reference to a label.
    #[default]
    Normal,

Produces a page reference to a label.
    Page,

Marks an element as being able to be referenced. This is used to implement
the `@ref` element.
    pub trait Refable {

The supplement, if not overridden by the reference.
    fn supplement(&self) -> Content;

Returns the counter of this element.
    fn counter(&self) -> Counter;

Returns the numbering of this element.
    fn numbering(&self) -> Option<&Numbering>;


## model/strong.rs

Strongly emphasizes content by increasing the font weight.

Increases the current font weight by a given `delta`.

= Example <example>
```example
This is *strong.* \
This is #strong[too.] \

#show strong: set text(red)
And this is *evermore.*
```

= Syntax <syntax>
This function also has dedicated syntax: To strongly emphasize content,
simply enclose it in stars/asterisks (`*`). Note that this only works at
word boundaries. To strongly emphasize part of a word, you have to use the
function.
    #[elem(title = "Strong Emphasis", keywords = ["bold", "weight"], Locatable, Tagged)]
    pub struct StrongElem {

The delta to apply on the font weight.

```example
#set strong(delta: 0)
No *effect!*
```
    #[default(300)]
    pub delta: i64,

The content to strongly emphasize.
    #[required]
    pub body: Content,


## model/table.rs

A table of items.

Tables are used to arrange content in cells. Cells can contain arbitrary
content, including multiple paragraphs and are specified in row-major order.
For a hands-on explanation of all the ways you can use and customize tables
in Typst, check out the @guides:tables[Table Guide].

Because tables are just grids with different defaults for some cell
properties (notably `stroke` and `inset`), refer to the
@grid:track-size[grid documentation] for more information on how to size the
table tracks and specify the cell appearance properties.

If you are unsure whether you should be using a table or a grid, consider
whether the content you are arranging semantically belongs together as a set
of related data points or similar or whether you are just want to enhance
your presentation by arranging unrelated content in a grid. In the former
case, a table is the right choice, while in the latter case, a grid is more
appropriate. Furthermore, Assistive Technology (AT) like screen readers will
announce content in a `table` as tabular while a grid's content will be
announced no different than multiple content blocks in the document flow. AT
users will be able to navigate tables two-dimensionally by cell.

Note that, to override a particular cell's properties or apply show rules on
table cells, you can use the @table.cell element. See its documentation for
more information.

Although the `table` and the `grid` share most properties, set and show
rules on one of them do not affect the other. Locating most of your styling
in set and show rules is recommended, as it keeps the table's actual usages
clean and easy to read. It also allows you to easily change the appearance
of all tables in one place.

To give a table a caption and make it @ref[referenceable], put it into a
@figure[figure].

= Example <example>
The example below demonstrates some of the most common table options.

```example
#table(
  columns: (1fr, auto, auto),
  inset: 10pt,
  align: horizon,
  table.header(
    [], [*Volume*], [*Parameters*],
  ),
  image("cylinder.svg"),
  $ pi h (D^2 - d^2) / 4 $,
  [
    $h$: height \
    $D$: outer radius \
    $d$: inner radius
  ],
  image("tetrahedron.svg"),
  $ sqrt(2) / 12 a^3 $,
  [$a$: edge length]
)
```

Much like with grids, you can use @table.cell to customize the appearance
and the position of each cell.

```example
>>> #set page(width: auto)
>>> #set text(font: "IBM Plex Sans")
>>> #let gray = rgb("#565565")
>>>
#set table(
  stroke: none,
  gutter: 0.2em,
  fill: (x, y) =>
    if x == 0 or y == 0 { gray },
  inset: (right: 1.5em),
)

#show table.cell: it => {
  if it.x == 0 or it.y == 0 {
    set text(white)
    strong(it)
  } else if it.body == [] {
    // Replace empty cells with 'N/A'
    pad(..it.inset)[_N/A_]
  } else {
    it
  }
}

#let a = table.cell(
  fill: green.lighten(60%),
)[A]
#let b = table.cell(
  fill: aqua.lighten(60%),
)[B]

#table(
  columns: 4,
  [], [Exam 1], [Exam 2], [Exam 3],

  [John], [], a, [],
  [Mary], [], a, a,
  [Robert], b, a, b,
)
```

= Accessibility <accessibility>
Tables are challenging to consume for users of Assistive Technology (AT). To
make the life of AT users easier, we strongly recommend that you use
@table.header and @table.footer to mark the header and footer sections of
your table. This will allow AT to announce the column labels for each cell.

Because navigating a table by cell is more cumbersome than reading it
visually, you should consider making the core information in your table
available as text as well. You can do this by wrapping your table in a
@figure[figure] and using its caption to summarize the table's content.
    #[elem(scope, Locatable, Tagged, Synthesize, LocalName, Figurable)]
    pub struct TableElem {

The column sizes. See the @grid:track-size[grid documentation] for more
information on track sizing.
    pub columns: TrackSizings,

The row sizes. See the @grid:track-size[grid documentation] for more
information on track sizing.
    pub rows: TrackSizings,

The gaps between rows and columns. This is a shorthand for setting
`column-gutter` and `row-gutter` to the same value. See the
@grid.gutter[grid documentation] for more information on gutters.
    #[external]
    pub gutter: TrackSizings,

The gaps between columns. Takes precedence over `gutter`. See the
@grid.gutter[grid documentation] for more information on gutters.
    #[parse(
    let gutter = args.named("gutter")?;
    args.named("column-gutter")?.or_else(|| gutter.clone())
    )]
    pub column_gutter: TrackSizings,

The gaps between rows. Takes precedence over `gutter`. See the
@grid.gutter[grid documentation] for more information on gutters.
    #[parse(args.named("row-gutter")?.or_else(|| gutter.clone()))]
    pub row_gutter: TrackSizings,

How much to pad the cells' content.

To specify the same inset for all cells, use a single length for all
sides, or a dictionary of lengths for individual sides. See the
@box.inset[box's documentation] for more details.

To specify a varying inset for different cells, you can:
- use a single, uniform inset for all cells
- use an array of insets for each column
- use a function that maps a cell's X/Y position (both starting from
  zero) to its inset

See the @grid:styling[grid documentation] for more details.

```example
#table(
  columns: 2,
  inset: 10pt,
  [Hello],
  [World],
)

#table(
  columns: 2,
  inset: (x: 20pt, y: 10pt),
  [Hello],
  [World],
)
```
    #[fold]
    #[default(Celled::Value(Sides::splat(Some(Abs::pt(5.0).into()))))]
    pub inset: Celled<Sides<Option<Rel<Length>>>>,

How to align the cells' content.

If set to `{auto}`, the outer alignment is used.

You can specify the alignment in any of the following fashions:
- use a single alignment for all cells
- use an array of alignments corresponding to each column
- use a function that maps a cell's X/Y position (both starting from
  zero) to its alignment

See the @guides:tables:alignment[Table Guide] for details.

```example
#table(
  columns: 3,
  align: (left, center, right),
  [Hello], [Hello], [Hello],
  [A], [B], [C],
)
```
    pub align: Celled<Smart<Alignment>>,

How to fill the cells.

This can be:
- a single fill for all cells
- an array of fill corresponding to each column
- a function that maps a cell's position to its fill

Most notably, arrays and functions are useful for creating striped
tables. See the @guides:tables:fills[Table Guide] for more details.

```example
#table(
  fill: (x, _) =>
    if calc.odd(x) { luma(240) }
    else { white },
  align: (x, y) =>
    if y == 0 { center }
    else if x == 0 { left }
    else { right },
  columns: 4,
  [], [*Q1*], [*Q2*], [*Q3*],
  [Revenue:], [1000 €], [2000 €], [3000 €],
  [Expenses:], [500 €], [1000 €], [1500 €],
  [Profit:], [500 €], [1000 €], [1500 €],
)
```
    pub fill: Celled<Option<Paint>>,

How to @stroke[stroke] the cells.

Strokes can be disabled by setting this to `{none}`.

If it is necessary to place lines which can cross spacing between cells
produced by the @table.gutter[`gutter`] option, or to override the
stroke between multiple specific cells, consider specifying one or more
of @table.hline and @table.vline alongside your table cells.

To specify the same stroke for all cells, use a single @stroke[stroke]
for all sides, or a dictionary of @stroke[strokes] for individual sides.
See the @rect.stroke[rectangle's documentation] for more details.

To specify varying strokes for different cells, you can:
- use a single stroke for all cells
- use an array of strokes corresponding to each column
- use a function that maps a cell's position to its stroke

See the @guides:tables:strokes[Table Guide] for more details.
    #[fold]
    #[default(Celled::Value(Sides::splat(Some(Some(Arc::new(Stroke::default()))))))]
    pub stroke: Celled<Sides<Option<Option<Arc<Stroke>>>>>,

A summary of the purpose and structure of complex tables.

See the @crate::pdf::accessibility::table_summary function for more
information.
    #[internal]
    #[parse(None)]
    pub summary: Option<EcoString>,

The contents of the table cells, plus any extra table lines specified
with the @table.hline and @table.vline elements.
    #[variadic]
    pub children: Vec<TableChild>,

    #[scope]
    #[elem]
    #[elem]
    #[elem]
    #[elem]
    #[elem]
Any child of a table element.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum TableChild {

A table item, which is the basic unit of table specification.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum TableItem {

A repeatable table header.

You should wrap your tables' heading rows in this function even if you do
not plan to wrap your table across pages because Typst uses this function to
attach accessibility metadata to tables and ensure
@guides:accessibility:basics[Universal Access] to your document.

You can use the `repeat` parameter to control whether your table's header
will be repeated across pages.

Currently, this function is unsuitable for creating a header column or
single header cells. Either use regular cells, or, if you are exporting a
PDF, you can also use the @pdf.header-cell function to mark a cell as a
header cell. Likewise, you can use @pdf.data-cell to mark cells in this
function as data cells. Note that these functions are not final and thus
only available when you enable the `a11y-extras` feature (see the
@pdf[PDF module documentation] for details).

```example
#set page(height: 11.5em)
#set table(
  fill: (x, y) =>
    if x == 0 or y == 0 {
      gray.lighten(40%)
    },
  align: right,
)

#show table.cell.where(x: 0): strong
#show table.cell.where(y: 0): strong

#table(
  columns: 4,
  table.header(
    [], [Blue chip],
    [Fresh IPO], [Penny st'k],
  ),
  table.cell(
    rowspan: 6,
    align: horizon,
    rotate(-90deg, reflow: true)[
      *USD / day*
    ],
  ),
  [0.20], [104], [5],
  [3.17], [108], [4],
  [1.59], [84],  [1],
  [0.26], [98],  [15],
  [0.01], [195], [4],
  [7.34], [57],  [2],
)
```
    #[elem(name = "header", title = "Table Header")]
    pub struct TableHeader {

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
    pub children: Vec<TableItem>,

A repeatable table footer.

Just like the @table.header element, the footer can repeat itself on every
page of the table. This is useful for improving legibility by adding the
column labels in both the header and footer of a large table, totals, or
other information that should be visible on every page.

No other table cells may be placed after the footer.
    #[elem(name = "footer", title = "Table Footer")]
    pub struct TableFooter {

Whether this footer should be repeated across pages.
    #[default(true)]
    pub repeat: bool,

The cells and lines within the footer.
    #[variadic]
    pub children: Vec<TableItem>,

A horizontal line in the table.

Overrides any per-cell stroke, including stroke specified through the
table's `stroke` field. Can cross spacing between cells created through the
table's @table.column-gutter[`column-gutter`] option.

Use this function instead of the table's `stroke` field if you want to
manually place a horizontal line at a specific position in a single table.
Consider using @table.stroke[table's `stroke`] field or
@table.cell.stroke[`table.cell`'s `stroke`] field instead if the line you
want to place is part of all your tables' designs.

```example
#set table.hline(stroke: .6pt)

#table(
  stroke: none,
  columns: (auto, 1fr),
  [09:00], [Badge pick up],
  [09:45], [Opening Keynote],
  [10:30], [Talk: Typst's Future],
  [11:15], [Session: Good PRs],
  table.hline(start: 1),
  [Noon], [_Lunch break_],
  table.hline(start: 1),
  [14:00], [Talk: Tracked Layout],
  [15:00], [Talk: Automations],
  [16:00], [Workshop: Tables],
  table.hline(),
  [19:00], [Day 1 Attendee Mixer],
)
```
    #[elem(name = "hline", title = "Table Horizontal Line")]
    pub struct TableHLine {

The row above which the horizontal line is placed (zero-indexed).
Functions identically to the `y` field in @grid.hline.y[`grid.hline`].
    pub y: Smart<usize>,

The column at which the horizontal line starts (zero-indexed,
inclusive).
    pub start: usize,

The column before which the horizontal line ends (zero-indexed,
exclusive).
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

A vertical line in the table. See the docs for @grid.vline for more
information regarding how to use this element's fields.

Overrides any per-cell stroke, including stroke specified through the
table's `stroke` field. Can cross spacing between cells created through the
table's @table.row-gutter[`row-gutter`] option.

Similar to @table.hline, use this function if you want to manually place a
vertical line at a specific position in a single table and use the
@table.stroke[table's `stroke`] field or
@table.cell.stroke[`table.cell`'s `stroke`] field instead if the line you
want to place is part of all your tables' designs.
    #[elem(name = "vline", title = "Table Vertical Line")]
    pub struct TableVLine {

The column before which the vertical line is placed (zero-indexed).
Functions identically to the `x` field in @grid.vline.
    pub x: Smart<usize>,

The row at which the vertical line starts (zero-indexed, inclusive).
    pub start: usize,

The row on top of which the vertical line ends (zero-indexed,
exclusive).
    pub end: Option<NonZeroUsize>,

The line's stroke.

Specifying `{none}` removes any lines previously placed across this
line's range, including vlines or per-cell stroke below it.
    #[fold]
    #[default(Some(Arc::new(Stroke::default())))]
    pub stroke: Option<Arc<Stroke>>,

The position at which the line is placed, given its column (`x`) -
either `{start}` to draw before it or `{end}` to draw after it.

The values `{left}` and `{right}` are also accepted, but discouraged as
they cause your table to be inconsistent between left-to-right and
right-to-left documents.

This setting is only relevant when column gutter is enabled (and
shouldn't be used otherwise - prefer just increasing the `x` field by
one instead), since then the position after a column becomes different
from the position before the next column due to the spacing between
both.
    #[default(OuterHAlignment::Start)]
    pub position: OuterHAlignment,

A cell in the table. Use this to position a cell manually or to apply
styling. To do the latter, you can either use the function to override the
properties for a particular cell, or use it in show rules to apply certain
styles to multiple cells at once.

Perhaps the most important use case of `{table.cell}` is to make a cell span
multiple columns and/or rows with the `colspan` and `rowspan` fields.

```example
>>> #set page(width: auto)
#show table.cell.where(y: 0): strong
#set table(
  stroke: (x, y) => if y == 0 {
    (bottom: 0.7pt + black)
  },
  align: (x, y) => (
    if x > 0 { center }
    else { left }
  )
)

#table(
  columns: 3,
  table.header(
    [Substance],
    [Subcritical °C],
    [Supercritical °C],
  ),
  [Hydrochloric Acid],
  [12.0], [92.1],
  [Sodium Myreth Sulfate],
  [16.6], [104],
  [Potassium Hydroxide],
  table.cell(colspan: 2)[24.7],
)
```

For example, you can override the fill, alignment or inset for a single
cell:

```example
>>> #set page(width: auto)
// You can also import those.
#import table: cell, header

#table(
  columns: 2,
  align: center,
  header(
    [*Trip progress*],
    [*Itinerary*],
  ),
  cell(
    align: right,
    fill: fuchsia.lighten(80%),
    [🚗],
  ),
  [Get in, folks!],
  [🚗], [Eat curbside hotdog],
  cell(align: left)[🌴🚗],
  cell(
    inset: 0.06em,
    text(1.62em)[🏝️🌅🌊],
  ),
)
```

You may also apply a show rule on `table.cell` to style all cells at once.
Combined with selectors, this allows you to apply styles based on a cell's
position:

```example
#show table.cell.where(x: 0): strong

#table(
  columns: 3,
  gutter: 3pt,
  [Name], [Age], [Strength],
  [Hannes], [36], [Grace],
  [Irma], [50], [Resourcefulness],
  [Vikram], [49], [Perseverance],
)
```
    #[elem(name = "cell", title = "Table Cell")]
    pub struct TableCell {

The cell's body.
    #[required]
    pub body: Content,

The cell's column (zero-indexed). Functions identically to the `x` field
in @grid.cell.
    pub x: Smart<usize>,

The cell's row (zero-indexed). Functions identically to the `y` field in
@grid.cell.
    pub y: Smart<usize>,

The amount of columns spanned by this cell.
    #[default(NonZeroUsize::ONE)]
    pub colspan: NonZeroUsize,

The amount of rows spanned by this cell.
    #[default(NonZeroUsize::ONE)]
    pub rowspan: NonZeroUsize,

The cell's @table.inset[inset] override.
    pub inset: Smart<Sides<Option<Rel<Length>>>>,

The cell's @table.align[alignment] override.
    pub align: Smart<Alignment>,

The cell's @table.fill[fill] override.
    pub fill: Smart<Option<Paint>>,

The cell's @table.stroke[stroke] override.
    #[fold]
    pub stroke: Sides<Option<Option<Arc<Stroke>>>>,

Whether rows spanned by this cell can be placed in different pages. When
equal to `{auto}`, a cell spanning only fixed-size rows is unbreakable,
while a cell spanning at least one `{auto}`-sized row is breakable.
    pub breakable: Smart<bool>,


## model/terms.rs

A list of terms and their descriptions.

Displays a sequence of terms and their descriptions vertically. When the
descriptions span over multiple lines, they use hanging indent to
communicate the visual hierarchy.

= Example <example>
```example
/ Ligature: A merged glyph.
/ Kerning: A spacing adjustment
  between two adjacent letters.
```

= Syntax <syntax>
This function also has dedicated syntax: Starting a line with a slash,
followed by a term, a colon and a description creates a term list item.
    #[elem(scope, title = "Term List", Locatable, Tagged)]
    pub struct TermsElem {

Defines the default @terms.spacing[spacing] of the term list. If it is
`{false}`, the items are spaced apart with
@par.spacing[paragraph spacing]. If it is `{true}`, they use
@par.leading[paragraph leading] instead. This makes the list more
compact, which can look better if the items are short.

In markup mode, the value of this parameter is determined based on
whether items are separated with a blank line. If items directly follow
each other, this is set to `{true}`; if items are separated by a blank
line, this is set to `{false}`. The markup-defined tightness cannot be
overridden with set rules.

```example
/ Fact: If a term list has a lot
  of text, and maybe other inline
  content, it should not be tight
  anymore.

/ Tip: To make it wide, simply
  insert a blank line between the
  items.
```
    #[default(true)]
    pub tight: bool,

The separator between the item and the description.

If you want to just separate them with a certain amount of space, use
`{h(2cm, weak: true)}` as the separator and replace `{2cm}` with your
desired amount of space.

```example
#set terms(separator: [: ])

/ Colon: A nice separator symbol.
```
    #[default(HElem::new(Em::new(0.6).into()).with_weak(true).pack())]
    pub separator: Content,

The indentation of each item.
    pub indent: Length,

The hanging indent of the description.

This is in addition to the whole item's `indent`.

```example
#set terms(hanging-indent: 0pt)
/ Term: This term list does not
  make use of hanging indents.
```
    #[default(Em::new(2.0).into())]
    pub hanging_indent: Length,

The spacing between the items of the term list.

If set to `{auto}`, uses paragraph @par.leading[`leading`] for tight
term lists and paragraph @par.spacing[`spacing`] for wide (non-tight)
term lists.
    pub spacing: Smart<Length>,

The term list's children.

When using the term list syntax, adjacent items are automatically
collected into term lists, even through constructs like for loops.

```example
#for (year, product) in (
  "1978": "TeX",
  "1984": "LaTeX",
  "2019": "Typst",
) [/ #product: Born in #year.]
```
    #[variadic]
    #[parse(
    for item in args.items.iter() {
    if item.name.is_none() && Array::castable(&item.value.v) {
    engine.sink.warn(warning!(
    item.value.span,
    "implicit conversion from array to `terms.item` is deprecated";
    hint: "use `terms.item(term, description)` instead";
    hint: "this conversion was never documented and is being phased out";
    ));
    }
    }
    args.all()?
    )]
    pub children: Vec<Packed<TermItem>>,

Whether we are currently within a term list.
    #[internal]
    #[ghost]
    pub within: bool,

    #[scope]
    #[elem]
A term list item.
    #[elem(name = "item", title = "Term List Item", Tagged)]
    pub struct TermItem {

The term described by the list item.
    #[required]
    pub term: Content,

The description of the term.
    #[required]
    pub description: Content,


## model/title.rs

A document title.

This should be used to display the main title of the whole document and
should occur only once per document. In contrast, level 1 @heading[headings]
are intended to be used for the top-level sections of the document.

Note that additional frontmatter (like an author list) that should appear
together with the title does not belong in its body.

In HTML export, this shows as a `h1` element while level 1 headings show as
`h2` elements.

= Example <example>
```example
#set document(
  title: [Interstellar Mail Delivery]
)

#title()

= Introduction
In recent years, ...
```
    #[elem(Locatable, Tagged, ShowSet)]
    pub struct TitleElem {

The content of the title.

When omitted (or `{auto}`), this will default to @document.title. In
this case, a document title must have been previously set with
`{set document(title: [..])}`.

```example
#set document(title: [Course ABC, Homework 1])
#title[Homework 1]

...
```
    #[positional]
    pub body: Smart<Content>,

