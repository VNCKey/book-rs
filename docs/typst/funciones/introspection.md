# Referencia: introspection

## introspection/convergence.rs

Analyzes all introspections that were performed during compilation and
produces non-convergence diagnostics.
    #[typst_macros::time(name = "analyze introspections")]
    pub fn analyze(

An inquiry for retrieving a piece of information from the document.

This includes queries, counter retrievals, and various other things that can
be observed on a finished document.

Document iteration N+1 observes the `Output` values from the document built
by iteration N. If the output values do not stabilize by the iteration
limit, a non-convergence warning will be created via
[`diagnose`](Self::diagnose).

Some introspections directly map to functions on the introspector while
others are more high-level. To decide between these two options, think about
how you want a non-convergence diagnostic to look. If the diagnostic for the
generic introspection (e.g. `QueryIntrospection`) is sufficiently clear, you
can use that one directly. If you'd rather fine-tune the diagnostic for
non-convergence, create a new introspection.

A good example of this are counters and state: They could just use
`QueryIntrospection`, but are custom introspections so that the diagnostics
can expose non-convergence in a way that's closer to what the user operates
with.
    pub trait Introspect: Debug + PartialEq + Hash + Send + Sync + Sized + 'static {

The kind of output the introspection produces. This is what should
stabilize.

Note that how much information you have in the output may affect
convergence behavior. For instance, if you reduce down the result of a
query introspection to a boolean specifying whether the query yielded at
least one element, this may converge one iteration sooner than a raw
query would have (even if you always reduce the query to the same bool
externally).

Thus, it matters whether this reduction is performed as part of the
introspection or externally. This is similar to how `location.page()`
may converge one iteration sooner than `location.position().page`.
Consider this example:

```typ
#switch(n => if n == 5 {
  v(1cm)
  _ = locate(heading).page()
})
= Heading
```

Both will always result in the same output, but observing the X/Y
position may end up requiring one extra iteration and if this happens
exactly at the limit of five iterations, the warning may appear (without
any effect on the document, which did actually converge).

In theory, we could detect this scenario by compiling one more time and
ensuring the document is _exactly_ the same. For now, we're not doing
this, but it's an option.
    type Output: Hash;

Resolves the output value.

Will primarily use the `introspector`, but is passed the full engine in
case user functions need to be called (as is the case for counters).
    fn introspect(

Produces a diagnostic for non-convergence given the history of its
output values.
    fn diagnose(&self, history: &History<Self::Output>) -> SourceDiagnostic;

A type-erased representation of an [introspection](Introspect) that was
recorded during compilation.
    #[derive(Debug, Clone, Hash)]
    #[allow(clippy::derived_hash_with_manual_eq)]
    pub struct Introspection(Arc<dyn Bounds>);

Type erase a strongly-typed introspection.
    pub fn new<I>(inner: I) -> Self

A history of values that were observed throughout iterations, alongside the
introspectors they were observed for.
    pub struct History<'a, T>([(&'a dyn Introspector, T); INSTANCES]);

Computes the value for each introspector with an ad-hoc engine.
    fn compute(

Whether the values in this history converged, i.e. the final and
pre-final values are the same.
    pub fn converged(&self) -> bool

Transforms the contained values with `f`.
    pub fn map<U>(self, mut f: impl FnMut(T) -> U) -> History<'a, U> {

Takes a reference to the contained values.
    pub fn as_ref(&self) -> History<'a, &T> {

Accesses the final iteration's introspector.
    pub fn final_introspector(&self) -> &'a dyn Introspector {

Produces a hint with the observed values for each iteration.
    pub fn hint(&self, what: &str, mut f: impl FnMut(&T) -> EcoString) -> EcoString {


## introspection/counter.rs

Counts through pages, elements, and more.

With the counter function, you can access and modify counters for pages,
headings, figures, and more. Moreover, you can define custom counters for
other things you want to count.

Since counters change throughout the course of the document, their current
value is _contextual._ It is recommended to read the chapter on
@reference:context[context] before continuing here.

= #short-or-long[Accessing][Accessing a counter] <accessing>
To access the raw value of a counter, we can use the @counter.get[`get`]
function. This function returns an @array[array]: Counters can have multiple
levels (in the case of headings for sections, subsections, and so on), and
each item in the array corresponds to one level.

```example
#set heading(numbering: "1.")

= Introduction
Raw value of heading counter is
#context counter(heading).get()
```

= #short-or-long[Displaying][Displaying a counter] <displaying>
Often, we want to display the value of a counter in a more human-readable
way. To do that, we can call the @counter.display[`display`] function on the
counter. This function retrieves the current counter value and formats it
either with a provided or with an automatically inferred
@numbering[numbering].

```example
#set heading(numbering: "1.")

= Introduction
Some text here.

= Background
The current value is: #context {
  counter(heading).display()
}

Or in roman numerals: #context {
  counter(heading).display("I")
}
```

= #short-or-long[Modifying][Modifying a counter] <modifying>
To modify a counter, you can use the `step` and `update` methods:

- The `step` method increases the value of the counter by one. Because
  counters can have multiple levels , it optionally takes a `level`
  argument. If given, the counter steps at the given depth.

- The `update` method allows you to arbitrarily modify the counter. In its
  basic form, you give it an integer (or an array for multiple levels). For
  more flexibility, you can instead also give it a function that receives
  the current value and returns a new value.

The heading counter is stepped before the heading is displayed, so
`Analysis` gets the number seven even though the counter is at six after the
second update.

```example
#set heading(numbering: "1.")

= Introduction
#counter(heading).step()

= Background
#counter(heading).update(3)
#counter(heading).update(n => n * 2)

= Analysis
Let's skip 7.1.
#counter(heading).step(level: 2)

== Analysis
Still at #context {
  counter(heading).display()
}
```

= Element counters <element-counters>
Above, there are various examples of using the @heading counter. Headings
are just one kind of element that can be counted. In general, counters can
count through any kind of @location:locatable[_locatable_ element].

Additionally, a counter can also count just those elements that match a
specific @selector. For example, `{counter(figure.where(kind: image))}`
counts figures containing images, but ignores other kinds of figures.

= Page counter <page-counter>
The page counter is special. It is automatically stepped at each pagebreak.
But like other counters, you can also step it manually. For example, you
could have Roman page numbers for your preface, then switch to Arabic page
numbers for your main content and reset the page counter to one.

```example
>>> #set page(
>>>   height: 100pt,
>>>   margin: (bottom: 24pt, rest: 16pt),
>>> )
#set page(numbering: "(i)")

= Preface
The preface is numbered with
roman numerals.

#set page(numbering: "1 / 1")
#counter(page).update(1)

= Main text
Here, the counter is reset to one.
We also display both the current
page and total number of pages in
Arabic numbers.
```

= Custom counters <custom-counters>
To define your own counter, call the `counter` function with a string as a
key. This key identifies the counter globally.

```example
#let mine = counter("mycounter")
#context mine.display() \
#mine.step()
#context mine.display() \
#mine.update(c => c * 3)
#context mine.display()
```

= How to step <how-to-step>
When you define and use a custom counter, in general, you should first step
the counter and then display it. This way, the stepping behaviour of a
counter can depend on the element it is stepped for. If you were writing a
counter for, let's say, theorems, your theorem's definition would thus first
include the counter step and only then display the counter and the theorem's
contents.

```example
#let c = counter("theorem")
#let theorem(it) = block[
  #c.step()
  *Theorem #context c.display():*
  #it
]

#theorem[$1 = 1$]
#theorem[$2 < 3$]
```

The rationale behind this is best explained on the example of the heading
counter: An update to the heading counter depends on the heading's level. By
stepping directly before the heading, we can correctly step from `1` to
`1.1` when encountering a level 2 heading. If we were to step after the
heading, we wouldn't know what to step to.

Because counters should always be stepped before the elements they count,
they always start at zero. This way, they are at one for the first display
(which happens after the first step).

= Time travel <time-travel>
Counters can travel through time! You can find out the final value of the
counter before it is reached and even determine what the value was at any
particular location in the document.

```example
#let mine = counter("mycounter")

= Values
#context [
  Value here: #mine.get() \
  At intro: #mine.at(<intro>) \
  Final value: #mine.final()
]

#mine.update(n => n + 3)

= Introduction <intro>
#lorem(10)

#mine.step()
#mine.step()
```

= #short-or-long[Other State][Other kinds of state] <other-state>
The `counter` type is closely related to @state[state] type. Read its
documentation for more details on state management in Typst and why it
doesn't just use normal variables for counters.
    #[ty(scope)]
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct Counter(CounterKey);

Create a new counter identified by a key.
    pub fn new(key: CounterKey) -> Counter {

The counter for the given element.
    pub fn of(func: Element) -> Self {

Selects all state updates.
    pub fn select_any() -> Selector {

The selector relevant for this counter's updates.
    pub fn select(

Whether this is the page counter.
    pub fn is_page(&self) -> bool {

Displays the value of the counter at the given location.
    pub fn display_at(

Resolves the numbering for this counter track.

This coupling between the counter type and the remaining standard
library is not great ...
    fn matching_numbering(

    #[scope]
Create a new counter identified by a key.
    #[func(constructor)]
    pub fn construct(

The key that identifies this counter globally.

- If it is a string, creates a custom counter that is only affected
  by manual updates,
- If it is the @page function, counts through pages,
- If it is a @selector[selector], counts through elements that match
  the selector. For example, you can
  - provide an element function to count elements of that type,
  - provide a @function.where[`where`] selector to count a type of
    element with specific fields,
  - provide a @label[`{<label>}`] to count elements with that label.

  Element and @function.where[`where`] selector counter keys are
  only supported for @location:locatable[locatable elements].
    key: CounterKey,

Retrieves the value of the counter at the current location. Always
returns an array of integers, even if the counter has just one number.

This is equivalent to `{counter.at(here())}`.
    #[func(contextual)]
    pub fn get(

Displays the value of the counter.

You can provide both a custom numbering and a custom location. Both
default to `{auto}`, selecting sensible defaults (the numbering of the
counted element and the current location, respectively).

Returns the formatted output.
    #[func(contextual)]
    pub fn display(

A @numbering[numbering pattern or a function], which specifies how
to display the counter. If given a function, that function receives
each number of the counter as a separate argument. If the amount of
numbers varies, e.g. for the heading argument, you can use an
@arguments[argument sink].

If this is omitted or set to `{auto}`, displays the counter with the
numbering style for the counted element or with the pattern
`{"1.1"}` if no such style exists.
    #[default]
    numbering: Smart<Numbering>,

The place at which the counter should be displayed.

If a selector is used, it must match exactly one element in the
document. The most useful kinds of selectors for this are
@label[labels] and @location[locations].

If this is omitted or set to `{auto}`, this displays the counter at
the current location. This is equivalent to using @here[`{here()}`].

The numbering will be executed with a context in which `{here()}`
resolves to the provided location, so that numberings which involve
further counters resolve correctly.
    #[named]
    #[default]
    at: Smart<LocatableSelector>,

If enabled, displays the current and final top-level count together.
Both can be styled through a single numbering pattern. This is used
by the page numbering property to display the current and total
number of pages when a pattern like `{"1 / 1"}` is given.
    #[named]
    #[default(false)]
    both: bool,

Retrieves the value of the counter at the given location. Always returns
an array of integers, even if the counter has just one number.

The `selector` must match exactly one element in the document. The most
useful kinds of selectors for this are @label[labels] and
@location[locations].
    #[func(contextual)]
    pub fn at(

The place at which the counter's value should be retrieved.
    selector: LocatableSelector,

Retrieves the value of the counter at the end of the document. Always
returns an array of integers, even if the counter has just one number.
    #[func(contextual)]
    pub fn final_(

Increases the value of the counter by one.

The update will be in effect at the position where the returned content
is inserted into the document. If you don't put the output into the
document, nothing happens! This would be the case, for example, if you
write `{let _ = counter(page).step()}`. Counter updates are always
applied in layout order and in that case, Typst wouldn't know when to
step the counter.
    #[func]
    pub fn step(

The depth at which to step the counter. Defaults to `{1}`.
    #[named]
    #[default(NonZeroUsize::ONE)]
    level: NonZeroUsize,

Updates the value of the counter.

Just like with `step`, the update only occurs if you put the resulting
content into the document.
    #[func]
    pub fn update(

If given an integer or array of integers, sets the counter to that
value. If given a function, that function receives the previous
counter value (with each number as a separate argument) and has to
return the new value (integer or array).
    update: CounterUpdate,

Identifies a counter.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum CounterKey {

The page counter.
    Page,

Counts elements matching the given selectors. Only works for
[locatable]($location/#locatable)
elements or labels.
    Selector(Selector),

Counts through manual counters with the same key.
    Str(Str),

An update to perform on a counter.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum CounterUpdate {

Set the counter to the specified state.
    Set(CounterState),

Increase the number for the given level by one.
    Step(NonZeroUsize),

Apply the given function to the counter's state.
    Func(Func),

Elements that have special counting behaviour.
    pub trait Count {

Get the counter update for this element.
    fn update(&self) -> Option<CounterUpdate>;

Counts through elements with different levels.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct CounterState(pub SmallVec<[u64; 3]>);

Get the initial counter state for the key.
    pub fn init(page: bool) -> Self {

Advance the counter and return the numbers for the given heading.
    pub fn update(

Advance the number of the given level by the specified amount.
    pub fn step(&mut self, level: NonZeroUsize, by: u64) {

Get the first number of the state.
    pub fn first(&self) -> u64 {

Display the counter state with a numbering.
    pub fn display(

Executes an update of a counter.
    #[elem(Construct, Locatable, Count)]
    pub struct CounterUpdateElem {

The key that identifies the counter.
    #[required]
    key: CounterKey,

The update to perform on the counter.
    #[required]
    #[internal]
    update: CounterUpdate,

Executes a display of a counter.
    #[elem(Construct, Unqueriable, Locatable)]
    pub struct CounterDisplayElem {

The counter.
    #[required]
    #[internal]
    counter: Counter,

The numbering to display the counter with.
    #[required]
    #[internal]
    numbering: Smart<Numbering>,

Whether to display both the current and final value.
    #[required]
    #[internal]
    both: bool,

A specialized handler of the page counter that tracks both the physical
and the logical page counter.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct ManualPageCounter {

Create a new fast page counter, starting at 1.
    pub fn new() -> Self {

Get the current physical page counter state.
    pub fn physical(&self) -> NonZeroUsize {

Get the current logical page counter state.
    pub fn logical(&self) -> u64 {

Advance past a page.
    pub fn visit(&mut self, engine: &mut Engine, page: &Frame) -> SourceResult<()> {

Step past a page _boundary._
    pub fn step(&mut self) {

Retrieves a counter at a specific location.
    #[derive(Debug, Clone, PartialEq, Hash)]
    struct CounterAtIntrospection(Counter, Location, Span);

Retrieves the first number of a counter at a specific location and the first
number of the final state, both in one operation.
    #[derive(Debug, Clone, PartialEq, Hash)]
    struct CounterBothIntrospection(Counter, Location, Span);

Retrieves the final state of a counter.
    #[derive(Debug, Clone, PartialEq, Hash)]
    struct CounterFinalIntrospection(Counter, Location, Span);

Produces the whole sequence of a counter.

Due to memoization, this has to happen just once for all retrievals of the
same counter, cutting down the number of computations from quadratic to
linear.
    fn sequence(

Memoized implementation of `sequence`.
    #[comemo::memoize]
    #[allow(clippy::too_many_arguments)]
    fn sequence_impl(

The warning when a counter failed to converge.
    fn format_convergence_warning(

Formats a counter's key human-readably.
    fn format_key(counter: &Counter) -> EcoString {

Formats a counter's state human-readably.
    fn format_counter_state(state: &CounterState) -> EcoString {


## introspection/here.rs

Provides the current location in the document.

You can think of `here` as a low-level building block that directly extracts
the current location from the active @reference:context[context]. Some other
functions use it internally: For instance, `{counter.get()}` is equivalent
to `{counter.at(here())}`.

Within show rules on @location:locatable[locatable] elements, `{here()}`
will match the location of the shown element.

If you want to display the current page number, refer to the documentation
of the @counter type. While `here` can be used to determine the physical
page number, typically you want the logical page number that may, for
instance, have been reset after a preface.

= Examples <examples>
Determining the current position in the document in combination with the
@location.position[`position`] method:

```example
#context [
  I am located at
  #here().position()
]
```

Running a @query[query] for elements before the current position:

```example
= Introduction
= Background

There are
#context query(
  selector(heading).before(here())
).len()
headings before me.

= Conclusion
```

Refer to the @selector type for more details on before/after selectors.
    #[func(contextual)]
    pub fn here(context: Tracked<Context>) -> HintedStrResult<Location> {


## introspection/introspector.rs

Serves inquiries for pieces of information from the compilation output.

See [`Introspect`](crate::introspection::Introspect) for general information
about introspection.

This trait is implemented by [target-specific](crate::foundations::Target)
introspectors. These must implement all methods to provide a unified
interface to the Typst standard library, but may return `None` or error in
some methods, depending on the specifics of the target. The HTML target, for
instance, will return `None` for [`page`](Self::page) requests.
    #[comemo::track]
    pub trait Introspector: Send + Sync {

Queries for all matching elements.
    fn query(&self, selector: &Selector) -> EcoVec<Content>;

Queries for the first element that matches the selector.
    fn query_first(&self, selector: &Selector) -> Option<Content>;

Queries for the first element that matches the selector.
    fn query_unique(&self, selector: &Selector) -> StrResult<Content>;

Queries for a unique element with the label.
    fn query_label(&self, label: Label) -> StrResult<&Content>;

Queries for all elements with a label.
    fn query_labelled(&self) -> EcoVec<Content>;

An optimized version of `query(selector.before(end, true).len()` used by
counters and state.
    fn query_count_before(&self, selector: &Selector, end: Location) -> usize;

Checks how many times a label exists.
    fn label_count(&self, label: Label) -> usize;

Tries to find a location for an element with the given `key` hash
that is closest after the `base`.

This is used for introspector-assisted location assignment during
measurement. See the "Dealing with Measurement" section of the
[`Locator`](crate::introspection::Locator) docs for more details.
    fn locator(&self, key: u128, base: Location) -> Option<Location>;

Returns the total number of pages in the document that contains the
given location.
    fn pages(&self, location: Location) -> Option<NonZeroUsize>;

Returns the page number for the given location.
    fn page(&self, location: Location) -> Option<NonZeroUsize>;

Returns the position for the given location.
    fn position(&self, location: Location) -> Option<DocumentPosition>;

Returns the page numbering for the given location, if any.
    fn page_numbering(&self, location: Location) -> Option<&Numbering>;

Returns the page supplement for the given location, if any.
    fn page_supplement(&self, location: Location) -> Option<&Content>;

Retrieves the anchor to link to for this location in HTML export.
    fn anchor(&self, location: Location) -> Option<&EcoString>;

Returns the location of the document which has/contains the given
location.
    fn document(&self, location: Location) -> Option<Location>;

Returns the file path of the document/asset which has or contains the
given location.

Returns `None` in a single document (not a bundle) or if the location is
not associated with a document or asset (top-level in a bundle).
    fn path(&self, location: Location) -> Option<&VirtualPath>;

An introspector that returns empty results for all inquiries.
    pub struct EmptyIntrospector;

An underlying target-agnostic introspector used for most queries.

The parameter `P` represents a position type for the relevant target.
    #[derive(Clone)]
    pub struct ElementIntrospector<P> {

All introspectable elements.
    elems: Vec<(Content, P)>,

Lists all elements with a specific hash key. This is used for
introspector-assisted location assignment during measurement.
    keys: MultiMap<u128, Location>,

Accelerates lookup of elements by location.

Holds a range pointing into `elements` that covers the element and all
its conceptual descendants. The first element in the range (i.e.
`elems[range.start]` is the element with the location itself while the
last element is its right-most descendants).
    locations: FxHashMap<Location, Range<usize>>,

Accelerates lookup of elements by label.
    labels: MultiMap<Label, usize>,

Caches queries done on the introspector. This is important because
even if all top-level queries are distinct, they often have shared
subqueries. Example: Individual counter queries with `before` that
all depend on a global counter query.
    queries: QueryCache,

Queries for all matching elements.
    pub fn query(&self, selector: &Selector) -> EcoVec<Content> {

Queries for the first element that matches the selector.
    pub fn query_first(&self, selector: &Selector) -> Option<Content> {

Queries for the first element that matches the selector.
    pub fn query_unique(&self, selector: &Selector) -> StrResult<Content> {

Queries for a unique element with the label.
    pub fn query_label(&self, label: Label) -> StrResult<&Content> {

Queries for all elements with a label.
    pub fn query_labelled(&self) -> EcoVec<Content> {

An optimized version of `query(selector.before(end, true).len()` used by
counters and state.
    pub fn query_count_before(&self, selector: &Selector, end: Location) -> usize {

Checks how many times a label exists.
    pub fn label_count(&self, label: Label) -> usize {

Tries to find a location for an element with the given `key` hash
that is closest after the `base`.
    pub fn locator(&self, key: u128, base: Location) -> Option<Location> {

Returns the target-specific position of the element at the given
location.
    pub fn position(&self, location: Location) -> Option<&P> {

Iterates over all locatable elements.
    pub fn all(&self) -> impl Iterator<Item = &Content> + '_ {

Retrieves the element with the given index.
    #[track_caller]
    pub fn get_by_idx(&self, idx: usize) -> &Content {

Retrieves the position of the element with the given index.
    #[track_caller]
    pub fn get_pos_by_idx(&self, idx: usize) -> &P {

Retrieves an element by its location.
    pub fn get_by_loc(&self, location: &Location) -> Option<&Content> {

Performs a binary search for `elem` among the `list`.
    pub fn binary_search(

Gets the index of this element.
    pub fn elem_index(&self, elem: &Content) -> usize {

Gets the index of the element with this location among all.
    pub fn loc_index(&self, location: &Location) -> usize {

Gets the range of the element with this location among all.
    pub fn loc_range(&self, location: &Location) -> Range<usize> {

Constructs the [`ElementIntrospector`].
    pub struct ElementIntrospectorBuilder<P> {

An item in the builder's sink.
    enum BuilderItem<P> {

Indicates the start of the given element. Also holds its position.
    Start(Content, P),

Indicates the end of the element with the given location.
    End(Location),

Creates an empty builder.
    pub fn new() -> Self {

Discovers an introspectible in a tag.
    pub fn discover_tag(&mut self, tag: &Tag, position: P) {

Discovers elements from another already built introspector.
    pub fn discover_elements<Q>(

Future content until a matching `end_insertion` will ordering-wise be
treated as belonging to the `parent` passed to `end_insertion`.
    pub fn start_insertion(&mut self) {

Closes an insertion group started by a matching `start_insertion`.
    #[track_caller]
    pub fn end_insertion(&mut self, parent: Location) {

Builds a complete introspector with all acceleration structures from a
list of top-level pairs.
    pub fn finalize(mut self) -> ElementIntrospector<P> {

Saves a pair and all its descendants into `elems` and populates the
acceleration structures.
    fn visit(&mut self, elems: &mut Vec<(Content, P)>, item: BuilderItem<P>) {

A map from one keys to multiple elements.
    #[derive(Clone)]
    struct MultiMap<K, V>(FxHashMap<K, SmallVec<[V; 1]>>);

Caches queries.
    #[derive(Default)]
    struct QueryCache(RwLock<FxHashMap<u128, EcoVec<Content>>>);


## introspection/locate.rs

Determines the location of an element in the document.

Takes a selector that must match exactly one element and returns that
element's @location. This location can, in particular, be used to retrieve
the physical @location.page[`page`] number and
@location.position[`position`] (page, x, y) for that element.

= Examples <examples>
Locating a specific element:

```example
#context [
  Introduction is at: \
  #locate(<intro>).position()
]

= Introduction <intro>
```
    #[func(contextual)]
    pub fn locate(

A selector that should match exactly one element. This element will be
located.

Especially useful in combination with
- @here to locate the current context,
- a @location retrieved from some queried element via the
  @content.location[`location()`] method on content.
    selector: LocatableSelector,


## introspection/location.rs

Makes an element available in the introspector.
    pub trait Locatable {}

Marks an element as not queriable for the user.
    pub trait Unqueriable: Locatable {}

Marks an element as tagged in PDF files.
    pub trait Tagged {}

Identifies an element in the document.

A location uniquely identifies an element in the document and lets you
access its absolute position on the pages. You can retrieve the current
location with the @here function and the location of a queried or shown
element with the @content.location[`location()`] method on content.

= #short-or-long[Locatable][Locatable elements] <locatable>
Elements that are automatically assigned a location are called _locatable_
and can be found with @query[queries]:

- In the @reference:model[Model category], the following elements are
  locatable: @asset, @bibliography, @cite, @document, @emph, @enum, @figure,
  @figure.caption, @footnote, @footnote.entry, @heading, @link, @list,
  @outline, @outline.entry, @par, @quote, @ref, @strong, @table, @terms, and
  @title. Most of the elements in the _Model_ category are locatable because
  semantic elements like headings and figures are often
  used with introspection.

- In the @reference:text[Text category], the @raw element and the
  decoration elements @underline, @overline, @strike, and @highlight are
  locatable as these are also quite semantic in nature.

- In the @reference:introspection[Introspection category], the @metadata
  element is locatable as being queried for is its primary purpose.

- In the other categories, most elements are not locatable. Exceptions are
  @math.equation, @image, and @pdf.attach.

To find out whether a specific element is locatable, you can try to @query
for it.

Note that you can still observe elements that are not locatable in queries
through other means, for instance, when they have a label attached to them.
    #[ty(scope)]
    #[derive(Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Location(u128);

Create a new location from a unique hash.
    pub fn new(hash: u128) -> Self {

Extract the raw hash.
    pub fn hash(self) -> u128 {

Produces a well-known variant of this location.

This is a synthetic location created from another one and is used, for
example, in bibliography management to create individual linkable
locations for reference entries from the bibliography's location.
    pub fn variant(self, n: usize) -> Self {

    #[scope]
Returns the page number for this location.

Note that this does not return the value of the @counter[page counter]
at this location, but the true page number (starting from one).

If you want to know the value of the page counter, use
`{counter(page).at(loc)}` instead.

Can be used with @here to retrieve the physical page position of the
current context:

```example
#context [
  I am located on
  page #here().page()
]
```
    #[func]
    pub fn page(self, engine: &mut Engine, span: Span) -> NonZeroUsize {

Returns a dictionary with the page number and the x, y position for this
location. The page number starts at one and the coordinates are measured
from the top-left of the page.

If you only need the page number, use `page()` instead as it allows
Typst to skip unnecessary work.
    #[func]
    pub fn position(self, engine: &mut Engine, span: Span) -> PagedPosition {

Returns the page numbering pattern of the page at this location. This
can be used when displaying the page counter in order to obtain the
local numbering. This is useful if you are building custom indices or
outlines.

If the page numbering is set to `{none}` at that location, this function
returns `{none}`.
    #[func]
    pub fn page_numbering(self, engine: &mut Engine, span: Span) -> Option<Numbering> {

Can be used to have a location as a key in an ordered set or map.

[`Location`] itself does not implement [`Ord`] because comparing hashes like
this has no semantic meaning. The potential for misuse (e.g. checking
whether locations have a particular relative ordering) is relatively high.

Still, it can be useful to have orderable locations for things like sets.
That's where this type comes in.
    #[derive(Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct LocationKey(u128);

Create a location key from a location.
    pub fn new(location: Location) -> Self {

Retrieves the exact position of an element in the document.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct PositionIntrospection(pub Location, pub Span);

Retrieves the number of the page where an element is located.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct PageIntrospection(pub Location, pub Span);

Retrieves the numbering of the page where an element is located.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct PageNumberingIntrospection(pub Location, pub Span);

Retrieves the supplement of the page where an element is located.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct PageSupplementIntrospection(pub Location, pub Span);

Retrieves the file path of the document/asset which has or contains the
given location.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct PathIntrospection(pub Location, pub Span);

Retrieves the location of the document in which an element is located.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct DocumentIntrospection(pub Location, pub Span);

The warning when an introspection on a [`Location`] did not converge.
    fn format_convergence_warning<T>(


## introspection/locator.rs

Provides locations for elements in the document.

A [`Location`] is a unique ID for an element generated during realization.

# How to use this
The same content may yield different results when laid out in different
parts of the document. To reflect this, every layout operation receives a
locator and every layout operation requires a locator. In code:

- all layouters receive an owned `Locator`
- all layout functions take an owned `Locator`

When a layouter only requires a single sublayout call, it can simply pass on
its locator. When a layouter needs to call multiple sublayouters, we need to
make an explicit decision:

- Split: When we're layouting multiple distinct children (or other pieces of
  content), we need to split up the locator with [`Locator::split`]. This
  allows us to produce multiple new `Locator`s for the sublayouts. When we
  split the locator, each sublocator will be a distinct entity and using it
  to e.g. layout the same piece of figure content will yield distinctly
  numbered figures.

- Relayout: When we're layouting the same content multiple times (e.g. when
  measuring something), we can call [`Locator::relayout`] to use the same
  locator multiple times. This indicates to the compiler that it's actually
  the same content. Using it to e.g. layout the same piece of figure content
  will yield the same figure number both times. Typically, when we layout
  something multiple times using `relayout`, only one of the outputs
  actually ends up in the document, while the other outputs are only used
  for measurement and then discarded.

The `Locator` intentionally does not implement `Copy` and `Clone` so that it
can only be used once. This ensures that whenever we are layouting multiple
things, we make an explicit decision whether we want to split or relayout.

# How it works
There are two primary considerations for the assignment of locations:

1. Locations should match up over multiple layout iterations, so that
   elements can be identified as being the same: That's the whole point of
   them.

2. Locations should be as stable as possible across document edits, so that
   incremental compilation is effective.

3. We want to assign them with as little long-lived state as possible to
   enable parallelization of the layout process.

Let's look at a few different assignment strategies to get a feeling for
these requirements:

- A very simple way to generate unique IDs would be to just increase a
  counter for each element. In this setup, (1) is somewhat satisfied: In
  principle, the counter will line up across iterations, but things start to
  break down once we generate content dependent on introspection since the
  IDs generated for that new content will shift the IDs for all following
  elements in the document. (2) is not satisfied since an edit in the middle
  of the document shifts all later IDs. (3) is obviously not satisfied.
  Conclusion: Not great.

- To make things more robust, we can incorporate some stable knowledge about
  the element into the ID. For this, we can use the element's span since it
  is already mostly unique: Elements resulting from different source code
  locations are guaranteed to have different spans. However, we can also
  have multiple distinct elements generated from the same source location:
  e.g. `#for _ in range(5) { figure(..) }`. To handle this case, we can then
  disambiguate elements with the same span with an increasing counter. In
  this setup, (1) is mostly satisfied: Unless we do stuff like generating
  colliding counter updates dependent on introspection, things will line up.
  (2) is also reasonably well satisfied, as typical edits will only affect
  the single element at the currently edited span. Only if we edit inside of
  a function, loop, or similar construct, we will affect multiple elements.
  (3) is still a problem though, since we count up.

- What's left is to get rid of the mutable state. Note that layout is a
  recursive process and has a tree-shaped execution graph. Thus, we can try
  to determine an element's ID based on the path of execution taken in this
  graph. Something like "3rd element in layer 1, 7th element in layer 2,
  ..". This is basically the first approach, but on a per-layer basis. Thus,
  we can again apply our trick from the second approach, and use the span +
  disambiguation strategy on a per-layer basis: "1st element with span X in
  layer 1, 3rd element with span Y in layer 2". The chance for a collision
  is now pretty low and our state is wholly local to each level. So, if we
  want to parallelize layout within a layer, we can generate the IDs for
  that layer upfront and then start forking out. The final remaining
  question is how we can compactly encode this information: For this, as
  always, we use hashing! We incorporate the ID information from each layer
  into a single hash and thanks to the collision resistance of 128-bit
  SipHash, we get almost guaranteed unique locations. We don't even store
  the full layer information at all, but rather hash _hierarchically:_ Let
  `k_x` be our local per-layer ID for layer `x` and `h_x` be the full
  combined hash for layer `x`. We compute `h_n = hash(h_(n-1), k_n)`.

So that's what's going on conceptually in this type. For efficient
memoization, we do all of this in a tracked fashion, such that we only
observe the hash for all the layers above us, if we actually need to
generate a [`Location`]. Thus, if we have a piece of content that does not
contain any locatable elements, we can cache its layout even if it occurs in
different places.

# Dealing with measurement
As explained above, any kind of measurement the compiler performs requires a
locator that matches the one used during real layout. This ensures that the
locations assigned during measurement match up exactly with the locations of
real document elements. Without this guarantee, many introspection-driven
features (like counters, state, and citations) don't work correctly (since
they perform queries dependent on concrete locations).

This is all fine and good, but things get really tricky when the _user_
measures such introspecting content since the user isn't kindly managing
locators for us. Our standard `Locator` workflow assigns locations that
depend a lot on the exact placement in the hierarchy of elements. For this
reason, something that is measured, but then placed into something like a
grid will get a location influenced by the grid. Without a locator, we can't
make the connection between the measured content and the real content, so we
can't ensure that the locations match up.

One possible way to deal with this is to force the user to uniquely identify
content before being measured after all. This would mean that the user needs
to come up with an identifier that is unique within the surrounding context
block and attach it to the content in some way. However, after careful
consideration, I have concluded that this is simply too big of an ask from
users: Understanding why this is even necessary is pretty complicated and
how to best come up with a unique ID is even more so.

For this reason, I chose an alternative best-effort approach: The locator
has a custom "measurement mode" (entered through [`LocatorLink::measure`]),
in which it does its best to assign locations that match up. Specifically,
it uses the key hashes of the individual locatable elements in the measured
content (which may not be unique if content is reused) and combines them
with the context's location to find the most likely matching real element.
This approach works correctly almost all of the time (especially for
"normal" hand-written content where the key hashes rarely collide, as
opposed to code-heavy things where they do).

Support for enhancing this with user-provided uniqueness can still be added
in the future. It will most likely anyway be added simply because it's
automatically included when we add a way to "freeze" content for things like
slidehows. But it will be opt-in because it's just too much complication.
    pub struct Locator<'a> {

A local hash that incorporates all layers since the last memoization
boundary.
    local: u128,

A pointer to an outer cached locator, which contributes the information
for all the layers beyond the memoization boundary on-demand.
    outer: Option<&'a LocatorLink<'a>>,

Create a new root-level locator.

Should typically only be created at the document level, though there
are a few places where we use it as well that just don't support
introspection (e.g. tilings).
    pub fn root() -> Self {

Creates a new synthetic locator.

This can be used to create a new dependent layout based on an element.
This is used for layouting footnote entries based on the location
of the associated footnote.
    pub fn synthesize(location: Location) -> Self {

Creates a new locator that points to the given link.
    pub fn link(link: &'a LocatorLink<'a>) -> Self {

Returns a type that can be used to generate `Locator`s for multiple
child elements. See the type-level docs for more details.
    pub fn split(self) -> SplitLocator<'a> {

Creates a copy of this locator for measurement or relayout of the same
content. See the type-level docs for more details.

This is effectively just `Clone`, but the `Locator` doesn't implement
`Clone` to make this operation explicit.
    pub fn relayout(&self) -> Self {

Resolves the locator based on its local and the outer information.
    fn resolve(&self) -> Resolved {

The fully resolved value of a locator.
    #[derive(Debug, Copy, Clone, Hash)]
    enum Resolved {

The full hash, incorporating the local and all outer information.
    Hash(u128),

Indicates that the locator is in measurement mode, with the given base
location.
    Measure(Location, Span),

A type that generates unique sublocators.
    pub struct SplitLocator<'a> {

A local hash that incorporates all layers since the last memoization
boundary.
    local: u128,

A pointer to an outer cached locator, which contributes the information
for all the layers beyond the memoization boundary on-demand.
    outer: Option<&'a LocatorLink<'a>>,

Simply counts up the number of times we've seen each local hash.
    disambiguators: FxHashMap<u128, usize>,

Produces a sublocator for a subtree keyed by `key`. The keys do *not*
need to be unique among the `next()` calls on this split locator. (They
can even all be `&()`.)

However, stable & mostly unique keys lead to more stable locations
throughout edits, improving incremental compilation performance.

A common choice for a key is the span of the content that will be
layouted with this locator.
    pub fn next<K: Hash>(&mut self, key: &K) -> Locator<'a> {

Produces a sublocator for a subtree.
    pub fn next_inner(&mut self, key: u128) -> Locator<'a> {

Produces a unique location for an element.
    pub fn next_location(

Tries to find the closest matching element in the document during
measurement.
    #[derive(Debug, Clone, PartialEq, Hash)]
    struct MeasureIntrospection {

A locator can be linked to this type to only access information across the
memoization boundary on-demand, improving the cache hit chance.
    pub struct LocatorLink<'a> {

The link itself.
    kind: LinkKind<'a>,

The cached resolved link.
    resolved: OnceLock<Resolved>,

The different kinds of locator links.
    enum LinkKind<'a> {

An outer `Locator`, which we can resolved if necessary.

We need to override the constraint's lifetime here so that `Tracked` is
covariant over the constraint. If it becomes invariant, we're in for a
world of lifetime pain.
    Outer(Tracked<'a, Locator<'a>, <Locator<'static> as Track>::Call>),

A link which indicates that we are in measurement mode.
    Measure(Location, Span),

Create a locator link.
    pub fn new(outer: Tracked<'a, Locator<'a>>) -> Self {

Creates a link that puts any linked downstream locator into measurement
mode.

Read the "Dealing with measurement" section of the [`Locator`] docs for
more details.
    pub fn measure(base: Location, span: Span) -> Self {

Resolve the link.

The result is cached in this link, so that we don't traverse the link
chain over and over again.
    fn resolve(&self) -> Resolved {


## introspection/metadata.rs

Exposes a value to the query system without producing visible content.

This element can be retrieved with the @query function and from the command
line with @query:command-line-queries[`typst query`]. Its purpose is to
expose an arbitrary value to the introspection system. To identify a
metadata value among others, you can attach a @label to it and query for
that label.

The `metadata` element is especially useful for command line queries because
it allows you to expose arbitrary values to the outside world.

```example
// Put metadata somewhere.
#metadata("This is a note") <note>

// And find it from anywhere else.
#context {
  query(<note>).first().value
}
```
    #[elem(Locatable)]
    pub struct MetadataElem {

The value to embed into the document.
    #[required]
    pub value: Value,


## introspection/mod.rs

Hook up all `introspection` definitions.
    pub fn define(global: &mut Scope) {


## introspection/position.rs

Physical position in a document, be it paged or HTML.

This type exists to make it possible to write functions that are generic
over the document target.
    #[derive(Clone, Debug, Hash)]
    pub enum DocumentPosition {

If the document is paged, the position is expressed as coordinates
inside of a page.
    Paged(PagedPosition),

If the document is an HTML document, the position points to a specific
node in the DOM tree.
    Html(HtmlPosition),

Returns the [`PagedPosition`] if this is one.
    pub fn as_paged(self) -> Option<PagedPosition> {

Returns the [`PagedPosition`] or a position at page 1, point `(0, 0)` if
this is not a paged position.
    pub fn as_paged_or_default(self) -> PagedPosition {

Returns the [`HtmlPosition`] if available.
    pub fn as_html(self) -> Option<HtmlPosition> {

A physical position in a paged document.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct PagedPosition {

The page, starting at 1.
    pub page: NonZeroUsize,

The exact coordinates on the page (from the top left, as usual).
    pub point: Point,

A position at the origin of the first page.
    pub const ORIGIN: PagedPosition =

A position in an HTML tree.
    #[derive(Clone, Debug, Hash)]
    pub struct HtmlPosition {

Indices that can be used to traverse the tree from the root.
    element: EcoVec<usize>,

The precise position inside of the specified element.
    inner: Option<InnerHtmlPosition>,

A position in an HTML document pointing to a specific node as a whole.

The items of the vector corresponds to indices that can be used to
traverse the DOM tree from the root to reach the node. In practice, this
means that the first item of the vector will often be `1` for the
`<body>` tag (`0` being the `<head>` tag in a typical HTML document).

Consecutive text nodes in Typst's HTML representation are grouped for
the purpose of this indexing as the segmentation is not observable in
the resulting DOM.
    pub fn new(element: EcoVec<usize>) -> Self {

Specifies a character offset inside of the node, to build a position
pointing to a specific point in text.

This only makes sense if the node is a text node, not an element or a
frame.

The offset is expressed in codepoints, not in bytes, to be
encoding-independent.
    pub fn at_char(self, offset: usize) -> Self {

Specifies a point in a frame, to build a more precise position.

This only makes sense if the node is a frame.
    pub fn in_frame(self, point: Point) -> Self {

Extra-information for a more precise location inside of the node
designated by [`HtmlPosition::element`].
    pub fn details(&self) -> Option<&InnerHtmlPosition> {

Indices for traversing an HTML tree to reach the node corresponding to
this position.

See [`HtmlPosition::new`] for more details.
    pub fn element(&self) -> impl Iterator<Item = usize> {

A precise position inside of an HTML node.
    #[derive(Clone, Debug, Hash)]
    pub enum InnerHtmlPosition {

If the node is a frame, the coordinates of the position.
    Frame(Point),

If the node is a text node, the index of the codepoint at the position.
    Character(usize),


## introspection/query.rs

Finds elements in the document.

The `query` function lets you search your document for elements of a
particular type or with a particular label. To use it, you first need to
ensure that @reference:context[context] is available.

= Finding elements <finding-elements>
In the example below, we manually create a table of contents instead of
using the @outline function.

To do this, we first query for all headings in the document at level 1 and
where `outlined` is true. Querying only for headings at level 1 ensures
that, for the purpose of this example, sub-headings are not included in the
table of contents. The `outlined` field is used to exclude the "Table of
Contents" heading itself.

Note that we open a `context` to be able to use the `query` function.

```example
>>> #set page(
>>>  width: 240pt,
>>>  height: 180pt,
>>>  margin: (top: 20pt, bottom: 35pt)
>>> )
#set page(numbering: "1")

#heading(outlined: false)[
  Table of Contents
]
#context {
  let chapters = query(
    heading.where(
      level: 1,
      outlined: true,
    )
  )
  for chapter in chapters {
    let loc = chapter.location()
    let nr = counter(page).display(at: loc)
    [#chapter.body #h(1fr) #nr \ ]
  }
}

= Introduction
#lorem(10)
#pagebreak()

== Sub-Heading
#lorem(8)

= Discussion
#lorem(18)
```

To get the page numbers, we first get the location of the elements returned
by `query` with @content.location[`location`]. We then also retrieve the
@location.page-numbering[page numbering] and
@counter:page-counter[page counter] at that location and apply the numbering
to the counter.

= #short-or-long[Caution][A word of caution] <caution>
To resolve all your queries, Typst evaluates and layouts parts of the
document multiple times. However, there is no guarantee that your queries
can actually be completely resolved. If you aren't careful a query can
affect itself—leading to a result that never stabilizes.

In the example below, we query for all headings in the document. We then
generate as many headings. In the beginning, there's just one heading,
titled `Real`. Thus, `count` is `1` and one `Fake` heading is generated.
Typst sees that the query's result has changed and processes it again. This
time, `count` is `2` and two `Fake` headings are generated. This goes on and
on. As we can see, the output has a finite amount of headings. This is
because Typst simply gives up after a few attempts.

In general, you should try not to write queries that affect themselves. The
same words of caution also apply to other introspection features like
@counter[counters] and @state[state].

#example(
  ```
  = Real
  #context {
    let elems = query(heading)
    let count = elems.len()
    count * [= Fake]
  }
  ```,
  warnings: false,
)

= Command line queries <command-line-queries>
You can also perform queries from the command line, using the `typst eval`
command. This command evaluates Typst code, potentially in the context of a
document, and outputs the resulting value in serialized form. It takes the
code to evaluate as its first argument and (optionally) the path to a
document via `--in`.

Consider the following `example.typ` file which contains some invisible
@metadata[metadata]:

```typ
#metadata("This is a note") <note>
```

You can execute a query on it as follows using Typst's CLI.

```sh
$ typst eval 'query(<note>)' --in example.typ
[
  {
    "func": "metadata",
    "value": "This is a note",
    "label": "<note>"
  }
]
```

This command tells Typst to compile `example.typ` and then run the code
`{query(<note>)}` with access to the resulting document.

*Note:* The code is surrounded with quotes to avoid special characters being
interpreted by the shell. How to quote strings depends on your
platform/shell.

== Retrieving a specific field <retrieving-a-specific-field>
Frequently, you're interested in only one specific field of the resulting
elements. In the case of the `metadata` element, the `value` field is the
interesting one. You can extract just this field by adjusting the code.

```sh
$ typst eval 'query(<note>).map(it => it.value)' --in example.typ
["This is a note"]
```

If you are interested in just a single element, you can also use the
@array.first[`first()`] method to extract just it.

```sh
$ typst eval 'query(<note>).first().value' --in example.typ
"This is a note"
```

== Querying for a specific export target <querying-for-a-specific-export-target>
In case you need to query a document when exporting for a specific target,
you can use the `--target` argument. Valid values are `paged`, and `html`
(if the @html feature is enabled).
    #[func(contextual)]
    pub fn query(

Can be
- an element function like a `heading` or `figure`,
- a `{<label>}`,
- a more complex selector like `{heading.where(level: 1)}`,
- or `{selector(heading).before(here())}`.

Only @location:locatable[locatable] element functions are supported.
    target: LocatableSelector,

Retrieves all matches of a selector in the document.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct QueryIntrospection(pub Selector, pub Span);

Retrieves the first match of a selector in the document.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct QueryFirstIntrospection(pub Selector, pub Span);

Retrieves the only match of a selector in the document.

Fails if there are multiple occurrences.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct QueryUniqueIntrospection(pub Selector, pub Span);

Retrieves the only occurrence of a label in the document.

Fails if there are multiple occurrences.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct QueryLabelIntrospection(pub Label, pub Span);

The warning when an introspection on a [`Location`](super::Location) did not
converge.
    fn format_convergence_warning(

Formats a selector human-readably.
    fn format_selector(selector: &Selector, kind: &str) -> EcoString {


## introspection/state.rs

Manages stateful parts of your document.

Let's say you have some computations in your document and want to remember
the result of your last computation to use it in the next one. You might try
something similar to the code below and expect it to output 10, 13, 26,
and 21. However this *does not work* in Typst. If you test this code, you
will see that Typst complains with the following error message: _Variables
from outside the function are read-only and cannot be modified._

```typ
// This doesn't work!
#let star = 0
#let compute(expr) = {
  star = eval(
    expr.replace("⭐", str(star))
  )
  [New value is #star.]
}

#compute("10") \
#compute("⭐ + 3") \
#compute("⭐ * 2") \
#compute("⭐ - 5")
```

= #short-or-long[State And Markup][State and document markup] <state-and-markup>
Why does it do that? Because, in general, this kind of computation with side
effects is problematic in document markup and Typst is upfront about that.
For the results to make sense, the computation must proceed in the same
order in which the results will be laid out in the document. In our simple
example, that's the case, but in general it might not be.

Let's look at a slightly different, but similar kind of state: The heading
numbering. We want to increase the heading counter at each heading. Easy
enough, right? Just add one. Well, it's not that simple. Consider the
following example:

```example
#set heading(numbering: "1.")
#let template(body) = [
  = Outline
  ...
  #body
]

#show: template

= Introduction
...
```

Here, Typst first processes the body of the document after the show rule,
sees the `Introduction` heading, then passes the resulting content to the
`template` function and only then sees the `Outline`. Just counting up would
number the `Introduction` with `1` and the `Outline` with `2`.

= #short-or-long[State In Typst][Managing state in Typst] <state-in-typst>
So what do we do instead? We use Typst's state management system. Calling
the `state` function with an identifying string key and an optional initial
value gives you a state value which exposes a few functions. The two most
important ones are `get` and `update`:

- The @state.get[`get`] function retrieves the current value of the state.
  Because the value can vary over the course of the document, it is a
  _contextual_ function that can only be used when
  @reference:context[context] is available.

- The @state.update[`update`] function modifies the state. You can give it
  any value. If given a non-function value, it sets the state to that value.
  If given a function, that function receives the previous state and has to
  return the new state.

Our initial example would now look like this:

```example
#let star = state("star", 0)
#let compute(expr) = {
  star.update(old =>
    eval(expr.replace("⭐", str(old)))
  )
  [New value is #context star.get().]
}

#compute("10") \
#compute("⭐ + 3") \
#compute("⭐ * 2") \
#compute("⭐ - 5")
```

State managed by Typst is always updated in layout order, not in evaluation
order. The `update` method returns content and its effect occurs at the
position where the returned content is inserted into the document.

As a result, we can now also store some of the computations in variables,
but they still show the correct results:

```example
>>> #let star = state("star", 0)
>>> #let compute(expr) = {
>>>   star.update(old =>
>>>     eval(expr.replace("⭐", str(old)))
>>>   )
>>>   [New value is #context star.get().]
>>> }
<<< ...

#let more = [
  #compute("⭐ * 2") \
  #compute("⭐ - 5")
]

#compute("10") \
#compute("⭐ + 3") \
#more
```

This example is of course a bit silly, but in practice this is often exactly
what you want! A good example are heading counters, which is why Typst's
@counter[counting system] is very similar to its state system.

= Time Travel <time-travel>
By using Typst's state management system you also get time travel
capabilities! We can find out what the value of the state will be at any
position in the document from anywhere else. In particular, the `at` method
gives us the value of the state at any particular location and the `final`
methods gives us the value of the state at the end of the document.

```example
>>> #let star = state("star", 0)
>>> #let compute(expr) = {
>>>   star.update(old =>
>>>     eval(expr.replace("⭐", str(old)))
>>>   )
>>>   [New value is #context star.get().]
>>> }
<<< ...

Value at `<here>` is
#context star.at(<here>)

#compute("10") \
#compute("⭐ + 3") \
*Here.* <here> \
#compute("⭐ * 2") \
#compute("⭐ - 5")
```

= #short-or-long[Caution][A word of caution] <caution>
To resolve the values of all states, Typst evaluates parts of your code
multiple times. However, there is no guarantee that your state manipulation
can actually be completely resolved.

For instance, if you generate state updates depending on the final value of
a state, the results might never converge. The example below illustrates
this. We initialize our state with `1` and then update it to its own final
value plus 1. So it should be `2`, but then its final value is `2`, so it
should be `3`, and so on. This example displays a finite value because Typst
simply gives up after a few attempts.

#example(
  ```
  // This is bad!
  #let x = state("key", 1)
  #context x.update(x.final() + 1)
  #context x.get()
  ```,
  warnings: false,
)

In general, you should try not to generate state updates from within context
expressions. If possible, try to express your updates as non-contextual
values or functions that compute the new value from the previous value.
Sometimes, it cannot be helped, but in those cases it is up to you to ensure
that the result converges.
    #[ty(scope)]
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct State {

The key that identifies the state.
    key: Str,

The initial value of the state.
    init: Value,

Create a new state identified by a key.
    pub fn new(key: Str, init: Value) -> State {

The selector for this state's updates.
    pub fn select(&self) -> Selector {

Selects all state updates.
    pub fn select_any() -> Selector {

    #[scope]
Create a new state identified by a key.
    #[func(constructor)]
    pub fn construct(

The key that identifies this state.

Any @state.update[updates] to the state will be identified with the
string key. If you construct multiple states with the same `key`,
then updating any one will affect all of them.
    key: Str,

The initial value of the state.

If you construct multiple states with the same `key` but different
`init` values, they will each use their own initial value but share
updates. Specifically, the value of a state at some location in the
document will be computed from that state's initial value and all
preceding updates for the state's key.

```example
#let banana = state("key", "🍌")
#let broccoli = state("key", "🥦")

#banana.update(it => it + "😋")

#context [
  - #state("key", "🍎").get()
  - #banana.get()
  - #broccoli.get()
]
```
    #[default]
    init: Value,

Retrieves the value of the state at the current location.

This is equivalent to `{state.at(here())}`.
    #[typst_macros::time(name = "state.get", span = span)]
    #[func(contextual)]
    pub fn get(

Retrieves the value of the state at the given selector's unique match.

The `selector` must match exactly one element in the document. The most
useful kinds of selectors for this are @label[labels] and
@location[locations].
    #[typst_macros::time(name = "state.at", span = span)]
    #[func(contextual)]
    pub fn at(

The place at which the state's value should be retrieved.
    selector: LocatableSelector,

Retrieves the value of the state at the end of the document.
    #[func(contextual)]
    pub fn final_(

Updates the value of the state.

Returns an invisible piece of @content[content] that must be inserted
into the document to take effect. This invisible content tells Typst
that the specified update should take place wherever the content is
inserted into the document.

State is a part of your document and runs like a thread embedded in the
document content. The value of a state is the result of all state
updates that happened in the document up until that point.

That's why `state.update` returns an invisible sliver of content that
you need to return and include in the document — a state update that is
not "placed" in the document does not happen, and "when" it happens is
determined by where you place it. That's also why you need
@reference:context[context] to read state: You need to use the current
document position to know where on the state's "thread" you are.

Storing a state update in a variable (e.g.
`{let my-update = state("key").update(c => c * 2)}`) will have no effect
by itself. Only once you insert the variable `[#my-update]` somewhere
into the document content, the update will take effect — at the position
where it was inserted. You can also use `[#my-update]` multiple times at
different positions. Then, the update will take effect multiple times as
well.

In contrast to @state.get[`get`], @state.at[`at`], and
@state.final[`final`], this function does not require
@reference:context[context]. This is because, to create the state
update, we do not need to know where in the document we are. We only
need this information to resolve the state's value.
    #[func]
    pub fn update(

A value to update to or a function to update with.

- If given a non-function value, sets the state to that value.
- If given a function, that function receives the state's previous
  value and has to return the state's new value.

When updating the state based on its previous value, you should
prefer the function form instead of retrieving the previous value
from the @reference:context[context]. This allows the compiler to
resolve the final state efficiently, minimizing the number of
@reference:context:compiler-iterations[layout iterations] required.

In the following example, `{fill.update(f => not f)}` will paint odd
@list.item[items in the bullet list] as expected. However, if it's
replaced with `{context fill.update(not fill.get())}`, then layout
will not converge within 5 attempts, as each update will take one
additional iteration to propagate.

```example
#let fill = state("fill", false)

#show list.item: it => {
  fill.update(f => not f)
  context {
    set text(fill: fuchsia) if fill.get()
    it
  }
}

#lorem(5).split().map(list.item).join()
```
    update: StateUpdate,

An update to perform on a state.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum StateUpdate {

Set the state to the specified value.
    Set(Value),

Apply the given function to the state.
    Func(Func),

Executes an update of a state.
    #[elem(Construct, Locatable)]
    pub struct StateUpdateElem {

The key that identifies the state.
    #[required]
    key: Str,

The update to perform on the state.
    #[required]
    #[internal]
    update: StateUpdate,

Retrieves a state at a specific location.
    #[derive(Debug, Clone, PartialEq, Hash)]
    struct StateAtIntrospection(State, Location, Span);

Retrieves the final value of a state.
    #[derive(Debug, Clone, PartialEq, Hash)]
    struct StateFinalIntrospection(State, Span);

Produces the whole sequence of a state.

Due to memoization, this has to happen just once for all retrievals of the
same state, cutting down the number of computations from quadratic to
linear.
    fn sequence(

Memoized implementation of `sequence`.
    #[comemo::memoize]
    fn sequence_impl(

The warning when a state failed to converge.
    fn format_convergence_warning(


## introspection/tag.rs

Marks the start or end of a locatable element.
    #[derive(Clone, PartialEq, Hash)]
    pub enum Tag {

The stored element starts here.

Content placed in a tag **must** have a [`Location`] or there will be
panics.
    Start(Content, TagFlags),

The element with the given location and key hash ends here.

Note: The key hash is stored here instead of in `Start` simply to make
the two enum variants more balanced in size, keeping a `Tag`'s memory
size down. There are no semantic reasons for this.
    End(Location, u128, TagFlags),

Access the location of the tag.
    pub fn location(&self) -> Location {

Whether the element will be inserted into the
[`Introspector`](super::Introspector).
Either because it is [`Locatable`](super::Locatable), has been labelled,
or a location has been manually set.
    pub introspectable: bool,

Whether the element is [`Tagged`](super::Tagged).
    pub tagged: bool,

Holds a tag for a locatable element that was realized.

The `TagElem` is handled by all layouters. The held element becomes
available for introspection in the next compiler iteration.
    #[elem(Construct, Unlabellable)]
    pub struct TagElem {

The introspectable element.
    #[required]
    #[internal]
    pub tag: Tag,

Creates a tag element and directly packs it into type-erased content.
    pub fn packed(tag: Tag) -> Content {

