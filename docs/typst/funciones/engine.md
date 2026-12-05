# Referencia: engine

## engine.rs

Holds all data needed during compilation.
    pub struct Engine<'a> {

The compilation environment.
    pub world: Tracked<'a, dyn World + 'a>,

Definition of Typst's standard library.

Can be accessed via `world.library()`, but we fetch it once upfront
because it's accessed so frequently and we want to avoid the overhead of
the tracked call.
    pub library: &'a LazyHash<Library>,

Provides access to information about the document.
    pub introspector: Protected<Tracked<'a, dyn Introspector + 'a>>,

May hold a span that is currently under inspection.
    pub traced: Tracked<'a, Traced>,

A pure sink for warnings, delayed errors, and spans under inspection.
    pub sink: TrackedMut<'a, Sink>,

The route the engine took during compilation. This is used to detect
cyclic imports and excessive nesting.
    pub route: Route<'a>,

Handles a result without immediately terminating execution. Instead, it
produces a delayed error that is only promoted to a fatal one if it
remains by the end of the introspection loop.
    pub fn delay<T: Default>(&mut self, result: SourceResult<T>) -> T {

Runs tasks on the engine in parallel.
    pub fn parallelize<P, I, T, U, F>(

Performs an introspection on the introspector and returns its result.

As a side effect, the introspection is stored in the sink. If the
document does not converge, the recorded introspections are used to
determine the cause of non-convergence.
    pub fn introspect<I>(&mut self, introspection: I) -> I::Output

May hold a span that is currently under inspection.
    #[derive(Default)]
    pub struct Traced(Option<Span>);

Wraps a to-be-traced `Span`.

Call `Traced::default()` to trace nothing.
    pub fn new(traced: Span) -> Self {

Returns the traced span _if_ it is part of the given source file or
`None` otherwise.

We hide the span if it isn't in the given file so that only results for
the file with the traced span are invalidated.
    pub fn get(&self, id: FileId) -> Option<Span> {

A push-only sink for recorded introspections, delayed errors, warnings, and
traced values.

All tracked methods of this type are of the form `(&mut self, ..) -> ()`, so
in principle they do not need validation (though that optimization is not
yet implemented in comemo).
    #[derive(Default, Clone)]
    pub struct Sink {

Introspections that were performed during compilation.
    introspections: EcoVec<Introspection>,

Delayed errors: Those are errors that we can ignore until the last
iteration. For instance, show rules may throw during earlier iterations
because the introspector is not yet ready. We first ignore that and
proceed with empty content and only if the error remains by the end
of the last iteration, we promote it.
    delayed: EcoVec<SourceDiagnostic>,

Warnings emitted during iteration.
    warnings: EcoVec<SourceDiagnostic>,

Hashes of all warning's spans and messages for warning deduplication.
    warnings_set: FxHashSet<u128>,

A sequence of traced values for a span.
    values: EcoVec<(Value, Option<Styles>)>,

The maximum number of traced values.
    pub const MAX_VALUES: usize = 10;

Create a new empty sink.
    pub fn new() -> Self {

Get the introspections.
    pub fn introspections(&self) -> &[Introspection] {

Get the stored delayed errors.
    pub fn delayed(&mut self) -> EcoVec<SourceDiagnostic> {

Get the stored warnings.
    pub fn warnings(self) -> EcoVec<SourceDiagnostic> {

Get the values for the traced span.
    pub fn values(self) -> EcoVec<(Value, Option<Styles>)> {

Extend from another sink.
    pub fn extend_from_sink(&mut self, other: Sink) {

Trace an introspection.
    pub fn introspection(&mut self, introspection: Introspection) {

Add a delayed error.
    pub fn delayed_error(&mut self, error: SourceDiagnostic) {

Add multiple delayed errors.
    pub fn delayed_errors(&mut self, errors: EcoVec<SourceDiagnostic>) {

Add a warning.
    pub fn warn(&mut self, warning: SourceDiagnostic) {

Trace a value and optionally styles for the traced span.
    pub fn value(&mut self, value: Value, styles: Option<Styles>) {

Extend from parts of another sink.
    fn extend(

The route the engine took during compilation. This is used to detect
cyclic imports and excessive nesting.
    pub struct Route<'a> {

The parent route segment, if present.

This is used when an engine is created from another engine.
    // We need to override the constraint's lifetime here so that `Tracked` is

This is set if this route segment was inserted through the start of a
module evaluation.
    id: Option<FileId>,

This is set whenever we enter a function, nested layout, or are applying
a show rule. The length of this segment plus the lengths of all `outer`
route segments make up the length of the route. If the length of the
route exceeds `MAX_DEPTH`, then we throw a "maximum ... depth exceeded"
error.
    len: usize,

The upper bound we've established for the parent chain length.

We don't know the exact length (that would defeat the whole purpose
because it would prevent cache reuse of some computation at different,
non-exceeding depths).
    upper: AtomicUsize,

Create a new, empty route.
    pub fn root() -> Self {

Extend the route with another segment with a default length of 1.
    pub fn extend(outer: Tracked<'a, Self>) -> Self {

Attach a file id to the route segment.
    pub fn with_id(self, id: FileId) -> Self {

Set the length of the route segment to zero.
    pub fn unnested(self) -> Self {

Start tracking this route.

In comparison to [`Track::track`], this method skips this chain link
if it does not contribute anything.
    pub fn track(&self) -> Tracked<'_, Self> {

Increase the nesting depth for this route segment.
    pub fn increase(&mut self) {

Decrease the nesting depth for this route segment.
    pub fn decrease(&mut self) {

The maximum nesting depths. They are different so that even if show rule and
call checks are interleaved, for show rule problems we always get the show
rule error. The lower the max depth for a kind of error, the higher its
precedence compared to the others.
    impl Route<'_> {

The maximum stack nesting depth.
    const MAX_SHOW_RULE_DEPTH: usize = 64;

The maximum layout nesting depth.
    const MAX_LAYOUT_DEPTH: usize = 72;

The maximum HTML nesting depth.
    const MAX_HTML_DEPTH: usize = 72;

The maximum function call nesting depth.
    const MAX_CALL_DEPTH: usize = 80;

Ensures that we are within the maximum show rule depth.
    pub fn check_show_depth(&self) -> HintedStrResult<()> {

Ensures that we are within the maximum layout depth.
    pub fn check_layout_depth(&self) -> HintedStrResult<()> {

Ensures that we are within the maximum HTML depth.
    pub fn check_html_depth(&self) -> HintedStrResult<()> {

Ensures that we are within the maximum function call depth.
    pub fn check_call_depth(&self) -> StrResult<()> {

Whether the given id is part of the route.
    pub fn contains(&self, id: FileId) -> bool {

Whether the route's depth is less than or equal to the given depth.
    pub fn within(&self, depth: usize) -> bool {

