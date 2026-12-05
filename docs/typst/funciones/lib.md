# Referencia: lib

## lib.rs

The environment in which typesetting occurs.

All loading functions (`main`, `source`, `file`, `font`) should perform
internal caching so that they are relatively cheap on repeated invocations
with the same argument. [`Source`], [`Bytes`], and [`Font`] are
all reference-counted and thus cheap to clone.

The compiler doesn't do the caching itself because the world has much more
information on when something can change. For example, fonts typically don't
change and can thus even be cached across multiple compilations (for
long-running applications like `typst watch`). Source files on the other
hand can change and should thus be cleared after each compilation. Advanced
clients like language servers can also retain the source files and
[edit](Source::edit) them in-place to benefit from better incremental
performance.
    #[comemo::track]
    pub trait World: Send + Sync {

The standard library.

Can be created through `Library::build()`.
    fn library(&self) -> &LazyHash<Library>;

Metadata about all known fonts.
    fn book(&self) -> &LazyHash<FontBook>;

Get the file id of the main source file.
    fn main(&self) -> FileId;

Try to access the specified file location as a source file.
    fn source(&self, id: FileId) -> FileResult<Source>;

Try to access the specified file.

For file locations for which [`source`](Self::source) succeeds, this
should also succeed. The [`Bytes`] can be cheaply created as a view into
an existing [`Source`] through [`Bytes::from_string`].
    fn file(&self, id: FileId) -> FileResult<Bytes>;

Try to access the font with the given index in the font book.

Note that the index is not guaranteed to be in bounds of the font book
returned by this world's `book()` function. This is the case because
this function may be invoked with indices from an outdated or different
font book during incremental compilation validation.
    fn font(&self, index: usize) -> Option<Font>;

Get the current date.

If no offset is specified, the local date should be chosen. Otherwise,
the UTC date should be chosen with the corresponding offset.

If this function returns `None`, Typst's `datetime` function will
return an error.
    fn today(&self, offset: Option<Duration>) -> Option<Datetime>;

Helper methods on [`World`] implementations.
    pub trait WorldExt {

Get the byte range for a span.

Returns `None` if the `Span` does not point into any file.
    fn range(&self, span: impl Into<DiagSpan>) -> Option<Range<usize>>;

Definition of Typst's standard library.

To create and configure the standard library, use the `LibraryExt` trait
and call
- `Library::default()` for a standard configuration
- `Library::builder().build()` if you want to customize the library
    #[derive(Debug, Clone, Hash)]
    #[non_exhaustive]
    pub struct Library {

Defines implementation of various Typst compiler routines as a table of
function pointers.
    pub routines: &'static Routines,

The module that contains the definitions that are available everywhere.
    pub global: Module,

The module that contains the definitions available in math mode.
    pub math: Module,

The default style properties (for page size, font selection, and
everything else configurable via set and show rules).
    pub styles: Styles,

The built-in show rules.
    pub rules: NativeRuleMap,

The standard library as a value. Used to provide the `std` module.
    pub std: Binding,

In-development features that were enabled.
    pub features: Features,

Configurable builder for the standard library.

Constructed via the `LibraryExt` trait.
    #[derive(Debug, Clone)]
    pub struct LibraryBuilder {

Creates a new builder.
    #[doc(hidden)]
    pub fn from_routines(routines: &'static Routines) -> Self {

Configure the inputs visible through `sys.inputs`.
    pub fn with_inputs(mut self, inputs: Dict) -> Self {

Configure in-development features that should be enabled.

No guarantees whatsover!
    pub fn with_features(mut self, features: Features) -> Self {

Consumes the builder and returns a `Library`.
    pub fn build(self) -> Library {

A selection of in-development features that should be enabled.

Can be collected from an iterator of [`Feature`]s.
    #[derive(Debug, Default, Clone, Hash)]
    pub struct Features(SmallBitSet);

Creates an instance where all features are enabled.
    pub fn all() -> Self {

Creates an instance where no features are enabled.
    pub fn none() -> Self {

Check whether the given feature is enabled.
    pub fn is_enabled(&self, feature: Feature) -> bool {

An in-development feature that should be enabled.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    #[non_exhaustive]
    pub enum Feature {

Iterates over all available features.
    pub fn all() -> impl Iterator<Item = Self> {

A group of related standard library definitions.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Serialize, Deserialize)]
    #[serde(rename_all = "kebab-case")]
    pub enum Category {

The kebab-case name of the category.
    pub fn name(&self) -> &'static str {

Construct the module with global definitions.
    fn global(

Defines scoped values that are globally available, too.
    fn prelude(global: &mut Scope) {

