# Referencia: diag

## diag.rs

Early-return with an error for common result types used in Typst. If you
need to interact with the produced errors more, consider using `error!` or
`warning!` instead.

The main usage is `bail!(span, "message with {}", "formatting")`, which will
early-return an error for a [`SourceResult`]. If you leave out the span, it
will return an error for a [`StrResult`] or [`HintedStrResult`] instead.

You can also add hints by separating the initial message with a semicolon
and writing `hint: "..."`, see the example.

```ignore
bail!("returning a {} error with no span", "formatted"); // StrResult (no span)
bail!(span, "returning a {} error", "formatted"); // SourceResult (has a span)
bail!(
    span, "returning a {} error", "formatted";
    hint: "with multiple hints";
    hint[hint_span]: "hints can have custom spans and {}", "formatting";
); // SourceResult
```
    #[macro_export]
    #[doc(hidden)]
    #[clippy::format_args]
    // See the comment below for why this is `__bail` and not `bail`.

Construct an [`EcoString`], [`HintedString`] or [`SourceDiagnostic`] with
severity `Error`.

If you just want to quickly return an error, consider the `bail!` macro.
If you want to create a warning, use the `warning!` macro.

You can also add hints by separating the initial message with a semicolon
and writing `hint: "..."`, see the example.

```ignore
error!("a {} error with no span", "formatted"); // EcoString, same as `eco_format!`
error!(span, "an error with a {} message", "formatted"); // SourceDiagnostic
error!(
    span, "an error with a {} message", "formatted";
    hint: "with multiple hints";
    hint[hint_span]: "hints can have custom spans and {}", "formatting";
); // SourceDiagnostic
```
    #[macro_export]
    #[doc(hidden)]
    #[clippy::format_args]
    // See the comment below for why this is `__error` and not `error`.

Construct a [`SourceDiagnostic`] with severity `Warning`. To use the warning
you will need to add it to a sink, likely inside the [`Engine`], e.g.
`engine.sink.warn(warning!(...))`.

If you want to return early or construct an error, consider the `bail!` or
`error!` macros instead.

You can also add hints by separating the initial message with a semicolon
and writing `hint: "..."`, see the example.

```ignore
warning!(span, "warning with a {} message", "formatted");
warning!(
    span, "warning with a {} message", "formatted";
    hint: "with multiple hints";
    hint[hint_span]: "hints can have custom spans and {}", "formatting";
);
```
    #[macro_export]
    #[doc(hidden)]
    #[clippy::format_args]
    // See the comment below for why this is `__warning` and not `warning`.

A result that can carry multiple source errors. The recommended way to
create an error for this type is with the `bail!` macro.
    pub type SourceResult<T> = Result<T, EcoVec<SourceDiagnostic>>;

Collects an iterator of [`SourceResult`]s into a result containg a collection
or the accumulated errors.

Unlike normal `FromIterator` for `Result`, this will combine all the errors.
This is possible because a [`SourceResult`] can hold multiple errors.
    pub trait CollectCombinedResult {

A variation of [`CollectCombinedResult`] for parallel rayon iterators.

Needs to be a separate trait because we can't have two blanket impls.
    pub trait ParallelCollectCombinedResult {

An output alongside warnings generated while producing it.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct Warned<T> {

The produced output.
    pub output: T,

Warnings generated while producing the output.
    pub warnings: EcoVec<SourceDiagnostic>,

Maps the output, keeping the same warnings.
    pub fn map<R, F: FnOnce(T) -> R>(self, f: F) -> Warned<R> {

An error or warning in a source or text file. The recommended way to create
one is with the `error!` or `warning!` macros.

The contained spans will only be detached if any of the input source files
were detached.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct SourceDiagnostic {

Whether the diagnostic is an error or a warning.
    pub severity: Severity,

The span of a relevant node in a Typst source file or the relevant byte
range of an external file.
    pub span: DiagSpan,

A diagnostic message describing the problem.
    pub message: EcoString,

The trace of function calls leading to the problem.
    pub trace: EcoVec<Spanned<Tracepoint>>,

Additional hints to the user.

- When the span is `None`, these are generic hints. The CLI renders them
  as a list at the bottom, each prefixed with `hint: `.

- When a span is given, the hint is related to a secondary piece of code
  and will be annotated at that code.
    pub hints: EcoVec<Spanned<EcoString, DiagSpan>>,

The severity of a [`SourceDiagnostic`].
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Severity {

A fatal error.
    Error,

A non-fatal warning.
    Warning,

Create a new, bare error.
    pub fn error(span: impl Into<DiagSpan>, message: impl Into<EcoString>) -> Self {

Create a new, bare warning.
    pub fn warning(span: impl Into<DiagSpan>, message: impl Into<EcoString>) -> Self {

Adds a single hint to the diagnostic.
    pub fn hint(&mut self, hint: impl Into<EcoString>) {

Adds a single hint specific to a source code location to the diagnostic.
    pub fn spanned_hint(

Adds a single hint to the diagnostic.
    pub fn with_hint(mut self, hint: impl Into<EcoString>) -> Self {

Adds a single hint specific to a source code location to the diagnostic.
    pub fn with_spanned_hint(

Adds multiple user-facing hints to the diagnostic.
    pub fn with_hints(mut self, hints: impl IntoIterator<Item = EcoString>) -> Self {

Adds a single tracepoint to the diagnostic.
    pub fn with_tracepoint(mut self, tracepoint: Tracepoint, span: Span) -> Self {

Destination for a warning message.
    pub trait WarningSink {

Emits the message as a warning.
    fn emit(&mut self, message: HintedString);

A part of a diagnostic's [trace](SourceDiagnostic::trace).
    #[derive(Debug, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub enum Tracepoint {

A function call.
    Call(Option<EcoString>),

A show rule application.
    Show(EcoString),

A module import.
    Import(EcoString),

A module include.
    Include(EcoString),

Enrich a [`SourceResult`] with a tracepoint.
    pub trait Trace<T> {

Add the tracepoint to all errors that lie outside the `span`.
    fn trace<F>(self, world: Tracked<dyn World + '_>, make_point: F, span: Span) -> Self

A result type with a string error message. The recommended way to create an
error for this type is with the [`bail!`] macro.
    pub type StrResult<T> = Result<T, EcoString>;

Convert a [`StrResult`] or [`HintedStrResult`] to a [`SourceResult`] by
adding span information.
    pub trait At<T> {

Add the span information.
    fn at(self, span: Span) -> SourceResult<T>;

A result type with a string error message and hints. The recommended way to
create an error for this type is with the `bail!` macro.
    pub type HintedStrResult<T> = Result<T, HintedString>;

A string message with hints. The recommended way to create one is with the
`error!` macro.

This is internally represented by a vector of strings.
- The first element of the vector contains the message.
- The remaining elements are the hints.
- This is done to reduce the size of a HintedString.
- The vector is guaranteed to not be empty.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct HintedString(EcoVec<EcoString>);

Creates a new hinted string with the given message.
    pub fn new(message: EcoString) -> Self {

A diagnostic message describing the problem.
    pub fn message(&self) -> &EcoString {

Additional hints to the user, indicating how this error could be avoided
or worked around.
    pub fn hints(&self) -> &[EcoString] {

Adds a single hint to the hinted string.
    pub fn hint(&mut self, hint: impl Into<EcoString>) {

Adds a single hint to the hinted string.
    pub fn with_hint(mut self, hint: impl Into<EcoString>) -> Self {

Adds user-facing hints to the hinted string.
    pub fn with_hints(mut self, hints: impl IntoIterator<Item = EcoString>) -> Self {

Enrich a [`StrResult`] or [`HintedStrResult`] with a hint.
    pub trait Hint<T> {

Add the hint.
    fn hint(self, hint: impl Into<EcoString>) -> HintedStrResult<T>;

A result type with a file-related error.
    pub type FileResult<T> = Result<T, FileError>;

An error that occurred while trying to load a file.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub enum FileError {

A file was not found at this path.
    NotFound(PathBuf),

A file could not be accessed.
    AccessDenied,

A directory was found, but a file was expected.
    IsDirectory,

The file is not a Typst source file, but should have been.
    NotSource,

The file was not valid UTF-8, but should have been.
    InvalidUtf8,

A virtual Typst path could not be realized into a real path on the
current platform.
    Realize(RealizeError),

The package the file is part of could not be loaded.
    Package(PackageError),

Another error.

The optional string can give more details, if available.
    Other(Option<EcoString>),

Create a file error from an I/O error.
    pub fn from_io(err: io::Error, path: &Path) -> Self {

A result type with a package-related error.
    pub type PackageResult<T> = Result<T, PackageError>;

An error that occurred while trying to load a package.

Some variants have an optional string can give more details, if available.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub enum PackageError {

The specified package does not exist.
    NotFound(PackageSpec),

The specified package was found, but the version does not exist.
    VersionNotFound(PackageSpec, PackageVersion),

Failed to retrieve the package through the network.
    NetworkFailed(Option<EcoString>),

The package archive was malformed.
    MalformedArchive(Option<EcoString>),

Another error.
    Other(Option<EcoString>),

A result type with a data-loading-related error.
    pub type LoadResult<T> = Result<T, LoadError>;

A call site independent error that occurred during data loading. This avoids
polluting the memoization with [`Span`]s and [`FileId`]s from source files.
Can be turned into a [`SourceDiagnostic`] using the [`LoadedWithin::within`]
method available on [`LoadResult`].

[`FileId`]: typst_syntax::FileId
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct LoadError {

The position in the file at which the error occurred, or `None` for
binary sources.
    text_pos: Option<ReportTextPos>,

Must contain a message formatted like this: `"failed to do thing (cause)"`.
    message: EcoString,

Creates a new error from a position in a text file, a base message (e.g.
`failed to parse JSON`) and a concrete error (e.g. `invalid number`)
    pub fn text(

Creates a new error from a base message (e.g. `failed to parse PDF`) and
a concrete error (e.g. `invalid number`). For use with binary sources,
which do not have useful position information.
    pub fn binary(

Convert a [`LoadError`] or compatible [`Result`] to a [`SourceDiagnostic`]
or [`SourceResult`] by adding the [`Loaded`] context.
    pub trait LoadedWithin {

The enriched type that has the context factored in.
    type Output;

Report an error, possibly in an external file.
    fn within(self, loaded: &Loaded) -> Self::Output;

Report an error, possibly in an external file. This will delegate to
[`load_err_in_binary`] if the data isn't valid UTF-8.
    fn load_err_in_text(

Report an error (possibly from an external file) that isn't valid UTF-8.
    fn load_err_in_binary(

A position in a text document at which an error was reported.
    #[derive(Debug, Default, Clone, Eq, PartialEq, Hash)]
    pub enum ReportTextPos {

Contains a range, and a line/column pair.
    Full(std::ops::Range<u32>, LineCol),

Contains a range.
    Range(std::ops::Range<u32>),

Contains a line/column pair.
    LineCol(LineCol),

Creates a position from a pre-existing range and line-column pair.
    pub fn full(range: std::ops::Range<usize>, pair: LineCol) -> Self {

Tries to determine the byte range for this position.
    fn range(&self, lines: &Lines<String>) -> Option<std::ops::Range<usize>> {

Tries to determine the line/column for this position.
    fn line_col(&self, lines: &Lines<String>) -> Option<LineCol> {

Either gets the line/column pair, or tries to compute it from possibly
invalid UTF-8 data.
    fn try_line_col(&self, bytes: &[u8]) -> Option<LineCol> {

A line/column pair.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct LineCol {

The 0-based line.
    line: u32,

The 0-based column.
    col: u32,

Constructs the line/column pair from 0-based indices.
    pub fn zero_based(line: usize, col: usize) -> Self {

Constructs the line/column pair from 1-based numbers.
    pub fn one_based(line: usize, col: usize) -> Self {

Try to compute a line/column pair from possibly invalid UTF-8 data.
    pub fn try_from_byte_pos(pos: usize, bytes: &[u8]) -> Option<Self> {

Returns the 0-based line/column indices.
    pub fn indices(&self) -> (usize, usize) {

Returns the 1-based line/column numbers.
    pub fn numbers(&self) -> (usize, usize) {

Format a user-facing error message for an XML-like file format.
    pub fn format_xml_like_error(format: &str, error: roxmltree::Error) -> LoadError {

Asserts a condition, generating an internal compiler error with the provided
message on failure.
    #[track_caller]
    pub fn assert_internal(cond: bool, msg: &str) -> HintedStrResult<()> {

Generates an internal compiler error with the provided message.
    #[track_caller]
    pub fn panic_internal(msg: &str) -> HintedStrResult<()> {

Adds a method analogous to [`Option::expect`] that raises an internal
compiler error instead of panicking.
    pub trait ExpectInternal<T> {

Extracts the value, producing an internal error if `self` is `None`.
    fn expect_internal(self, msg: &str) -> HintedStrResult<T>;

The shared internal implementation of [`assert_internal`],
[`panic_internal`] and [`ExpectInternal::expect_internal`].
    #[track_caller]
    fn internal_error(msg: &str) -> HintedString {

