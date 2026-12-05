# Referencia: foundations

## foundations/args.rs

Captured arguments to a function.

Arguments are either _positional_ or _named,_ and can be accessed through
the @arguments.pos[`pos`], @arguments.named[`named`], and
@arguments.at[`at`] methods.

Additionally, named arguments can be accessed with @arguments.at[field
syntax] similar to @dictionary[dictionaries].

= Argument Sinks <argument-sinks>
Like built-in functions, custom functions can also take a variable number of
arguments. You can specify an _argument sink_ which collects all excess
arguments as `..sink`. The resulting `sink` value is of the `arguments`
type. It exposes methods to access the positional and named arguments.

```example
#let format(title, ..authors) = {
  let by = authors
    .pos()
    .join(", ", last: " and ")

  [*#title* \ _Written by #by;_]
}

#format("ArtosFlow", "Jane", "Joe")
```

= Spreading <spreading>
Inversely to an argument sink, you can _spread_ arguments, arrays and
dictionaries into a function call with the `..spread` operator:

```example
#let array = (2, 3, 5)
#calc.min(..array)
#let dict = (fill: blue)
#text(..dict)[Hello]
```
    #[ty(scope, cast, name = "arguments")]
    #[derive(Clone, Hash)]
    pub struct Args {

The callsite span for the function. This is not the span of the argument
list itself, but of the whole function call.
    pub span: Span,

The positional and named arguments.
    pub items: EcoVec<Arg>,

Create positional arguments from a span and values.
    pub fn new<T: IntoValue>(span: Span, values: impl IntoIterator<Item = T>) -> Self {

Attach a span to these arguments if they don't already have one.
    pub fn spanned(mut self, span: Span) -> Self {

Returns the number of remaining positional arguments.
    pub fn remaining(&self) -> usize {

Insert a positional argument at a specific index.
    pub fn insert(&mut self, index: usize, span: Span, value: Value) {

Push a positional argument.
    pub fn push(&mut self, span: Span, value: Value) {

Consume and cast the first positional argument if there is one.
    pub fn eat<T>(&mut self) -> SourceResult<Option<T>>

Consume n positional arguments if possible.
    pub fn consume(&mut self, n: usize) -> SourceResult<Vec<Arg>> {

Consume and cast the first positional argument.

Returns a `missing argument: {what}` error if no positional argument is
left.
    pub fn expect<T>(&mut self, what: &str) -> SourceResult<T>

The error message for missing arguments.
    fn missing_argument(&self, what: &str) -> SourceDiagnostic {

Find and consume the first castable positional argument.
    pub fn find<T>(&mut self) -> SourceResult<Option<T>>

Find and consume all castable positional arguments.
    pub fn all<T>(&mut self) -> SourceResult<Vec<T>>

Cast and remove the value for the given named argument, returning an
error if the conversion fails.
    pub fn named<T>(&mut self, name: &str) -> SourceResult<Option<T>>

Same as named, but with fallback to find.
    pub fn named_or_find<T>(&mut self, name: &str) -> SourceResult<Option<T>>

Take out all arguments into a new instance.
    pub fn take(&mut self) -> Self {

Return an "unexpected argument" error if there is any remaining
argument.
    pub fn finish(self) -> SourceResult<()> {

A key that can be used to get an argument: either the index of a positional
argument, or the name of a named argument.
    #[derive(Debug, Clone, Eq, PartialEq)]
    pub enum ArgumentKey {

Tests whether there is no positional nor named argument.
    pub fn is_empty(&self) -> bool {

Access a named argument as a field.
    pub fn field(&self, field: &str) -> StrResult<&Value> {

    #[scope]
Construct spreadable arguments in place.

This function behaves like `{let args(..sink) = sink}`.

```example
#let args = arguments(stroke: red, inset: 1em, [Body])
#box(..args)
```
    #[func(constructor)]
    pub fn construct(

The arguments to construct.
    #[external]
    #[variadic]
    arguments: Vec<Value>,

The number of arguments, positional or named.
    #[func(title = "Length")]
    pub fn len(&self) -> usize {

Returns the positional argument at the specified index, or the named
argument with the specified name.

If the key is an @int[integer], this is equivalent to first calling
@arguments.pos[`pos`] and then @array.at. If it is a @str[string], this
is equivalent to first calling @arguments.named[`named`] and then
@dictionary.at.

Named arguments can also be accessed with field syntax (e.g.
`{arguments(key: 42).key}`) if no default is needed. Unlike
@dictionary[dictionaries], fields on arguments cannot be modified.
    #[func]
    pub fn at(

The index or name of the argument to get.
    key: ArgumentKey,

A default value to return if the key is invalid.
    #[named]
    default: Option<Value>,

Returns the captured positional arguments as an array.
    #[func(name = "pos", title = "Positional")]
    pub fn to_pos(&self) -> Array {

Returns the captured named arguments as a dictionary.
    #[func(name = "named")]
    pub fn to_named(&self) -> Dict {

Produces a new `arguments` with only the arguments for which the value
passes the test.

```example
#{
  arguments(-1, a: 0, b: 1, 2)
    .filter(v => v > 0)
}
```
    #[func]
    pub fn filter(

The function to apply to each value. Must return a boolean.
    test: Func,

Produces a new `arguments` by transforming each argument value with the
passed function.

```example
#{
  arguments(0, a: 1, 2)
    .map(v => v + 1)
}
```
    #[func]
    pub fn map(

The function to apply to each value.
    mapper: Func,

An argument to a function call: `12` or `draw: false`.
    #[derive(Clone, Hash)]
    pub struct Arg {

The span of the whole argument.
    pub span: Span,

The name of the argument (`None` for positional arguments).
    pub name: Option<Str>,

The value of the argument.
    pub value: Spanned<Value>,

Things that can be used as arguments.
    pub trait IntoArgs {

Convert into arguments, attaching the `fallback` span in case `Self`
doesn't have a span.
    fn into_args(self, fallback: Span) -> Args;

The missing key access error message when no default was given.
    #[cold]
    fn missing_key_no_default(key: ArgumentKey) -> EcoString {


## foundations/array.rs

Create a new [`Array`] from values.
    #[macro_export]
    #[doc(hidden)]
    macro_rules! __array {

A sequence of values.

You can construct an array by enclosing a comma-separated sequence of values
in parentheses. The values do not have to be of the same type.

You can access and update array items with the `.at()` method. Indices are
zero-based and negative indices wrap around to the end of the array. You can
iterate over an array using a @reference:scripting:loops[for loop]. Arrays
can be added together with the `+` operator,
@reference:scripting:blocks[joined together] and multiplied with integers.

*Note:* An array of length one needs a trailing comma, as in `{(1,)}`. This
is to disambiguate from a simple parenthesized expressions like
`{(1 + 2) * 3}`. An empty array is written as `{()}`.

= Example <example>
```example
#let values = (1, 7, 4, -3, 2)

#values.at(0) \
#(values.at(0) = 3)
#values.at(-1) \
#values.find(calc.even) \
#values.filter(calc.odd) \
#values.map(calc.abs) \
#values.rev() \
#(1, (2, 3)).flatten() \
#(("A", "B", "C")
    .join(", ", last: " and "))
```
    #[ty(scope, cast)]
    #[derive(Default, Clone, PartialEq, Hash, Serialize, Deserialize)]
    #[serde(transparent)]
    pub struct Array(EcoVec<Value>);

Create a new, empty array.
    pub fn new() -> Self {

Creates a new vec, with a known capacity.
    pub fn with_capacity(capacity: usize) -> Self {

Return `true` if the length is 0.
    pub fn is_empty(&self) -> bool {

Extract a slice of the whole array.
    pub fn as_slice(&self) -> &[Value] {

Iterate over references to the contained values.
    pub fn iter(&self) -> std::slice::Iter<'_, Value> {

Mutably borrow the first value in the array.
    pub fn first_mut(&mut self) -> StrResult<&mut Value> {

Mutably borrow the last value in the array.
    pub fn last_mut(&mut self) -> StrResult<&mut Value> {

Mutably borrow the value at the given index.
    pub fn at_mut(&mut self, index: i64) -> StrResult<&mut Value> {

Resolve an index or throw an out of bounds error.
    fn locate(&self, index: i64, end_ok: bool) -> StrResult<usize> {

Resolve an index, if it is within bounds.

`index == len` is considered in bounds if and only if `end_ok` is true.
    fn locate_opt(&self, index: i64, end_ok: bool) -> Option<usize> {

Repeat this array `n` times.
    pub fn repeat(&self, n: usize) -> StrResult<Self> {

    #[scope]
Converts a value to an array.

Note that this function is only intended for conversion of a
collection-like value to an array, not for creation of an array from
individual items. Use the array syntax `(1, 2, 3)` (or `(1,)` for a
single-element array) instead.

```example
#let hi = "Hello 😃"
#array(bytes(hi))
```
    #[func(constructor)]
    pub fn construct(

The value that should be converted to an array.
    value: ToArray,

The number of values in the array.
    #[func(title = "Length")]
    pub fn len(&self) -> usize {

Returns the first item in the array. May be used on the left-hand side of
an assignment. Returns the default value if the array is empty or fails
with an error if no default value was specified.
    #[func]
    pub fn first(

A default value to return if the array is empty.
    #[named]
    default: Option<Value>,

Returns the last item in the array. May be used on the left-hand side of
an assignment. Returns the default value if the array is empty or fails
with an error if no default value was specified.
    #[func]
    pub fn last(

A default value to return if the array is empty.
    #[named]
    default: Option<Value>,

Returns the item at the specified index in the array. May be used on the
left-hand side of an assignment. Returns the default value if the index
is out of bounds or fails with an error if no default value was
specified.
    #[func]
    pub fn at(

The index at which to retrieve the item. If negative, indexes from
the back.
    index: i64,

A default value to return if the index is out of bounds.
    #[named]
    default: Option<Value>,

Adds a value to the end of the array.
    #[func]
    pub fn push(

The value to insert at the end of the array.
    value: Value,

Removes the last item from the array and returns it. Fails with an error
if the array is empty.
    #[func]
    pub fn pop(&mut self) -> StrResult<Value> {

Inserts a value into the array at the specified index, shifting all
subsequent elements to the right. Fails with an error if the index is
out of bounds.

To replace an element of an array, use @array.at[`at`].
    #[func]
    pub fn insert(

The index at which to insert the item. If negative, indexes from the
back.
    index: i64,

The value to insert into the array.
    value: Value,

Removes the value at the specified index from the array and return it.
    #[func]
    pub fn remove(

The index at which to remove the item. If negative, indexes from the
back.
    index: i64,

A default value to return if the index is out of bounds.
    #[named]
    default: Option<Value>,

Extracts a subslice of the array. Fails with an error if the start or
end index is out of bounds.
    #[func]
    pub fn slice(

The start index (inclusive). If negative, indexes from the back.
    start: i64,

The end index (exclusive). If omitted, the whole slice until the end
of the array is extracted. If negative, indexes from the back.
    #[default]
    end: Option<i64>,

The number of items to extract. This is equivalent to passing
`start + count` as the `end` position. Mutually exclusive with
`end`.
    #[named]
    count: Option<i64>,

Whether the array contains the specified value.

This method also has dedicated syntax: You can write `{2 in (1, 2, 3)}`
instead of `{(1, 2, 3).contains(2)}`.
    #[func]
    pub fn contains(

The value to search for.
    value: Value,

Searches for an item for which the given function returns `{true}` and
returns the first match or `{none}` if there is no match.
    #[func]
    pub fn find(

The function to apply to each item. Must return a boolean.
    searcher: Func,

Searches for an item for which the given function returns `{true}` and
returns the index of the first match or `{none}` if there is no match.
    #[func]
    pub fn position(

The function to apply to each item. Must return a boolean.

```example
#let values = (1, 7, 4, 6, 9)
#values.position(x => calc.even(x)) \
// Or equivalently:
#values.position(calc.even)
```
    searcher: Func,

Create an array consisting of a sequence of numbers.

If you pass just one positional parameter, it is interpreted as the
`end` of the range. If you pass two, they describe the `start` and `end`
of the range.

This function is available both in the array function's scope and
globally.

```example
#range(5) \
#range(2, 5) \
#range(20, step: 4) \
#range(21, step: 4) \
#range(5, 2, step: -1)
```
    #[func]
    pub fn range(

The start of the range (inclusive).
    #[external]
    #[default]
    start: i64,

The end of the range.
    #[external]
    end: i64,

Whether `end` is inclusive.

```example
#range(0, inclusive: true) \
#range(7, 10, inclusive: true) \
#range(-8, -4, inclusive: true) \
#range(-6, step: -2, inclusive: true)
```
    #[named]
    #[default(false)]
    inclusive: bool,

The distance between the generated numbers.
    #[named]
    #[default(NonZeroI64::new(1).unwrap())]
    step: NonZeroI64,

Produces a new array with only the items from the original one for which
the given function returns `{true}`.
    #[func]
    pub fn filter(

The function to apply to each item. Must return a boolean.
    test: Func,

Produces a new array in which all items from the original one were
transformed with the given function.
    #[func]
    pub fn map(

The function to apply to each item.
    mapper: Func,

Returns a new array with the values alongside their indices.

The returned array consists of `(index, value)` pairs in the form of
length-2 arrays. These can be
@reference:scripting:bindings[destructured] with a let binding or for
loop.

```example
#for (i, value) in ("A", "B", "C").enumerate() {
  [#i: #value \ ]
}

#("A", "B", "C").enumerate(start: 1)
```
    #[func]
    pub fn enumerate(

The index returned for the first pair of the returned list.
    #[named]
    #[default(0)]
    start: i64,

Zips the array with other arrays.

Returns an array of arrays, where the `i`th inner array contains all the
`i`th elements from each original array.

If the arrays to be zipped have different lengths, they are zipped up to
the last element of the shortest array and all remaining elements are
ignored.

This function is variadic, meaning that you can zip multiple arrays
together at once: `{(1, 2).zip(("A", "B"), (10, 20))}` yields
`{((1, "A", 10), (2, "B", 20))}`.
    #[func]
    pub fn zip(

Whether all arrays have to have the same length. For example,
`{(1, 2).zip((1, 2, 3), exact: true)}` produces an error.
    #[named]
    #[default(false)]
    exact: bool,

The arrays to zip with.
    #[external]
    #[variadic]
    others: Vec<Array>,

Folds all items into a single value using an accumulator function.

```example
#let array = (1, 2, 3, 4)
#array.fold(0, (acc, x) => acc + x)
```
    #[func]
    pub fn fold(

The initial value to start with.
    init: Value,

The folding function. Must have two parameters: One for the
accumulated value and one for an item.
    folder: Func,

Sums all items (works for all types that can be added).
    #[func]
    pub fn sum(

What to return if the array is empty. Must be set if the array can
be empty.
    #[named]
    default: Option<Value>,

Calculates the product of all items (works for all types that can be
multiplied).
    #[func]
    pub fn product(

What to return if the array is empty. Must be set if the array can
be empty.
    #[named]
    default: Option<Value>,

Whether the given function returns `{true}` for any item in the array.
    #[func]
    pub fn any(

The function to apply to each item. Must return a boolean.
    test: Func,

Whether the given function returns `{true}` for all items in the array.
    #[func]
    pub fn all(

The function to apply to each item. Must return a boolean.
    test: Func,

Combine all nested arrays into a single flat one.
    #[func]
    pub fn flatten(self) -> Array {

Return a new array with the same items, but in reverse order.
    #[func(title = "Reverse")]
    pub fn rev(self) -> Array {

Split the array at occurrences of the specified value.

```example
#(1, 1, 2, 3, 2, 4, 5).split(2)
```
    #[func]
    pub fn split(

The value to split at.
    at: Value,

Combine all items in the array into one.
    #[func]
    pub fn join(

A value to insert between each item of the array.
    #[default]
    separator: Option<Value>,

An alternative separator between the last two items.
    #[named]
    last: Option<Value>,

What to return if the array is empty.
    #[named]
    #[default]
    default: Option<Value>,

Returns an array with a copy of the separator value placed between
adjacent elements.

```example
#("A", "B", "C").intersperse("-")
```
    #[func]
    pub fn intersperse(

The value that will be placed between each adjacent element.
    separator: Value,

Splits an array into non-overlapping chunks, starting at the beginning,
ending with a single remainder chunk.

All chunks but the last have `chunk-size` elements. If `exact` is set to
`{true}`, the remainder is dropped if it contains less than `chunk-size`
elements.

```example
#let array = (1, 2, 3, 4, 5, 6, 7, 8)
#array.chunks(3) \
#array.chunks(3, exact: true)
```
    #[func]
    pub fn chunks(

How many elements each chunk may at most contain.
    chunk_size: NonZeroUsize,

Whether to discard the remainder if its size is less than
`chunk-size`.
    #[named]
    #[default(false)]
    exact: bool,

Returns sliding windows of `window-size` elements over an array.

If the array length is less than `window-size`, this will return an
empty array.

```example
#let array = (1, 2, 3, 4, 5, 6, 7, 8)
#array.windows(5)
```
    #[func]
    pub fn windows(

How many elements each window will contain.
    window_size: NonZeroUsize,

Return a sorted version of this array, optionally by a given key
function. The sorting algorithm used is stable.

Returns an error if a pair of values selected for comparison could not
be compared, or if the key or comparison function (if given) yield an
error.

To sort according to multiple criteria at once, e.g. in case of equality
between some criteria, the key function can return an array. The results
are in lexicographic order.

```example
#let array = (
  (a: 2, b: 4),
  (a: 1, b: 5),
  (a: 2, b: 3),
)
#array.sorted(key: it => (it.a, it.b))
```
    #[func]
    pub fn sorted(

If given, applies this function to each element in the array to
determine the keys to sort by.
    #[named]
    key: Option<Func>,

If given, uses this function to compare every two elements in the
array.

The function will receive two elements in the array for comparison,
and should return a boolean indicating their order: `{true}`
indicates that the elements are in order, while `{false}` indicates
that they should be swapped. To keep the sort stable, if the two
elements are equal, the function should return `{true}`.

If this function does not order the elements properly (e.g., by
returning `{false}` for both `{(x, y)}` and `{(y, x)}`, or for
`{(x, x)}`), the resulting array will be in unspecified order.

When used together with `key`, `by` will be passed the keys instead
of the elements.

```example
#(
  "sorted",
  "by",
  "decreasing",
  "length",
).sorted(
  key: s => s.len(),
  by: (l, r) => l >= r,
)
```
    #[named]
    by: Option<Func>,

Deduplicates all items in the array.

Returns a new array with all duplicate items removed. Only the first
element of each duplicate is kept.

```example
#(3, 3, 1, 2, 3).dedup()
```
    #[func(title = "Deduplicate")]
    pub fn dedup(

If given, applies this function to each element in the array to
determine the keys to deduplicate by.

```example
#("apple", "banana", " apple ").dedup(key: s => s.trim())
```
    #[named]
    key: Option<Func>,

Converts an array of pairs into a dictionary. The first value of each
pair is the key, the second the value.

If the same key occurs multiple times, the last value is selected.

```example
#(
  ("apples", 2),
  ("peaches", 3),
  ("apples", 5),
).to-dict()
```
    #[func]
    pub fn to_dict(self) -> StrResult<Dict> {

Reduces the elements to a single one, by repeatedly applying a reducing
operation.

If the array is empty, returns `{none}`, otherwise, returns the result
of the reduction.

The reducing function is a closure with two arguments: an "accumulator",
and an element.

For arrays with at least one element, this is the same as @array.fold
with the first element of the array as the initial accumulator value,
folding every subsequent element into it.

```example
#let array = (2, 1, 4, 3)
#array.reduce((acc, x) => calc.max(acc, x))
```
    #[func]
    pub fn reduce(

The reducing function. Must have two parameters: One for the
accumulated value and one for an item.
    reducer: Func,

A value that can be cast to bytes.
    pub struct ToArray(Array);

One element, or multiple provided as an array.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct OneOrMultiple<T>(pub Vec<T>);

The error message when the array is empty.
    #[cold]
    fn array_is_empty() -> EcoString {

The out of bounds access error message.
    #[cold]
    fn out_of_bounds(index: i64, len: usize) -> EcoString {

The out of bounds access error message when no default value was given.
    #[cold]
    fn out_of_bounds_no_default(index: i64, len: usize) -> EcoString {


## foundations/auto.rs

A value that indicates a smart default.

The auto type has exactly one value: `{auto}`.

Parameters that support the `{auto}` value have some smart default or
contextual behaviour. A good example is the @text.dir[text direction]
parameter. Setting it to `{auto}` lets Typst automatically determine the
direction from the @text.lang[text language].
    #[ty(cast, name = "auto")]
    #[derive(Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct AutoValue;

A value that can be automatically determined.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub enum Smart<T> {

The value should be determined smartly based on the circumstances.
    #[default]
    Auto,

A specific value.
    Custom(T),

Whether the value is `Auto`.
    pub fn is_auto(&self) -> bool {

Whether this holds a custom value.
    pub fn is_custom(&self) -> bool {

Whether this is a `Smart::Custom(x)` and `f(x)` is true.
    pub fn is_custom_and<F>(self, f: F) -> bool

Returns a `Smart<&T>` borrowing the inner `T`.
    pub fn as_ref(&self) -> Smart<&T> {

Returns a `Smart<&T::Target>`, derefercing the inner `T`.
    pub fn as_deref(&self) -> Smart<&T::Target>

Returns the contained custom value.

If the value is [`Smart::Auto`], returns `None`.

Equivalently, this just converts `Smart` to `Option`.
    pub fn custom(self) -> Option<T> {

Map the contained custom value with `f`.
    pub fn map<F, U>(self, f: F) -> Smart<U>

Map the contained custom value with `f` if it contains a custom value,
otherwise returns `default`.
    pub fn map_or<F, U>(self, default: U, f: F) -> U

Keeps `self` if it contains a custom value, otherwise returns `other`.
    pub fn or(self, other: Smart<T>) -> Self {

Keeps `self` if it contains a custom value, otherwise returns the
output of the given function.
    pub fn or_else<F>(self, f: F) -> Self

Returns `Auto` if `self` is `Auto`, otherwise calls the provided
function on the contained value and returns the result.
    pub fn and_then<F, U>(self, f: F) -> Smart<U>

Returns the contained custom value or a provided default value.
    pub fn unwrap_or(self, default: T) -> T {

Returns the contained custom value or computes a default value.
    pub fn unwrap_or_else<F>(self, f: F) -> T

Returns the contained custom value or the default value.
    pub fn unwrap_or_default(self) -> T

Removes a single level of nesting, returns `Auto` if the inner or outer value is `Auto`.
    pub fn flatten(self) -> Smart<T> {


## foundations/bool.rs

A type with two states.

The boolean type has two values: `{true}` and `{false}`. It denotes whether
something is active or enabled.

= Example <example>
```example
#false \
#true \
#(1 < 2)
```
    #[ty(cast, title = "Boolean")]
    type bool;


## foundations/bytes.rs

A sequence of bytes.

This is conceptually similar to an array of @int[integers] between `{0}` and
`{255}`, but represented much more efficiently. You can iterate over it
using a @reference:scripting:loops[for loop].

You can convert
- a @str[string] or an @array[array] of integers to bytes with the @bytes
  constructor
- bytes to a string with the @str constructor, with UTF-8 encoding
- bytes to an array of integers with the @array constructor

When @read[reading] data from a file, you can decide whether to load it as a
string or as raw bytes.

```example
#bytes((123, 160, 22, 0)) \
#bytes("Hello 😃")

#let data = read(
  "rhino.png",
  encoding: none,
)

// Magic bytes.
#array(data.slice(0, 4)) \
#str(data.slice(1, 4))
```
    #[ty(scope, cast)]
    #[derive(Clone, Hash)]
    pub struct Bytes(Arc<LazyHash<dyn Bytelike>>);

Create `Bytes` from anything byte-like.

The `data` type will directly back this bytes object. This means you can
e.g. pass `&'static [u8]` or `[u8; 8]` and no extra vector will be
allocated.

If the type is `Vec<u8>` and the `Bytes` are unique (i.e. not cloned),
the vector will be reused when mutating to the `Bytes`.

If your source type is a string, prefer [`Bytes::from_string`] to
directly use the UTF-8 encoded string data without any copying.
    pub fn new<T>(data: T) -> Self

Create `Bytes` from anything string-like, implicitly viewing the UTF-8
representation.

The `data` type will directly back this bytes object. This means you can
e.g. pass `String` or `EcoString` without any copying.
    pub fn from_string<T>(data: T) -> Self

Return `true` if the length is 0.
    pub fn is_empty(&self) -> bool {

Return a view into the bytes.
    pub fn as_slice(&self) -> &[u8] {

Try to view the bytes as an UTF-8 string.

If these bytes were created via `Bytes::from_string`, UTF-8 validation
is skipped.
    pub fn as_str(&self) -> Result<&str, Utf8Error> {

Attempts to take ownership of an underlying vector. If this is not
possible, returns a newly allocated vector with the byte data.

For the underlying allocation to be reused, the bytes must have been
created via [`Bytes::new`] from a [`Vec<u8>`] and the reference count
must be 1.
    pub fn into_vec(mut self) -> Vec<u8> {

Attempts to take ownership of an underlying string or byte vector. If
this is not possible, returns a newly allocated vector with the byte
data.

For the underlying allocation to be reused, the bytes must have been
created via [`Bytes::new`] from a [`Vec<u8>`] or via
[`Bytes::from_string`] from a [`String`] and the reference count must be
1.
    pub fn into_string(mut self) -> Result<String, IntoStringError> {

Try to turn the bytes into a `Str`.

- If these bytes were created via `Bytes::from_string::<Str>`, the
  string is cloned directly.
- If these bytes were created via `Bytes::from_string`, but from a
  different type of string, UTF-8 validation is still skipped.
    pub fn to_str(&self) -> Result<Str, Utf8Error> {

Try to produce line metadata for these bytes. Fails if the bytes are not
UTF-8 decodable.

If the bytes were created from a [`Source`] file via
[`Bytes::from_string`], the source file's line metadata is reused.
Otherwise, line metadata is computed with internal memoization.
    pub fn lines(&self) -> Result<Lines<String>, Utf8Error> {

Resolve an index or throw an out of bounds error.
    fn locate(&self, index: i64) -> StrResult<usize> {

Resolve an index, if it is within bounds.

`index == len` is considered in bounds.
    fn locate_opt(&self, index: i64) -> Option<usize> {

Try to access a vector this was built from via [`Bytes::new`].
    fn to_underlying_mut<T>(&mut self) -> Option<&mut T>

Try to access a string this was built from via [`Bytes::from_string`].
    fn to_underlying_string<T>(&self) -> Option<&T>

Try to mutably access a string this was built from via [`Bytes::from_string`].
    fn to_underlying_string_mut<T>(&mut self) -> Option<&mut T>

Access the inner `dyn Bytelike`.
    fn inner(&self) -> &dyn Bytelike {

    #[scope]
Converts a value to bytes.

- Strings are encoded in UTF-8.
- Arrays of integers between `{0}` and `{255}` are converted directly.
  The dedicated byte representation is much more efficient than the
  array representation and thus typically used for large byte buffers
  (e.g. image data).

```example
#bytes("Hello 😃") \
#bytes((123, 160, 22, 0))
```
    #[func(constructor)]
    pub fn construct(

The value that should be converted to bytes.
    value: ToBytes,

The length in bytes.
    #[func(title = "Length")]
    pub fn len(&self) -> usize {

Returns the byte at the specified index. Returns the default value if
the index is out of bounds or fails with an error if no default value
was specified.
    #[func]
    pub fn at(

The index at which to retrieve the byte.
    index: i64,

A default value to return if the index is out of bounds.
    #[named]
    default: Option<Value>,

Extracts a subslice of the bytes. Fails with an error if the start or
end index is out of bounds.
    #[func]
    pub fn slice(

The start index (inclusive).
    start: i64,

The end index (exclusive). If omitted, the whole slice until the end
is extracted.
    #[default]
    end: Option<i64>,

The number of items to extract. This is equivalent to passing
`start + count` as the `end` position. Mutually exclusive with
`end`.
    #[named]
    count: Option<i64>,

An error that can occur in [`Bytes::into_string`].
    #[derive(Debug)]
    pub struct IntoStringError {

Any type that can back a byte buffer.
    trait Bytelike: Any + Send + Sync {

Makes string-like objects usable with `Bytes`.
    struct StrWrapper<T>(T);

A value that can be cast to bytes.
    pub struct ToBytes(Bytes);

The out of bounds access error message.
    #[cold]
    fn out_of_bounds(index: i64, len: usize) -> EcoString {

The out of bounds access error message when no default value was given.
    #[cold]
    fn out_of_bounds_no_default(index: i64, len: usize) -> EcoString {

Round-tripping with lone ownership should retain the same string.
    #[test]
    fn test_bytes_into_string_lone() {

Round-tripping with shared ownership can yield a copy.
    #[test]
    fn test_bytes_into_string_shared() {

Vector can also be reused as string.
    #[test]
    fn test_bytes_into_string_from_vec() {

UTF-8 error should retain the original bytes if it's a vector that could
become a string.
    #[test]
    fn test_bytes_into_string_from_vec_error() {


## foundations/calc.rs

A module with calculation definitions.
    pub fn module() -> Module {

Calculates the absolute value of a numeric value.

```example
#calc.abs(-5) \
#calc.abs(5pt - 2cm) \
#calc.abs(2fr) \
#calc.abs(decimal("-342.440"))
```
    #[func(title = "Absolute")]
    pub fn abs(

The value whose absolute value to calculate.
    value: ToAbs,

A value of which the absolute value can be taken.
    pub struct ToAbs(Value);

Raises a value to some exponent.

```example
#calc.pow(2, 3) \
#calc.pow(decimal("2.5"), 2)
```
    #[func(title = "Power")]
    pub fn pow(

The base of the power.

If this is a @decimal, the exponent can only be an @int[integer].
    base: DecNum,

The exponent of the power.
    exponent: Spanned<Num>,

Raises a value to some exponent of $e$.

```example
#calc.exp(1)
```
    #[func(title = "Exponential")]
    pub fn exp(

The exponent of the power.
    exponent: Spanned<Num>,

Calculates the square root of a number.

```example
#calc.sqrt(16) \
#calc.sqrt(2.5)
```
    #[func(title = "Square Root")]
    pub fn sqrt(

The number whose square root to calculate. Must be non-negative.
    value: Spanned<Num>,

Calculates the real $n$#super[th] root of a number.

If the number is negative, then $n$ must be odd.

```example
#calc.root(16.0, 4) \
#calc.root(27.0, 3)
```
    #[func]
    pub fn root(

The expression to take the root of.
    radicand: f64,

The value of $n$.
    index: Spanned<i64>,

Calculates the sine of an angle.

When called with an integer or a float, they will be interpreted as radians.

```example
#calc.sin(1.5) \
#calc.sin(90deg)
```
    #[func(title = "Sine")]
    pub fn sin(

The angle whose sine to calculate.
    angle: AngleLike,

Calculates the cosine of an angle.

When called with an integer or a float, they will be interpreted as radians.

```example
#calc.cos(1.5) \
#calc.cos(90deg)
```
    #[func(title = "Cosine")]
    pub fn cos(

The angle whose cosine to calculate.
    angle: AngleLike,

Calculates the tangent of an angle.

When called with an integer or a float, they will be interpreted as radians.

```example
#calc.tan(1.5) \
#calc.tan(90deg)
```
    #[func(title = "Tangent")]
    pub fn tan(

The angle whose tangent to calculate.
    angle: AngleLike,

Calculates the arcsine of a number.

```example
#calc.asin(0) \
#calc.asin(1)
```
    #[func(title = "Arcsine")]
    pub fn asin(

The number whose arcsine to calculate. Must be between $-1$ and $1$.
    value: Spanned<Num>,

Calculates the arccosine of a number.

```example
#calc.acos(0) \
#calc.acos(1)
```
    #[func(title = "Arccosine")]
    pub fn acos(

The number whose arccosine to calculate. Must be between $-1$ and $1$.
    value: Spanned<Num>,

Calculates the arctangent of a number.

```example
#calc.atan(0) \
#calc.atan(1)
```
    #[func(title = "Arctangent")]
    pub fn atan(

The number whose arctangent to calculate.
    value: Num,

Calculates the four-quadrant arctangent of a coordinate.

The four-quadrant arctangent of $(x, y)$ is defined as the argument of the
complex number $x + i y$.

Returns an @angle between `{-180deg}` and `{180deg}`.

Note that this function accepts $(x, y)$, not $(y, x)$.

```example
#calc.atan2(1, 1) \
#calc.atan2(-2, -3)
```
    #[func(title = "Four-quadrant Arctangent")]
    pub fn atan2(

The $x$ coordinate.
    x: Num,

The $y$ coordinate.
    y: Num,

Calculates the hyperbolic sine of a hyperbolic angle.

The hyperbolic sine of $x$ is defined as follows:
$ (e^x - e^(-x)) / 2 $

```example
#calc.sinh(0) \
#calc.sinh(1.5)
```
    #[func(title = "Hyperbolic Sine")]
    pub fn sinh(

The hyperbolic angle whose hyperbolic sine to calculate.
    value: f64,

Calculates the hyperbolic cosine of a hyperbolic angle.

The hyperbolic cosine of $x$ is defined as follows:
$ (e^x + e^(-x)) / 2 $

```example
#calc.cosh(0) \
#calc.cosh(1.5)
```
    #[func(title = "Hyperbolic Cosine")]
    pub fn cosh(

The hyperbolic angle whose hyperbolic cosine to calculate.
    value: f64,

Calculates the hyperbolic tangent of a hyperbolic angle.

The hyperbolic tangent of $x$ is defined as follows:
$ (e^x - e^(-x)) / (e^x + e^(-x)) $

```example
#calc.tanh(0) \
#calc.tanh(1.5)
```
    #[func(title = "Hyperbolic Tangent")]
    pub fn tanh(

The hyperbolic angle whose hyperbolic tangent to calculate.
    value: f64,

Calculates the inverse hyperbolic sine of a number.

The inverse hyperbolic sine of $x$ is defined as follows:
$ ln(x + sqrt(x^2 + 1)) $

```example
#calc.asinh(0) \
#calc.asinh(1)
```
    #[func(title = "Inverse Hyperbolic Sine")]
    pub fn asinh(

The number whose inverse hyperbolic sine to calculate.
    value: f64,

Calculates the inverse hyperbolic cosine of a number.

The inverse hyperbolic cosine of $x$ is defined as follows:
$ ln(x + sqrt(x^2 - 1)) $

```example
#calc.acosh(1) \
#calc.acosh(2.5)
```
    #[func(title = "Inverse Hyperbolic Cosine")]
    pub fn acosh(

The number whose inverse hyperbolic cosine to calculate. Must be greater
than or equal to $1$.
    value: Spanned<f64>,

Calculates the inverse hyperbolic tangent of a number.

The inverse hyperbolic tangent of $x$ is defined as follows:
$ 1/2 ln((1 + x) / (1 - x)) $

```example
#calc.atanh(0) \
#calc.atanh(0.5)
```
    #[func(title = "Inverse Hyperbolic Tangent")]
    pub fn atanh(

The number whose inverse hyperbolic tangent to calculate. Must be
between $-1$ and $1$ (exclusive).
    value: Spanned<f64>,

Calculates the logarithm of a number.

If the base is not specified, the logarithm is calculated in base ten.

```example
#calc.log(100)
```
    #[func(title = "Logarithm")]
    pub fn log(

The number whose logarithm to calculate. Must be strictly positive.
    value: Spanned<Num>,

The base of the logarithm. May not be zero.
    #[named]
    #[default(Spanned::detached(10.0))]
    base: Spanned<f64>,

Calculates the natural logarithm of a number.

```example
#calc.ln(calc.e)
```
    #[func(title = "Natural Logarithm")]
    pub fn ln(

The number whose logarithm to calculate. Must be strictly positive.
    value: Spanned<Num>,

Applies the error function to a number.

The value of the error function at $x$ is defined as follows:
$ 2 / sqrt(pi) integral_0^x e^(-t^2) dif t $

```example
#calc.erf(0.2)
```
    #[func(title = "Error Function")]
    pub fn erf(

The number at which to calculate the error function.
    value: f64,

Calculates the factorial of a number.

```example
#calc.fact(5)
```
    #[func(title = "Factorial")]
    pub fn fact(

The number whose factorial to calculate. Must be non-negative.
    number: u64,

Calculates a permutation.

Returns the $k$-permutation of $n$, or the number of ways to choose $k$
items from a set of $n$ with regard to order, defined as follows:
$
  cases(
    0 quad &"if" k > n,
    (n!) / ((n - k)!) quad &"if" k <= n,
  )
$

```example
#calc.perm(5, 3)
```
    #[func(title = "Permutation")]
    pub fn perm(

The value of $n$: The number of items to choose from. Must be
non-negative.
    base: u64,

The value of $k$: The number of items to choose. Must be non-negative.
    numbers: u64,

Calculates the product of a range of numbers. Used to calculate
permutations. Returns None if the result is larger than `i64::MAX`
    fn fact_impl(start: u64, end: u64) -> Option<i64> {

Calculates a binomial coefficient.

Returns the $k$-combination of $n$, or the number of ways to choose $k$
items from a set of $n$ without regard to order, defined as follows:
$
  cases(
    (n!) / (k! (n - k)!) quad &"if" 0 <= k <= n,
    0 quad &"otherwise",
  )
$

```example
#calc.binom(10, 5)
```
    #[func(title = "Binomial")]
    pub fn binom(

The value of $n$: The numbers of items to choose from. Must be
non-negative.
    n: u64,

The value of $k$: The number of items to choose. Must be non-negative.
    k: u64,

Calculates a binomial coefficient, with `n` the upper coefficient and `k`
the lower coefficient. Returns `None` if the result is larger than
`i64::MAX`
    fn binom_impl(n: u64, k: u64) -> Option<i64> {

Calculates the greatest common divisor of two integers.

This will error if the result of integer division would be larger than the
maximum 64-bit signed integer.

```example
#calc.gcd(7, 42)
```
    #[func(title = "Greatest Common Divisor")]
    pub fn gcd(

The first integer.
    a: i64,

The second integer.
    b: i64,

Calculates the least common multiple of two integers.

```example
#calc.lcm(96, 13)
```
    #[func(title = "Least Common Multiple")]
    pub fn lcm(

The first integer.
    a: i64,

The second integer.
    b: i64,

Rounds a number down to the nearest integer.

If the number is already an integer, it is returned unchanged.

Note that this function will always return an @int[integer], and will error
if the resulting @float or @decimal is larger than the maximum 64-bit signed
integer or smaller than the minimum for that type.

```example
#calc.floor(500.1)
#assert(calc.floor(3) == 3)
#assert(calc.floor(3.14) == 3)
#assert(calc.floor(decimal("-3.14")) == -4)
```
    #[func]
    pub fn floor(

The number to round down.
    value: DecNum,

Rounds a number up to the nearest integer.

If the number is already an integer, it is returned unchanged.

Note that this function will always return an @int[integer], and will error
if the resulting @float or @decimal is larger than the maximum 64-bit signed
integer or smaller than the minimum for that type.

```example
#calc.ceil(500.1)
#assert(calc.ceil(3) == 3)
#assert(calc.ceil(3.14) == 4)
#assert(calc.ceil(decimal("-3.14")) == -3)
```
    #[func]
    pub fn ceil(

The number to round up.
    value: DecNum,

Returns the integer part of a number.

If the number is already an integer, it is returned unchanged.

Note that this function will always return an @int[integer], and will error
if the resulting @float or @decimal is larger than the maximum 64-bit signed
integer or smaller than the minimum for that type.

```example
#calc.trunc(15.9)
#assert(calc.trunc(3) == 3)
#assert(calc.trunc(-3.7) == -3)
#assert(calc.trunc(decimal("8493.12949582390")) == 8493)
```
    #[func(title = "Truncate")]
    pub fn trunc(

The number to truncate.
    value: DecNum,

Returns the fractional part of a number.

If the number is an integer, returns `0`.

```example
#calc.fract(-3.1)
#assert(calc.fract(3) == 0)
#assert(calc.fract(decimal("234.23949211")) == decimal("0.23949211"))
```
    #[func(title = "Fractional")]
    pub fn fract(

The number to truncate.
    value: DecNum,

Rounds a number to the nearest integer.

Half-integers are rounded away from zero.

Optionally, a number of decimal places can be specified. If negative, its
absolute value will indicate the amount of significant integer digits to
remove before the decimal point.

Note that this function will return the same type as the operand. That is,
applying `round` to a @float will return a `float`, and to a @decimal,
another `decimal`. You may explicitly convert the output of this function to
an integer with @int, but note that such a conversion will error if the
`float` or `decimal` is larger than the maximum 64-bit signed integer or
smaller than the minimum integer.

In addition, this function can error if there is an attempt to round beyond
the maximum or minimum integer or `decimal`. If the number is a `float`,
such an attempt will cause `{float.inf}` or `{-float.inf}` to be returned
for maximum and minimum respectively.

```example
#calc.round(3.1415, digits: 2)
#assert(calc.round(3) == 3)
#assert(calc.round(3.14) == 3)
#assert(calc.round(3.5) == 4.0)
#assert(calc.round(3333.45, digits: -2) == 3300.0)
#assert(calc.round(-48953.45, digits: -3) == -49000.0)
#assert(calc.round(3333, digits: -2) == 3300)
#assert(calc.round(-48953, digits: -3) == -49000)
#assert(calc.round(decimal("-6.5")) == decimal("-7"))
#assert(calc.round(decimal("7.123456789"), digits: 6) == decimal("7.123457"))
#assert(calc.round(decimal("3333.45"), digits: -2) == decimal("3300"))
#assert(calc.round(decimal("-48953.45"), digits: -3) == decimal("-49000"))
```
    #[func]
    pub fn round(

The number to round.
    value: DecNum,

If positive, the number of decimal places.

If negative, the number of significant integer digits that should be
removed before the decimal point.
    #[named]
    #[default(0)]
    digits: i64,

Clamps a number between a minimum and maximum value.

```example
#calc.clamp(5, 0, 4)
#assert(calc.clamp(5, 0, 10) == 5)
#assert(calc.clamp(5, 6, 10) == 6)
#assert(calc.clamp(decimal("5.45"), 2, decimal("45.9")) == decimal("5.45"))
#assert(calc.clamp(decimal("5.45"), decimal("6.75"), 12) == decimal("6.75"))
```
    #[func]
    pub fn clamp(

The number to clamp.
    value: DecNum,

The inclusive minimum value.
    min: DecNum,

The inclusive maximum value.
    max: Spanned<DecNum>,

Determines the minimum of a sequence of values.

```example
#calc.min(1, -3, -5, 20, 3, 6) \
#calc.min("typst", "is", "cool")
```
    #[func(title = "Minimum")]
    pub fn min(

The sequence of values from which to extract the minimum. Must not be
empty.
    #[variadic]
    values: Vec<Spanned<Value>>,

Determines the maximum of a sequence of values.

```example
#calc.max(1, -3, -5, 20, 3, 6) \
#calc.max("typst", "is", "cool")
```
    #[func(title = "Maximum")]
    pub fn max(

The sequence of values from which to extract the maximum. Must not be
empty.
    #[variadic]
    values: Vec<Spanned<Value>>,

Find the minimum or maximum of a sequence of values.
    fn minmax(

Determines whether an integer is even.

```example
#calc.even(4) \
#calc.even(5) \
#range(10).filter(calc.even)
```
    #[func]
    pub fn even(

The number to check for evenness.
    value: i64,

Determines whether an integer is odd.

```example
#calc.odd(4) \
#calc.odd(5) \
#range(10).filter(calc.odd)
```
    #[func]
    pub fn odd(

The number to check for oddness.
    value: i64,

Calculates the remainder of two numbers.

The value `calc.rem(x, y)` always has the same sign as `x`, and is smaller
in magnitude than `y`.

This can error if given a @decimal input and the dividend is too small in
magnitude compared to the divisor.

```example
#calc.rem(7, 3) \
#calc.rem(7, -3) \
#calc.rem(-7, 3) \
#calc.rem(-7, -3) \
#calc.rem(1.75, 0.5)
```
    #[func(title = "Remainder")]
    pub fn rem(

The dividend of the remainder.
    dividend: DecNum,

The divisor of the remainder.
    divisor: Spanned<DecNum>,

Performs euclidean division of two numbers.

The result of this computation is that of a division rounded to the integer
`{n}` such that the dividend is greater than or equal to `{n}` times the
divisor.

This can error if the resulting number is larger than the maximum value or
smaller than the minimum value for its type.

```example
#calc.div-euclid(7, 3) \
#calc.div-euclid(7, -3) \
#calc.div-euclid(-7, 3) \
#calc.div-euclid(-7, -3) \
#calc.div-euclid(1.75, 0.5) \
#calc.div-euclid(decimal("1.75"), decimal("0.5"))
```
    #[func(title = "Euclidean Division")]
    pub fn div_euclid(

The dividend of the division.
    dividend: DecNum,

The divisor of the division.
    divisor: Spanned<DecNum>,

This calculates the least nonnegative remainder of a division.

Warning: Due to a floating point round-off error, the remainder may equal
the absolute value of the divisor if the dividend is much smaller in
magnitude than the divisor and the dividend is negative. This only applies
for floating point inputs.

In addition, this can error if given a @decimal input and the dividend is
too small in magnitude compared to the divisor.

```example
#calc.rem-euclid(7, 3) \
#calc.rem-euclid(7, -3) \
#calc.rem-euclid(-7, 3) \
#calc.rem-euclid(-7, -3) \
#calc.rem-euclid(1.75, 0.5) \
#calc.rem-euclid(decimal("1.75"), decimal("0.5"))
```
    #[func(title = "Euclidean Remainder", keywords = ["modulo", "modulus"])]
    pub fn rem_euclid(

The dividend of the remainder.
    dividend: DecNum,

The divisor of the remainder.
    divisor: Spanned<DecNum>,

Calculates the quotient (floored division) of two numbers.

Note that this function will always return an @int[integer], and will error
if the resulting number is larger than the maximum 64-bit signed integer or
smaller than the minimum for that type.

```example
$ "quo"(a, b) &= floor(a/b) \
  "quo"(14, 5) &= #calc.quo(14, 5) \
  "quo"(3.46, 0.5) &= #calc.quo(3.46, 0.5) $
```
    #[func(title = "Quotient")]
    pub fn quo(

The dividend of the quotient.
    dividend: DecNum,

The divisor of the quotient.
    divisor: Spanned<DecNum>,

Calculates the $p$-norm of a sequence of values.

The $p$-norm of $x_1, ..., x_n$ is defined as follows:
$
  cases(
    (sum_(i=1)^n abs(x_i)^p)^frac(style: "horizontal", 1, p)
      quad &"if" 0 < p < +oo,
    max_(i=1)^n abs(x_i) quad &"if" p = +oo,
  )
$

```example
#calc.norm(1, 2, -3, 0.5) \
#calc.norm(p: 3, 1, 2)
```
    #[func(title = "𝑝-Norm")]
    pub fn norm(

The value of $p$. Must be greater than zero.

The default value of `{2.0}` corresponds to the Euclidean norm:
$ sqrt(sum_(i=1)^n x_i^2) $
    #[named]
    #[default(Spanned::detached(2.0))]
    p: Spanned<f64>,

The sequence of values to calculate the $p$-norm of. Returns `{0.0}`
if empty.
    #[variadic]
    values: Vec<f64>,

A value which can be passed to functions that work with integers and floats.
    #[derive(Debug, Copy, Clone)]
    pub enum Num {

A value which can be passed to functions that work with integers, floats,
and decimals.
    #[derive(Debug, Copy, Clone)]
    pub enum DecNum {

Checks if this number is equivalent to zero.
    fn is_zero(self) -> bool {

If this `DecNum` holds an integer or float, returns a float.
Otherwise, returns `None`.
    fn float(self) -> Option<f64> {

If this `DecNum` holds an integer or decimal, returns a decimal.
Otherwise, returns `None`.
    fn decimal(self) -> Option<Decimal> {

Tries to apply a function to two decimal or numeric arguments.

Fails with `None` if one is a float and the other is a decimal.
    fn apply2<T>(

Tries to apply a function to three decimal or numeric arguments.

Fails with `None` if one is a float and the other is a decimal.
    fn apply3(

A value that can be passed to a trigonometric function.
    pub enum AngleLike {

The error message when the result is too large to be represented.
    #[cold]
    fn too_large() -> &'static str {

The hinted error message when trying to apply an operation to decimal and
float operands.
    #[cold]
    fn cant_apply_to_decimal_and_float() -> HintedString {


## foundations/cast.rs

Determine details of a type.

Type casting works as follows:
- [`Reflect for T`](Reflect) describes the possible Typst values for `T`
  (for documentation and autocomplete).
- [`IntoValue for T`](IntoValue) is for conversion from `T -> Value`
  (infallible)
- [`FromValue for T`](FromValue) is for conversion from `Value -> T`
  (fallible).

We can't use `TryFrom<Value>` due to conflicting impls. We could use
`From<T> for Value`, but that inverses the impl and leads to tons of
`.into()` all over the place that become hard to decipher.
    pub trait Reflect {

Describe what can be cast into this value.
    fn input() -> CastInfo;

Describe what this value can be cast into.
    fn output() -> CastInfo;

Whether the given value can be converted to `T`.

This exists for performance. The check could also be done through the
[`CastInfo`], but it would be much more expensive (heap allocation +
dynamic checks instead of optimized machine code for each type).
    fn castable(value: &Value) -> bool;

Produce an error message for an unacceptable value type.

```ignore
assert_eq!(
  <i64 as Reflect>::error(&Value::None),
  "expected integer, found none",
);
```
    fn error(found: &Value) -> HintedString {

Cast a Rust type into a Typst [`Value`].

See also: [`Reflect`].
    pub trait IntoValue {

Cast this type into a value.
    fn into_value(self) -> Value;

Cast a Rust type or result into a [`SourceResult<Value>`].

Converts `T`, [`StrResult<T>`], or [`SourceResult<T>`] into
[`SourceResult<Value>`] by `Ok`-wrapping or adding span information.
    pub trait IntoResult {

Cast this type into a value.
    fn into_result(self, span: Span) -> SourceResult<Value>;

Try to cast a Typst [`Value`] into a Rust type.

See also: [`Reflect`].
    pub trait FromValue<V = Value>: Sized + Reflect {

Try to cast the value into an instance of `Self`.
    fn from_value(value: V) -> HintedStrResult<Self>;

Describes a possible value for a cast.
    #[derive(Debug, Clone, PartialEq, PartialOrd, Hash)]
    pub enum CastInfo {

Any value is okay.
    Any,

A specific value, plus short documentation for that value.
    Value(Value, &'static str),

Any value of a type.
    Type(Type),

Multiple alternatives.
    Union(Vec<Self>),

Produce an error message describing what was expected and what was
found.
    pub fn error(&self, found: &Value) -> HintedString {

Walk all contained non-union infos.
    pub fn walk<F>(&self, mut f: F)

A container for an argument.
    pub trait Container {

The contained type.
    type Inner;

An uninhabitable type.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Never {}

Evaluate as markup, as in a Typst file.
    "markup" => SyntaxMode::Markup,

Evaluate as math, as in an equation.
    "math" => SyntaxMode::Math,

Evaluate as code, as after a hash.
    "code" => SyntaxMode::Code,

The default class for non-special things.
    "normal" => MathClass::Normal,

Punctuation, e.g. a comma.
    "punctuation" => MathClass::Punctuation,

An opening delimiter, e.g. `(`.
    "opening" => MathClass::Opening,

A closing delimiter, e.g. `)`.
    "closing" => MathClass::Closing,

A delimiter that is the same on both sides, e.g. `|`.
    "fence" => MathClass::Fence,

A large operator like `sum`.

If the body is a single glyph, this class vertically centers it on the
math axis (where the fraction line sits) and stretches it vertically
when in @math.display[`display`] style.
    "large" => MathClass::Large,

A relation like `=` or `prec`.
    "relation" => MathClass::Relation,

A unary operator like `not`.
    "unary" => MathClass::Unary,

A binary operator like `times`.
    "binary" => MathClass::Binary,

An operator that can be both unary or binary like `+`.
    "vary" => MathClass::Vary,

A type that contains a user-visible source portion and something that is
derived from it, but not user-visible.

An example usage would be `source` being a `DataSource` and `derived` a
TextMate theme parsed from it. With `Derived`, we can store both parts in
the `RawElem::theme` field and get automatic nice `Reflect` and `IntoValue`
impls.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Derived<S, D> {

The source portion.
    pub source: S,

The derived portion.
    pub derived: D,

Create a new instance from the `source` and the `derived` data.
    pub fn new(source: S, derived: D) -> Self {


## foundations/content/element.rs

A document element.
    #[derive(Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Element(Static<ContentVtable>);

Get the element for `T`.
    pub const fn of<T: NativeElement>() -> Self {

Get the element for `T`.
    pub const fn from_vtable(vtable: &'static ContentVtable) -> Self {

The element's normal name (e.g. `enum`).
    pub fn name(self) -> &'static str {

The element's title case name, for use in documentation
(e.g. `Numbered List`).
    pub fn title(&self) -> &'static str {

Documentation for the element (as Markdown).
    pub fn docs(&self) -> &'static str {

Where the element is defined in the Rust source code.
    pub fn def_site(&self) -> DefSite {

Search keywords for the element.
    pub fn keywords(&self) -> &'static [&'static str] {

Construct an instance of this element.
    pub fn construct(

Execute the set rule for the element and return the resulting style map.
    pub fn set(self, engine: &mut Engine, mut args: Args) -> SourceResult<Styles> {

Whether the element has the given capability.
    pub fn can<C>(self) -> bool

Whether the element has the given capability where the capability is
given by a `TypeId`.
    pub fn can_type_id(self, type_id: TypeId) -> bool {

Create a selector for this element.
    pub fn select(self) -> Selector {

Create a selector for this element, filtering for those that
[fields](crate::foundations::Content::field) match the given argument.
    pub fn where_(self, fields: SmallVec<[(u8, Value); 1]>) -> Selector {

The element's associated scope of sub-definition.
    pub fn scope(&self) -> &'static Scope {

Details about the element's fields.
    pub fn params(&self) -> &'static [NativeParamInfo] {

Extract the field ID for the given field name.
    pub fn field_id(&self, name: &str) -> Option<u8> {

Extract the field name for the given field ID.
    pub fn field_name(&self, id: u8) -> Option<&'static str> {

Extract the value of the field for the given field ID and style chain.
    pub fn field_from_styles(

The element's local name, if any.
    pub fn local_name(&self, lang: Lang, region: Option<Region>) -> Option<&'static str> {

Retrieves the element's vtable for dynamic dispatch.
    pub(super) fn vtable(&self) -> &'static ContentVtable {

Lazily initialized data for an element.
    #[derive(Default)]
    pub struct LazyElementStore {

Create an empty store.
    pub const fn new() -> Self {

A Typst element that is defined by a native Rust type.

# Safety
`ELEM` must hold the correct `Element` for `Self`.
    pub unsafe trait NativeElement:

The associated element.
    const ELEM: Element;

Pack the element into type-erased content.
    fn pack(self) -> Content {

An element's constructor function.
    pub trait Construct {

Construct an element from the arguments.

This is passed only the arguments that remain after execution of the
element's set rule.
    fn construct(engine: &mut Engine, args: &mut Args) -> SourceResult<Content>

An element's set rule.
    pub trait Set {

Parse relevant arguments into style properties for this element.
    fn set(engine: &mut Engine, args: &mut Args) -> SourceResult<Styles>

Synthesize fields on an element. This happens before execution of any show
rule.
    pub trait Synthesize {

Prepare the element for show rule application.
    fn synthesize(&mut self, engine: &mut Engine, styles: StyleChain)

Defines built-in show set rules for an element.

This is a bit more powerful than a user-defined show-set because it can
access the element's fields.
    pub trait ShowSet {

Finalize the fully realized form of the element. Use this for effects
that should work even in the face of a user-defined show rule.
    fn show_set(&self, styles: StyleChain) -> Styles;

Tries to extract the plain-text representation of the element.
    pub trait PlainText {

Write this element's plain text into the given buffer.
    fn plain_text(&self, text: &mut EcoString);


## foundations/content/field.rs

An accessor for the `I`-th field of the element `E`. Values of this type are
generated for each field of an element can be used to interact with this
field programmatically, for example to access the style chain, as in
`styles.get(TextElem::size)`.
    #[derive(Copy, Clone)]
    pub struct Field<E: NativeElement, const I: u8>(pub PhantomData<E>);

Creates a new zero-sized accessor.
    pub const fn new() -> Self {

The index of the projected field.
    pub const fn index(self) -> u8 {

Creates a dynamic property instance for this field.

Prefer [`Content::set`] or
[`Styles::set`](crate::foundations::Styles::set) when working with
existing content or style value.
    pub fn set(self, value: E::Type) -> Property

A field that is present on every instance of the element.
    pub trait RequiredField<const I: u8>: NativeElement {

Metadata and routines for a [`RequiredField`].
    pub struct RequiredFieldData<E: RequiredField<I>, const I: u8> {

Creates the data from its parts. This is called in the `#[elem]` macro.
    pub const fn new(

Creates the vtable for a `#[required]` field.
    pub const fn vtable() -> FieldVtable<Packed<E>>

Creates the vtable for a `#[variadic]` field.
    pub const fn vtable_variadic() -> FieldVtable<Packed<E>>

A field that is initially unset, but may be set through a
[`Synthesize`](crate::foundations::Synthesize) implementation.
    pub trait SynthesizedField<const I: u8>: NativeElement {

Metadata and routines for a [`SynthesizedField`].
    pub struct SynthesizedFieldData<E: SynthesizedField<I>, const I: u8> {

Creates the data from its parts. This is called in the `#[elem]` macro.
    pub const fn new(

Creates type-erased metadata and routines for a `#[synthesized]` field.
    pub const fn vtable() -> FieldVtable<Packed<E>>

A field that is not actually there. It's only visible in the docs.
    pub trait ExternalField<const I: u8>: NativeElement {

Metadata for an [`ExternalField`].
    pub struct ExternalFieldData<E: ExternalField<I>, const I: u8> {

Creates the data from its parts. This is called in the `#[elem]` macro.
    pub const fn new(

Creates type-erased metadata and routines for an `#[external]` field.
    pub const fn vtable() -> FieldVtable<Packed<E>>

A field that has a default value and can be configured via a set rule, but
can also present on elements and be present in the constructor.
    pub trait SettableField<const I: u8>: NativeElement {

Metadata and routines for a [`SettableField`].
    pub struct SettableFieldData<E: SettableField<I>, const I: u8> {

Creates the data from its parts. This is called in the `#[elem]` macro.
    #[expect(clippy::too_many_arguments)]
    pub const fn new(

Ensures that the property is folded on every access. See the
documentation of the [`Fold`] trait for more details.
    pub const fn with_fold(mut self) -> Self

Creates type-erased metadata and routines for a normal settable field.
    pub const fn vtable() -> FieldVtable<Packed<E>>

A field that has a default value and can be configured via a set rule, but
is never present on elements.

This is provided for all `SettableField` impls through a blanket impl. In
the case of `#[ghost]` fields, which only live in the style chain and not in
elements, it is also implemented manually.
    pub trait SettableProperty<const I: u8>: NativeElement {

Produces an instance of the property's default value.
    fn default() -> Self::Type {

Produces a static reference to this property's default value.
    fn default_ref() -> &'static Self::Type {

Metadata and routines for a [`SettableProperty`].
    pub struct SettablePropertyData<E: SettableProperty<I>, const I: u8> {

Creates the data from its parts. This is called in the `#[elem]` macro.
    pub const fn new(

Ensures that the property is folded on every access. See the
documentation of the [`Fold`] trait for more details.
    pub const fn with_fold(self) -> Self

Creates type-erased metadata and routines for a `#[ghost]` field.
    pub const fn vtable() -> FieldVtable<Packed<E>>

A settable property that can be accessed by reference (because it is not
folded).
    pub trait RefableProperty<const I: u8>: SettableProperty<I> {}

A settable field of an element.

The field can be in two states: Unset or present.

See [`StyleChain`] for more details about the available accessor methods.
    #[derive(Copy, Clone, Hash)]
    pub struct Settable<E: NativeElement, const I: u8>(Option<E::Type>)

Creates a new unset instance.
    pub fn new() -> Self {

Sets the instance to a value.
    pub fn set(&mut self, value: E::Type) {

Clears the value from the instance.
    pub fn unset(&mut self) {

Views the type as an [`Option`] which is `Some` if the type is set
and `None` if it is unset.
    pub fn as_option(&self) -> &Option<E::Type> {

Views the type as a mutable [`Option`].
    pub fn as_option_mut(&mut self) -> &mut Option<E::Type> {

Whether the field is set.
    pub fn is_set(&self) -> bool {

Retrieves the value given styles. The styles are used if the value is
unset.
    pub fn get(&self, styles: StyleChain) -> E::Type

Retrieves and clones the value given styles. The styles are used if the
value is unset or if it needs folding.
    pub fn get_cloned(&self, styles: StyleChain) -> E::Type {

Retrieves a reference to the value given styles. The styles are used if
the value is unset.
    pub fn get_ref<'a>(&'a self, styles: StyleChain<'a>) -> &'a E::Type

Retrieves the value and then immediately [resolves](Resolve) it.
    pub fn resolve(&self, styles: StyleChain) -> <E::Type as Resolve>::Output

Copies the field (if any) into the given styles.
    pub fn copy_into(&self, styles: &mut Styles)

An error arising when trying to access a field of content.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum FieldAccessError {

Formats the error message given the content and the field name.
    #[cold]
    pub fn message(self, content: &Content, field: &str) -> EcoString {

Formats the error message for an `at` calls without a default value.
    #[cold]
    pub fn message_no_default(self, content: &Content, field: &str) -> EcoString {


## foundations/content/mod.rs

A piece of document content.

This type is at the heart of Typst. All markup you write and most
@function[functions] you call produce content values. You can create a
content value by enclosing markup in square brackets. This is also how you
pass content to functions.

= Example <example>
```example
Type of *Hello!* is
#type([*Hello!*])
```

Content can be added with the `+` operator,
@reference:scripting:blocks[joined together] and multiplied with integers.
Wherever content is expected, you can also pass a @str[string] or `{none}`.

= Representation <representation>
Content consists of elements with fields. When constructing an element with
its _element function,_ you provide these fields as arguments and when you
have a content value, you can access its fields with
@reference:scripting:fields[field access syntax].

Some fields are required: These must be provided when constructing an
element and as a consequence, they are always available through field access
on content of that type. Required fields are marked as such in the
documentation.

Most fields are optional: Like required fields, they can be passed to the
element function to configure them for a single element. However, these can
also be configured with @reference:styling:set-rules[set rules] to apply
them to all elements within a scope. Optional fields are only available with
field access syntax when they were explicitly passed to the element
function, not when they result from a set rule.

Each element has a default appearance. However, you can also completely
customize its appearance with a @reference:styling:show-rules[show rule].
The show rule is passed the element. It can access the element's field and
produce arbitrary content from it.

In the web app, you can hover over a content variable to see exactly which
elements the content is composed of and what fields they have.
Alternatively, you can inspect the output of the @repr function.
    #[ty(scope, cast)]
    #[derive(Clone, PartialEq, Hash)]
    #[repr(transparent)]
    pub struct Content(raw::RawContent);

Creates a new content from an element.
    pub fn new<T: NativeElement>(elem: T) -> Self {

Creates a empty sequence content.
    pub fn empty() -> Self {

Get the element of this content.
    pub fn elem(&self) -> Element {

Get the span of the content.
    pub fn span(&self) -> Span {

Set the span of the content.
    pub fn spanned(mut self, span: Span) -> Self {

Get the label of the content.
    pub fn label(&self) -> Option<Label> {

Attach a label to the content.
    pub fn labelled(mut self, label: Label) -> Self {

Set the label of the content.
    pub fn set_label(&mut self, label: Label) {

Assigns a location to the content.

This identifies the content and e.g. makes it linkable by
`.linked(Destination::Location(loc))`.

Useful in combination with [`Location::variant`].
    pub fn located(mut self, loc: Location) -> Self {

Set the location of the content.
    pub fn set_location(&mut self, location: Location) {

Check whether a show rule recipe is disabled.
    pub fn is_guarded(&self, index: RecipeIndex) -> bool {

Disable a show rule recipe.
    pub fn guarded(mut self, index: RecipeIndex) -> Self {

Whether this content has already been prepared.
    pub fn is_prepared(&self) -> bool {

Mark this content as prepared.
    pub fn mark_prepared(&mut self) {

Get a field by ID.

This is the preferred way to access fields. However, you can only use it
if you have set the field IDs yourself or are using the field IDs
generated by the `#[elem]` macro.
    pub fn get(

Get a field by name.

If you have access to the field IDs of the element, use [`Self::get`]
instead.
    pub fn get_by_name(&self, name: &str) -> Result<Value, FieldAccessError> {

Get a field by ID, returning a missing field error if it does not exist.

This is the preferred way to access fields. However, you can only use it
if you have set the field IDs yourself or are using the field IDs
generated by the `#[elem]` macro.
    pub fn field(&self, id: u8) -> StrResult<Value> {

Get a field by name, returning a missing field error if it does not
exist.

If you have access to the field IDs of the element, use [`Self::field`]
instead.
    pub fn field_by_name(&self, name: &str) -> StrResult<Value> {

Resolve all fields with the styles and save them in-place.
    pub fn materialize(&mut self, styles: StyleChain) {

Create a new sequence element from multiples elements.
    pub fn sequence(iter: impl IntoIterator<Item = Self>) -> Self {

Whether the contained element is of type `T`.
    pub fn is<T: NativeElement>(&self) -> bool {

Downcasts the element to a packed value.
    pub fn to_packed<T: NativeElement>(&self) -> Option<&Packed<T>> {

Downcasts the element to a mutable packed value.
    pub fn to_packed_mut<T: NativeElement>(&mut self) -> Option<&mut Packed<T>> {

Downcasts the element into an owned packed value.
    pub fn into_packed<T: NativeElement>(self) -> Result<Packed<T>, Self> {

Extract the raw underlying element.
    pub fn unpack<T: NativeElement>(self) -> Result<T, Self> {

Whether the contained element has the given capability.
    pub fn can<C>(&self) -> bool

Cast to a trait object if the contained element has the given
capability.
    pub fn with<C>(&self) -> Option<&C>

Cast to a mutable trait object if the contained element has the given
capability.
    pub fn with_mut<C>(&mut self) -> Option<&mut C>

Whether the content is an empty sequence.
    pub fn is_empty(&self) -> bool {

Also auto expands sequence of sequences into flat sequence
    pub fn sequence_recursive_for_each<'a>(&'a self, f: &mut impl FnMut(&'a Self)) {

Style this content with a recipe, eagerly applying it if possible.
    pub fn styled_with_recipe(

Repeat this content `count` times.
    pub fn repeat(&self, count: usize) -> Self {

Sets a style property on the content.
    pub fn set<E, const I: u8>(self, field: Field<E, I>, value: E::Type) -> Self

Style this content with a style entry.
    pub fn styled(mut self, style: impl Into<Style>) -> Self {

Style this content with a full style map.
    pub fn styled_with_map(mut self, styles: Styles) -> Self {

Style this content with a full style map in-place.
    pub fn style_in_place(&mut self, styles: Styles) {

Queries the content tree for the first element that match the given
selector.

This is a *naive hack* because contextual content and elements produced
in `show` rules will not be included in the results. It's used should
be avoided.
    pub fn query_first_naive(&self, selector: &Selector) -> Option<Content> {

Extracts the plain text of this content.
    pub fn plain_text(&self) -> EcoString {

Traverse this content.
    pub fn traverse<F, B>(&self, f: &mut F) -> ControlFlow<B>

Walks a given value to find any content that matches the selector.

Returns early if the function gives `ControlFlow::Break`.
    fn walk_value<F, B>(value: Value, f: &mut F) -> ControlFlow<B>

Strongly emphasize this content.
    pub fn strong(self) -> Self {

Emphasize this content.
    pub fn emph(self) -> Self {

Underline this content.
    pub fn underlined(self) -> Self {

Link the content somewhere.
    pub fn linked(self, dest: Destination, alt: Option<EcoString>) -> Self {

Set alignments for this content.
    pub fn aligned(self, align: Alignment) -> Self {

Pad this content at the sides.
    pub fn padded(self, padding: Sides<Rel<Length>>) -> Self {

Transform this content's contents without affecting layout.
    pub fn moved(self, delta: Axes<Rel<Length>>) -> Self {

Mark content as a PDF artifact.
    pub fn artifact(self, kind: ArtifactKind) -> Self {

    #[scope]
The content's element function. This function can be used to create the
element contained in this content. It can be used in set and show rules
for the element. Can be compared with global functions to check whether
you have a specific kind of element.
    #[func]
    pub fn func(&self) -> Element {

Whether the content has the specified field.
    #[func]
    pub fn has(

The field to look for.
    field: Str,

Access the specified field on the content. Returns the default value if
the field does not exist or fails with an error if no default value was
specified.
    #[func]
    pub fn at(

The field to access.
    field: Str,

A default value to return if the field does not exist.
    #[named]
    default: Option<Value>,

Returns the fields of this content.

```example
#rect(
  width: 10cm,
  height: 10cm,
).fields()
```
    #[func]
    pub fn fields(&self) -> Dict {

The location of the content. This is only available on content returned
by @query[query] or provided by a
@reference:styling:show-rules[show rule], for other content it will be
`{none}`. The resulting location can be used with @counter[counters],
@state[state] and @query[queries].
    #[func]
    pub fn location(&self) -> Option<Location> {

A sequence of content.
    #[elem(Debug, Repr)]
    pub struct SequenceElem {

The elements.
    #[required]
    pub children: Vec<Content>,

Content alongside styles.
    #[elem(Debug, Repr, PartialEq)]
    pub struct StyledElem {

The content.
    #[required]
    pub child: Content,

The styles.
    #[required]
    pub styles: Styles,


## foundations/content/packed.rs

A packed element of a static type.
    #[derive(Clone)]
    #[repr(transparent)]
    pub struct Packed<T: NativeElement>(

Invariant: Must be of type `T`.
    Content,

Pack element while retaining its static type.
    pub fn new(element: T) -> Self {

Try to cast type-erased content into a statically known packed element.
    pub fn from_ref(content: &Content) -> Option<&Self> {

Try to cast type-erased content into a statically known packed element.
    pub fn from_mut(content: &mut Content) -> Option<&mut Self> {

Try to cast type-erased content into a statically known packed element.
    pub fn from_owned(content: Content) -> Result<Self, Content> {

Pack back into content.
    pub fn pack(self) -> Content {

Pack back into a reference to content.
    pub fn pack_ref(&self) -> &Content {

Pack back into a mutable reference to content.
    pub fn pack_mut(&mut self) -> &mut Content {

Extract the raw underlying element.
    pub fn unpack(self) -> T {

The element's span.
    pub fn span(&self) -> Span {

Set the span of the element.
    pub fn spanned(self, span: Span) -> Self {

Accesses the label of the element.
    pub fn label(&self) -> Option<Label> {

Accesses the location of the element.
    pub fn location(&self) -> Option<Location> {

Sets the location of the element.
    pub fn set_location(&mut self, location: Location) {


## foundations/content/raw.rs

The raw, low-level implementation of content.

The `ptr` + `elem` fields implement a fat pointer setup similar to an
`Arc<Inner<dyn Trait>>`, but in a manual way, allowing us to have a custom
[vtable].
    pub struct RawContent {

A type-erased pointer to an allocation containing two things:
- A header that is the same for all elements
- Element-specific `data` that holds the specific element

This pointer is valid for both a `Header` and an `Inner<E>` where
`E::ELEM == self.elem` and can be freely cast between both. This is
possible because
- `Inner<E>` is `repr(C)`
- The first field of `Inner<E>` is `Header`
- ISO/IEC 9899:TC2 C standard § 6.7.2.1 - 13 states that a pointer to a
  structure "points to its initial member" with no padding at the start
    ptr: NonNull<Header>,

Describes which kind of element this content holds. This is used for

- Direct comparisons, e.g. `is::<HeadingElem>()`
- Behavior: An `Element` is just a pointer to a `ContentVtable`
  containing not just data, but also function pointers for various
  element-specific operations that can be performed

It is absolutely crucial that `elem == <E as NativeElement>::ELEM` for
`Inner<E>` pointed to by `ptr`. Otherwise, things will go very wrong
since we'd be using the wrong vtable.
    elem: Element,

The content's span.
    span: Span,

The allocated part of an element's representation.

This is `repr(C)` to ensure that a pointer to the whole structure may be
cast to a pointer to its first field.
    #[repr(C)]
    struct Inner<E> {

It is crucial that this is the first field because we cast between
pointers to `Inner<E>` and pointers to `Header`. See the documentation
of `RawContent::ptr` for more details.
    header: Header,

The element struct. E.g. `E = HeadingElem`.
    data: E,

The header that is shared by all elements.
    struct Header {

The element's reference count. This works just like for `Arc`.
Unfortunately, we have to reimplement reference counting because we
have a custom fat pointer and `Arc` wouldn't know how to drop its
contents. Something with `ManuallyDrop<Arc<_>>` might also work, but at
that point we're not gaining much and with the way it's implemented now
we can also skip the unnecessary weak reference count.
    refs: AtomicUsize,

Metadata for the element.
    meta: Meta,

A cell for memoizing the hash of just the `data` part of the content.
    hash: HashLock,

Metadata that elements can hold.
    #[derive(Clone, Hash)]
    pub(super) struct Meta {

An optional label attached to the element.
    pub label: Option<Label>,

The element's location which identifies it in the laid-out output.
    pub location: Option<Location>,

Manages the element during realization.
- If bit 0 is set, the element is prepared.
- If bit n is set, the element is guarded against the n-th show rule
  recipe from the top of the style chain (counting from 1).
    pub lifecycle: SmallBitSet,

Creates raw content wrapping an element, with all metadata set to
default (including a detached span).
    pub(super) fn new<E: NativeElement>(data: E) -> Self {

Creates and allocates raw content.
    fn create<E: NativeElement>(data: E, meta: Meta, hash: HashLock, span: Span) -> Self {

Destroys raw content and deallocates.

# Safety
- The reference count must be zero.
- The raw content must be of type `E`.
    pub(super) unsafe fn drop_impl<E: NativeElement>(&mut self) {

Clones a packed element into new raw content.
    pub(super) fn clone_impl<E: NativeElement>(elem: &Packed<E>) -> Self {

Accesses the header part of the raw content.
    fn header(&self) -> &Header {

Mutably accesses the header part of the raw content.
    fn header_mut(&mut self) -> &mut Header {

Retrieves the contained element **without checking that the content is
of the correct type.**

# Safety
This must be preceded by a check to [`is`](Self::is). The safe API for
this is [`Content::to_packed`](super::Content::to_packed) and the
[`Packed`] struct.
    pub(super) unsafe fn data<E: NativeElement>(&self) -> &E {

Retrieves the contained element mutably **without checking that the
content is of the correct type.**

Ensures that the element's allocation is unique.

# Safety
This must be preceded by a check to [`is`](Self::is). The safe API for
this is [`Content::to_packed_mut`](super::Content::to_packed_mut) and
the [`Packed`] struct.
    pub(super) unsafe fn data_mut<E: NativeElement>(&mut self) -> &mut E {

Ensures that we have unique access to the backing allocation by cloning
if the reference count exceeds 1. This is used before performing
mutable operations, implementing a clone-on-write scheme.
    fn make_unique(&mut self) {

Retrieves the element this content is for.
    pub(super) fn elem(&self) -> Element {

Whether this content holds an element of type `E`.
    pub(super) fn is<E: NativeElement>(&self) -> bool {

Retrieves the content's span.
    pub(super) fn span(&self) -> Span {

Retrieves the content's span mutably.
    pub(super) fn span_mut(&mut self) -> &mut Span {

Retrieves the content's metadata.
    pub(super) fn meta(&self) -> &Meta {

Retrieves the content's metadata mutably.
    pub(super) fn meta_mut(&mut self) -> &mut Meta {

Casts into a trait object for a given trait if the packed element
implements said trait.
    pub(super) fn with<C>(&self) -> Option<&C>

Casts into a mutable trait object for a given trait if the packed
element implements said trait.
    pub(super) fn with_mut<C>(&mut self) -> Option<&mut C>

Retrieves the element's vtable.
    pub(super) fn handle(&self) -> vtable::ContentHandle<&RawContent> {

Retrieves the element's vtable.
    pub(super) fn handle_mut(&mut self) -> vtable::ContentHandle<&mut RawContent> {

Retrieves the element's vtable.
    pub(super) fn handle_pair<'a, 'b>(


## foundations/content/vtable.rs

Encapsulates content and a vtable, granting safe access to vtable operations.
    pub(super) struct Handle<T, V: 'static>(T, &'static V);

Produces a new handle from content and a vtable.

# Safety
The content and vtable must be matching, i.e. `vtable` must be derived
from the content's vtable.
    pub(super) unsafe fn new(content: T, vtable: &'static V) -> Self {

A vtable for performing element-specific actions on type-erased content.
Also contains general metadata for the specific element.
    #[repr(C)]
    pub struct ContentVtable<T: 'static = RawContent> {

The element's normal name, as in code.
    pub(super) name: &'static str,

The element's title-cased name.
    pub(super) title: &'static str,

The element's documentation (as Markdown).
    pub(super) docs: &'static str,

Whether the element is defined in the source code.
    pub(super) def_site: DefSite,

Search keywords for the documentation.
    pub(super) keywords: &'static [&'static str],

Subvtables for all fields of the element.
    pub(super) fields: &'static [FieldVtable<T>],

Determines the ID for a field name. This is a separate function instead
of searching through `fields` so that Rust can generate optimized code
for the string matching.
    pub(super) field_id: fn(name: &str) -> Option<u8>,

The constructor of the element.
    pub(super) construct: fn(&mut Engine, &mut Args) -> SourceResult<Content>,

The set rule of the element.
    pub(super) set: fn(&mut Engine, &mut Args) -> SourceResult<Styles>,

The element's local name in a specific lang-region pairing.
    pub(super) local_name: Option<fn(Lang, Option<Region>) -> &'static str>,

Produces the associated [`Scope`] of the element.
    pub(super) scope: fn() -> Scope,

If the `capability` function returns `Some(p)`, then `p` must be a valid
pointer to a native Rust vtable of `Packed<Self>` w.r.t to the trait `C`
where `capability` is `TypeId::of::<dyn C>()`.
    pub(super) capability: fn(capability: TypeId) -> Option<NonNull<()>>,

The `Drop` impl (for the whole raw content). The content must have a
reference count of zero and may not be used anymore after `drop` was
called.
    pub(super) drop: unsafe fn(&mut RawContent),

The `Clone` impl (for the whole raw content).
    pub(super) clone: unsafe fn(&T) -> RawContent,

The `Hash` impl (for just the element).
    pub(super) hash: unsafe fn(&T) -> u128,

The `Debug` impl (for just the element).
    pub(super) debug: unsafe fn(&T, &mut Formatter) -> fmt::Result,

The `PartialEq` impl (for just the element). If this is `None`,
field-wise equality checks (via `FieldVtable`) should be performed.
    pub(super) eq: Option<unsafe fn(&T, &T) -> bool>,

The `Repr` impl (for just the element). If this is `None`, a generic
name + fields representation should be produced.
    pub(super) repr: Option<unsafe fn(&T) -> EcoString>,

Produces a reference to a `static` variable holding a `LazyElementStore`
that is unique for this element and can be populated with data that is
somewhat costly to initialize at runtime and shouldn't be initialized
over and over again. Must be a function rather than a direct reference
so that we can store the vtable in a `const` without Rust complaining
about the presence of interior mutability.
    pub(super) store: fn() -> &'static LazyElementStore,

Creates the vtable for an element.
    #[allow(clippy::too_many_arguments)]
    pub const fn new<E: NativeElement>(

Retrieves the vtable of the element with the given ID.
    pub fn field(&self, id: u8) -> Option<&'static FieldVtable> {

Attaches search keywords for the documentation.
    pub const fn with_keywords(mut self, keywords: &'static [&'static str]) -> Self {

Takes a [`Repr`] impl into account.
    pub const fn with_repr(mut self) -> Self

Takes a [`PartialEq`] impl into account.
    pub const fn with_partial_eq(mut self) -> Self

Takes a [`LocalName`] impl into account.
    pub const fn with_local_name(mut self) -> Self

Takes a [`NativeScope`] impl into account.
    pub const fn with_scope(mut self) -> Self

Type-erases the data.
    pub const fn erase(self) -> ContentVtable {

Provides safe access to operations for the field with the given `id`.
    pub(super) fn field(self, id: u8) -> Option<FieldHandle<T>> {

Provides safe access to all field operations.
    pub(super) fn fields(self) -> impl Iterator<Item = FieldHandle<T>>

See [`ContentVtable::debug`].
    pub fn debug(&self, f: &mut Formatter) -> fmt::Result {

See [`ContentVtable::repr`].
    pub fn repr(&self) -> Option<EcoString> {

See [`ContentVtable::clone`].
    pub fn clone(&self) -> RawContent {

See [`ContentVtable::hash`].
    pub fn hash(&self) -> u128 {

See [`ContentVtable::drop`].
    pub unsafe fn drop(&mut self) {

See [`ContentVtable::eq`].
    pub fn eq(&self) -> Option<bool> {

A vtable for performing field-specific actions on type-erased
content. Also contains general metadata for the specific field.
    #[repr(C)]
    pub struct FieldVtable<T: 'static = RawContent> {

The field's name, as in code.
    pub(super) name: &'static str,

The fields's documentation (as Markdown).
    pub(super) docs: &'static str,

Where the field is defined in the source code.
    pub(super) def_site: DefSite,

Whether the field's parameter is positional.
    pub(super) positional: bool,

Whether the field's parameter is variadic.
    pub(super) variadic: bool,

Whether the field's parameter is required.
    pub(super) required: bool,

Whether the field can be set via a set rule.
    pub(super) settable: bool,

Whether the field is synthesized (i.e. initially not present).
    pub(super) synthesized: bool,

Reflects what types the field's parameter accepts.
    pub(super) input: fn() -> CastInfo,

Produces the default value of the field, if any. This would e.g. be
`None` for a required parameter.
    pub(super) default: Option<fn() -> Value>,

Whether the field is set on the given element. Always true for required
fields, but can be false for settable or synthesized fields.
    pub(super) has: unsafe fn(elem: &T) -> bool,

Retrieves the field and [turns it into a
value](crate::foundations::IntoValue).
    pub(super) get: unsafe fn(elem: &T) -> Option<Value>,

Retrieves the field given styles. The resulting value may come from the
element, the style chain, or a mix (if it's a
[`Fold`](crate::foundations::Fold) field).
    pub(super) get_with_styles: unsafe fn(elem: &T, StyleChain) -> Option<Value>,

Retrieves the field just from the styles.
    pub(super) get_from_styles: fn(StyleChain) -> Option<Value>,

Sets the field from the styles if it is currently unset. (Or merges
with the style data in case of a `Fold` field).
    pub(super) materialize: unsafe fn(elem: &mut T, styles: StyleChain),

Compares the field for equality.
    pub(super) eq: unsafe fn(a: &T, b: &T) -> bool,

See [`FieldVtable::has`].
    pub fn has(&self) -> bool {

See [`FieldVtable::get`].
    pub fn get(&self) -> Option<Value> {

See [`FieldVtable::get_with_styles`].
    pub fn get_with_styles(&self, styles: StyleChain) -> Option<Value> {

See [`FieldVtable::materialize`].
    pub fn materialize(&mut self, styles: StyleChain) {

See [`FieldVtable::eq`].
    pub fn eq(&self) -> bool {


## foundations/context.rs

Data that is contextually made available to code.

_Contextual_ functions and expressions require the presence of certain
pieces of context to be evaluated. This includes things like `text.lang`,
`measure`, or `counter(heading).get()`.
    #[derive(Debug, Default, Clone, Hash)]
    pub struct Context<'a> {

The location in the document.
    pub location: Option<Location>,

The active styles.
    pub styles: Option<StyleChain<'a>>,

An empty context.
    pub fn none() -> Self {

Create a new context from its parts.
    pub fn new(location: Option<Location>, styles: Option<StyleChain<'a>>) -> Self {

Try to extract the location.
    pub fn location(&self) -> HintedStrResult<Location> {

Try to extract the styles.
    pub fn styles(&self) -> HintedStrResult<StyleChain<'a>> {

Guard access to the introspector by requiring at least some piece of context.
    pub fn introspect(&self) -> HintedStrResult<()> {

Extracts an optional piece of context, yielding an error with hints if
it isn't available.
    fn require<T>(val: Option<T>) -> HintedStrResult<T> {

Executes a `context` block.
    #[elem(Construct, Locatable)]
    pub struct ContextElem {

The function to call with the context.
    #[required]
    #[internal]
    func: Func,


## foundations/datetime.rs

Represents a date, a time, or a combination of both.

Can be created by either specifying a custom datetime using this type's
constructor function or getting the current date with @datetime.today.

= Example <example>
```example
#let date = datetime(
  year: 2020,
  month: 10,
  day: 4,
)

#date.display() \
#date.display(
  "y:[year repr:last_two]"
)

#let time = datetime(
  hour: 18,
  minute: 2,
  second: 23,
)

#time.display() \
#time.display(
  "h:[hour repr:12][period]"
)
```

= Datetime and Duration <datetime-and-duration>
You can get a @duration[duration] by subtracting two datetime:

```example
#let first-of-march = datetime(day: 1, month: 3, year: 2024)
#let first-of-jan = datetime(day: 1, month: 1, year: 2024)
#let distance = first-of-march - first-of-jan
#distance.hours()
```

You can also add/subtract a datetime and a duration to retrieve a new,
offset datetime:

```example
#let date = datetime(day: 1, month: 3, year: 2024)
#let two-days = duration(days: 2)
#let two-days-earlier = date - two-days
#let two-days-later = date + two-days

#date.display() \
#two-days-earlier.display() \
#two-days-later.display()
```

= Format <format>
You can specify a customized formatting using the
@datetime.display[`display`] method. The format of a datetime is specified
by providing _components_ with a specified number of _modifiers_. A
component represents a certain part of the datetime that you want to
display, and with the help of modifiers you can define how you want to
display that component. In order to display a component, you wrap the name
of the component in square brackets (e.g. `[[year]]` will display the year).
In order to add modifiers, you add a space after the component name followed
by the name of the modifier, a colon and the value of the modifier (e.g.
`[[month repr:short]]` will display the short representation of the month).

The possible combination of components and their respective modifiers is as
follows:

- `year`: Displays the year of the datetime.
  - `base`: Can be either `calendar` or `iso_week`. Specifies whether the
    year is based on the Gregorian calendar or the ISO week number.
  - `padding`: Can be either `zero`, `space` or `none`. Specifies how the
    year is padded.
  - `repr` Can be either `full` in which case the full year is displayed or
    `last_two` in which case only the last two digits are displayed.
  - `sign`: Can be either `automatic` or `mandatory`. Specifies when the
    sign should be displayed.
- `month`: Displays the month of the datetime.
  - `padding`: Can be either `zero`, `space` or `none`. Specifies how the
    month is padded.
  - `repr`: Can be either `numerical`, `long` or `short`. Specifies if the
    month should be displayed as a number or a word. Unfortunately, when
    choosing the word representation, it can currently only display the
    English version. In the future, it is planned to support localization.
- `day`: Displays the day of the datetime.
  - `padding`: Can be either `zero`, `space` or `none`. Specifies how the
    day is padded.
- `week_number`: Displays the week number of the datetime.
  - `padding`: Can be either `zero`, `space` or `none`. Specifies how the
    week number is padded.
  - `repr`: Can be either `ISO`, `sunday` or `monday`. In the case of `ISO`,
    week numbers are between 1 and 53, while the other ones are between 0
    and 53.
- `weekday`: Displays the weekday of the date.
  - `repr` Can be either `long`, `short`, `sunday` or `monday`. In the case
    of `long` and `short`, the corresponding English name will be displayed
    (same as for the month, other languages are currently not supported). In
    the case of `sunday` and `monday`, the numerical value will be displayed
    (assuming Sunday and Monday as the first day of the week, respectively).
  - `one_indexed`: Can be either `true` or `false`. Defines whether the
    numerical representation of the week starts with 0 or 1.
- `hour`: Displays the hour of the date.
  - `padding`: Can be either `zero`, `space` or `none`. Specifies how the
    hour is padded.
  - `repr`: Can be either `24` or `12`. Changes whether the hour is
    displayed in the 24-hour or 12-hour format.
- `period`: The AM/PM part of the hour
  - `case`: Can be `lower` to display it in lower case and `upper` to
    display it in upper case.
- `minute`: Displays the minute of the date.
  - `padding`: Can be either `zero`, `space` or `none`. Specifies how the
    minute is padded.
- `second`: Displays the second of the date.
  - `padding`: Can be either `zero`, `space` or `none`. Specifies how the
    second is padded.

#link("https://time-rs.github.io/book/api/format-description.html#components")[See here]
for more details on the supported syntax.

Keep in mind that not always all components can be used. For example, if you
create a new datetime with `{datetime(year: 2023, month: 10, day: 13)}`, it
will be stored as a plain date internally, meaning that you cannot use
components such as `hour` or `minute`, which would only work on datetimes
that have a specified time.
    #[ty(scope, cast)]
    #[derive(Debug, Copy, Clone, PartialEq, Hash)]
    pub enum Datetime {

Representation as a date.
    Date(time::Date),

Representation as a time.
    Time(time::Time),

Representation as a combination of date and time.
    Datetime(time::PrimitiveDateTime),

Create a datetime from year, month, and day.
    pub fn from_ymd(year: i32, month: u8, day: u8) -> Option<Self> {

Create a datetime from hour, minute, and second.
    pub fn from_hms(hour: u8, minute: u8, second: u8) -> Option<Self> {

Create a datetime from day and time.
    pub fn from_ymd_hms(

Try to parse a dictionary as a TOML date.
    pub fn from_toml_dict(dict: &Dict) -> Option<Self> {

Which kind of variant this datetime stores.
    pub fn kind(&self) -> &'static str {

    #[scope]
Creates a new datetime.

You can specify the @datetime[datetime] using a year, month, day, hour,
minute, and second.

_Note_: Depending on which components of the datetime you specify, Typst
will store it in one of the following three ways:
- If you specify year, month and day, Typst will store just a date.
- If you specify hour, minute and second, Typst will store just a time.
- If you specify all of year, month, day, hour, minute and second, Typst
  will store a full datetime.

Depending on how it is stored, the @datetime.display[`display`] method
will choose a different formatting by default.

```example
#datetime(
  year: 2012,
  month: 8,
  day: 3,
).display()
```
    #[func(constructor)]
    pub fn construct(

The year of the datetime.
    #[named]
    year: Option<i32>,

The month of the datetime.
    #[named]
    month: Option<Month>,

The day of the datetime.
    #[named]
    day: Option<u8>,

The hour of the datetime.
    #[named]
    hour: Option<u8>,

The minute of the datetime.
    #[named]
    minute: Option<u8>,

The second of the datetime.
    #[named]
    second: Option<u8>,

Returns the current date.

In the CLI, this can be overridden with the `--creation-timestamp`
argument or by setting the
#link("https://reproducible-builds.org/specs/source-date-epoch/")[`SOURCE_DATE_EPOCH`]
environment variable. In both cases, the value should be given as a UNIX
timestamp.

```example
Today's date is
#datetime.today().display().
```
    #[func]
    pub fn today(

An offset to apply to the current UTC date. If set to `{auto}`, the
offset will be the local offset.

When an integer offset is given, it will be treated as a duration in
hours.
    #[named]
    #[default]
    offset: Smart<TodayOffset>,

Displays the datetime in a specified format.

Depending on whether you have defined just a date, a time or both, the
default format will be different. If you specified a date, it will be
`[[year]-[month]-[day]]`. If you specified a time, it will be
`[[hour]:[minute]:[second]]`. In the case of a datetime, it will be
`[[year]-[month]-[day] [hour]:[minute]:[second]]`.

See the @datetime:format[format syntax] for more information.
    #[func]
    pub fn display(

The format used to display the datetime.
    #[default]
    pattern: Smart<DisplayPattern>,

The year if it was specified, or `{none}` for times without a date.
    #[func]
    pub fn year(&self) -> Option<i32> {

The month if it was specified, or `{none}` for times without a date.
    #[func]
    pub fn month(&self) -> Option<u8> {

The weekday (counting Monday as 1) or `{none}` for times without a date.
    #[func]
    pub fn weekday(&self) -> Option<u8> {

The day if it was specified, or `{none}` for times without a date.
    #[func]
    pub fn day(&self) -> Option<u8> {

The hour if it was specified, or `{none}` for dates without a time.
    #[func]
    pub fn hour(&self) -> Option<u8> {

The minute if it was specified, or `{none}` for dates without a time.
    #[func]
    pub fn minute(&self) -> Option<u8> {

The second if it was specified, or `{none}` for dates without a time.
    #[func]
    pub fn second(&self) -> Option<u8> {

The ordinal (day of the year), or `{none}` for times without a date.
    #[func]
    pub fn ordinal(&self) -> Option<u16> {

A format in which a datetime can be displayed.
    pub struct DisplayPattern(Str, format_description::OwnedFormatItem);

Format the `Format` error of the time crate in an appropriate way.
    fn format_time_format_error(error: Format) -> EcoString {

Format the `InvalidFormatDescription` error of the time crate in an
appropriate way.
    fn format_time_invalid_format_description_error(

A duration which automatically converts integer values into hours.
    pub struct TodayOffset(Duration);


## foundations/decimal.rs

A fixed-point decimal number type.

This type should be used for precise arithmetic operations on numbers
represented in base 10. A typical use case is representing currency.

= Example <example>
```example
Decimal: #(decimal("0.1") + decimal("0.2")) \
Float: #(0.1 + 0.2)
```

= Construction and casts <construction-and-casts>
To create a decimal number, use the `{decimal(string)}` constructor, such as
in `{decimal("3.141592653")}` _(note the double quotes)._ This constructor
preserves all given fractional digits, provided they are representable as
per the limits specified below (otherwise, an error is raised).

You can also convert any @int[integer] to a decimal with the
`{decimal(int)}` constructor, e.g. `{decimal(59)}`. However, note that
constructing a decimal from a @float[floating-point number], while
supported, *is an imprecise conversion and therefore discouraged.* A warning
will be raised if Typst detects that there was an accidental `float` to
`decimal` cast through its constructor, e.g. if writing `{decimal(3.14)}`
(note the lack of double quotes, indicating this is an accidental `float`
cast and therefore imprecise). It is recommended to use strings for constant
decimal values instead (e.g. `{decimal("3.14")}`).

The precision of a `float` to `decimal` cast can be slightly improved by
rounding the result to 15 digits with @calc.round, but there are still no
precision guarantees for that kind of conversion.

= Operations <operations>
Basic arithmetic operations are supported on two decimals and on pairs of
decimals and integers.

Built-in operations between `float` and `decimal` are not supported in order
to guard against accidental loss of precision. They will raise an error
instead.

Certain `calc` functions, such as trigonometric functions and power between
two real numbers, are also only supported for `float` (although raising
`decimal` to integer exponents is supported). You can opt into potentially
imprecise operations with the `{float(decimal)}` constructor, which casts
the `decimal` number into a `float`, allowing for operations without
precision guarantees.

= Displaying decimals <displaying-decimals>
To display a decimal, simply insert the value into the document. To only
display a certain number of digits, @calc.round[round] the decimal first.
Localized formatting of decimals and other numbers is not yet supported, but
planned for the future.

You can convert decimals to strings using the @str constructor. This way,
you can post-process the displayed representation, e.g. to replace the
period with a comma (as a stand-in for proper built-in localization to
languages that use the comma).

= Precision and limits <precision-and-limits>
A `decimal` number has a limit of 28 to 29 significant base-10 digits. This
includes the sum of digits before and after the decimal point. As such,
numbers with more fractional digits have a smaller range. The maximum and
minimum `decimal` numbers have a value of `{79228162514264337593543950335}`
and `{-79228162514264337593543950335}` respectively. In contrast with
@float, this type does not support infinity or NaN, so overflowing or
underflowing operations will raise an error.

Typical operations between `decimal` numbers, such as addition,
multiplication, and @calc.pow[power] to an integer, will be highly precise
due to their fixed-point representation. Note, however, that multiplication
and division may not preserve all digits in some edge cases: while they are
considered precise, digits past the limits specified above are rounded off
and lost, so some loss of precision beyond the maximum representable digits
is possible. Note that this behavior can be observed not only when dividing,
but also when multiplying by numbers between 0 and 1, as both operations can
push a number's fractional digits beyond the limits described above, leading
to rounding. When those two operations do not surpass the digit limits, they
are fully precise.
    #[ty(scope, cast)]
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd)]
    pub struct Decimal(rust_decimal::Decimal);

Whether this decimal value is zero.
    pub const fn is_zero(self) -> bool {

Whether this decimal value is negative.
    pub const fn is_negative(self) -> bool {

Whether this decimal has fractional part equal to zero (is an integer).
    pub fn is_integer(self) -> bool {

Computes the absolute value of this decimal.
    pub fn abs(self) -> Self {

Computes the largest integer less than or equal to this decimal.

A decimal is returned as this may not be within `i64`'s range of
values.
    pub fn floor(self) -> Self {

Computes the smallest integer greater than or equal to this decimal.

A decimal is returned as this may not be within `i64`'s range of
values.
    pub fn ceil(self) -> Self {

Returns the integer part of this decimal.
    pub fn trunc(self) -> Self {

Returns the fractional part of this decimal (with the integer part set
to zero).
    pub fn fract(self) -> Self {

Rounds this decimal up to the specified amount of digits with the
traditional rounding rules, using the "midpoint away from zero"
strategy (6.5 -> 7, -6.5 -> -7).

If given a negative amount of digits, rounds to integer digits instead
with the same rounding strategy. For example, rounding to -3 digits
will turn 34567.89 into 35000.00 and -34567.89 into -35000.00.

Note that this can return `None` when using negative digits where the
rounded number would overflow the available range for decimals.
    pub fn round(self, digits: i32) -> Option<Self> {

Attempts to add two decimals.

Returns `None` on overflow or underflow.
    pub fn checked_add(self, other: Self) -> Option<Self> {

Attempts to subtract a decimal from another.

Returns `None` on overflow or underflow.
    pub fn checked_sub(self, other: Self) -> Option<Self> {

Attempts to multiply two decimals.

Returns `None` on overflow or underflow.
    pub fn checked_mul(self, other: Self) -> Option<Self> {

Attempts to divide two decimals.

Returns `None` if `other` is zero, as well as on overflow or underflow.
    pub fn checked_div(self, other: Self) -> Option<Self> {

Attempts to obtain the quotient of Euclidean division between two
decimals. Implemented similarly to [`f64::div_euclid`].

The returned quotient is truncated and adjusted if the remainder was
negative.

Returns `None` if `other` is zero, as well as on overflow or underflow.
    pub fn checked_div_euclid(self, other: Self) -> Option<Self> {

Attempts to obtain the remainder of Euclidean division between two
decimals. Implemented similarly to [`f64::rem_euclid`].

The returned decimal `r` is non-negative within the range
`0.0 <= r < other.abs()`.

Returns `None` if `other` is zero, as well as on overflow or underflow.
    pub fn checked_rem_euclid(self, other: Self) -> Option<Self> {

Attempts to calculate the remainder of the division of two decimals.

Returns `None` if `other` is zero, as well as on overflow or underflow.
    pub fn checked_rem(self, other: Self) -> Option<Self> {

Attempts to take one decimal to the power of an integer.

Returns `None` for invalid operands, as well as on overflow or
underflow.
    pub fn checked_powi(self, other: i64) -> Option<Self> {

    #[scope]
Converts a value to a `decimal`.

It is recommended to use a string to construct the decimal number, or an
@int[integer] (if desired). The string must contain a number in the
format `{"3.14159"}` (or `{"-3.141519"}` for negative numbers). The
fractional digits are fully preserved; if that's not possible due to the
limit of significant digits (around 28 to 29) having been reached, an
error is raised as the given decimal number wouldn't be representable.

While this constructor can be used with @float[floating-point numbers]
to cast them to `decimal`, doing so is *discouraged* as *this cast is
inherently imprecise.* It is easy to accidentally perform this cast by
writing `{decimal(1.234)}` (note the lack of double quotes), which is
why Typst will emit a warning in that case. Please write
`{decimal("1.234")}` instead for that particular case (initialization of
a constant decimal). Also note that floats that are NaN or infinite
cannot be cast to decimals and will raise an error.

```example
#decimal("1.222222222222222")
```
    #[func(constructor)]
    pub fn construct(

The value that should be converted to a decimal.
    value: Spanned<ToDecimal>,

Emits a warning when a decimal is constructed from a float literal.
    fn warn_on_float_literal(engine: &mut Engine, span: Span) -> Option<()> {

Attempts to convert a Decimal to a float.

This can fail if the float is infinite or NaN, or otherwise cannot be
represented by a decimal number.
    fn try_from(value: f64) -> Result<Self, Self::Error> {

Attempts to convert a Decimal to a float.

This should in principle be infallible according to the implementation,
but we mirror the decimal implementation's API either way.
    fn try_from(value: Decimal) -> Result<Self, Self::Error> {

Attempts to convert a Decimal to an integer.

Returns an error if the decimal has a fractional part, or if there
would be overflow or underflow.
    fn try_from(value: Decimal) -> Result<Self, Self::Error> {

A value that can be cast to a decimal.
    pub enum ToDecimal {

A decimal to be converted to itself.
    Decimal(Decimal),

A string with the decimal's representation.
    Str(EcoString),

An integer to be converted to the equivalent decimal.
    Int(i64),

A float to be converted to the equivalent decimal.
    Float(f64),


## foundations/dict.rs

Create a new [`Dict`] from key-value pairs.
    #[macro_export]
    #[doc(hidden)]
    macro_rules! __dict {

A map from string keys to values.

You can construct a dictionary by enclosing comma-separated `key: value`
pairs in parentheses. The values do not have to be of the same type. Since
empty parentheses already yield an empty array, you have to use the special
`(:)` syntax to create an empty dictionary.

A dictionary is conceptually similar to an @array[array], but it is indexed
by strings instead of integers. You can access and create dictionary entries
with the `.at()` method. If you know the key statically, you can
alternatively use @reference:scripting:fields[field access notation]
(`.key`) to access the value. To check whether a key is present in the
dictionary, use the `in` keyword.

You can iterate over the pairs in a dictionary using a
@reference:scripting:loops[for loop]. This will iterate in the order the
pairs were inserted / declared initially.

Dictionaries can be added with the `+` operator and
@reference:scripting:blocks[joined together]. They can also be
@arguments:spreading[spread] into a function call or another dictionary
#footnote[When spreading into a dictionary, if all items between the
parentheses are spread, you have to begin the container with `(:`, as in
`(: ..dict, ..other_dict)`. Otherwise the container is inferred to be an
array and an error is raised.]
with the `..spread` operator. In each case, if a key appears multiple times,
the last value will override the others.

= Example <example>
```example
#let dict = (
  name: "Typst",
  born: 2019,
)

#dict.name \
#(dict.launch = 20)
#dict.len() \
#dict.keys() \
#dict.values() \
#dict.at("born") \
#dict.insert("city", "Berlin")
#("name" in dict)
```
    #[ty(scope, cast, name = "dictionary")]
    #[derive(Default, Clone, PartialEq)]
    pub struct Dict(Arc<IndexMap<Str, Value, FxBuildHasher>>);

Create a new, empty dictionary.
    pub fn new() -> Self {

Whether the dictionary is empty.
    pub fn is_empty(&self) -> bool {

Borrow the value at the given key.
    pub fn get(&self, key: &str) -> StrResult<&Value> {

Mutably borrow the value the given `key` maps to.
    pub fn at_mut(&mut self, key: &str) -> HintedStrResult<&mut Value> {

Remove the value if the dictionary contains the given key.
    pub fn take(&mut self, key: &str) -> StrResult<Value> {

Whether the dictionary contains a specific key.
    pub fn contains(&self, key: &str) -> bool {

Clear the dictionary.
    pub fn clear(&mut self) {

Iterate over pairs of references to the contained keys and values.
    pub fn iter(&self) -> indexmap::map::Iter<'_, Str, Value> {

Check if there is any remaining pair, and if so return an
"unexpected key" error.
    pub fn finish(&self, expected: &[&str]) -> StrResult<()> {

    #[scope]
Converts a value into a dictionary.

Note that this function is only intended for conversion of a
dictionary-like value to a dictionary, not for creation of a dictionary
from individual pairs. Use the dictionary syntax `(key: value)` instead.
Also see @array.to-dict for converting arrays to dictionaries.

```example
#dictionary(sys).at("version")
```
    #[func(constructor)]
    pub fn construct(

The value that should be converted to a dictionary.
    value: ToDict,

The number of pairs in the dictionary.
    #[func(title = "Length")]
    pub fn len(&self) -> usize {

Returns the value associated with the specified key in the dictionary.

May be used on the left-hand side of an assignment if the key is already
present in the dictionary. Returns the default value if the key is not
part of the dictionary or fails with an error if no default value was
specified.

Values may also be accessed with field syntax (e.g. `{(key: 42).key}`)
if no default is needed.
    #[func]
    pub fn at(

The key at which to retrieve the item.
    key: Str,

A default value to return if the key is not part of the dictionary.
    #[named]
    default: Option<Value>,

Inserts a new pair into the dictionary. If the dictionary already
contains this key, the value is updated.

To insert multiple pairs at once, you can alternatively add another
dictionary with the `+=` operator.
    #[func]
    pub fn insert(

The key of the pair that should be inserted.
    key: Str,

The value of the pair that should be inserted.
    value: Value,

Removes a pair from the dictionary by key and return the value.
    #[func]
    pub fn remove(

The key of the pair to remove.
    key: Str,

A default value to return if the key does not exist.
    #[named]
    default: Option<Value>,

Returns the keys of the dictionary as an array in insertion order.
    #[func]
    pub fn keys(&self) -> Array {

Returns the values of the dictionary as an array in insertion order.
    #[func]
    pub fn values(&self) -> Array {

Returns the keys and values of the dictionary as an array of pairs. Each
pair is represented as an array of length two.
    #[func]
    pub fn pairs(&self) -> Array {

Produces a new dictionary with only the pairs from the original one for
which the given function returns `{true}`.

#example(
  title: "Basic usage",
  ```
  #{
    (a: 0, b: 1, c: 2)
      .filter(v => v > 0)
  }
  ```
)

#example(
  title: "Filtering based on the key instead of the value",
  ```
  #{
    (a: 0, b: 1, c: 2)
      .pairs()
      .filter(((k, v)) => k != "a")
      .to-dict()
  }
  ```
)
    #[func]
    pub fn filter(

The function to apply to each value. Must return a boolean.
    test: Func,

Produces a new dictionary where the keys are the same, but the values
are transformed with the given function.

```example
#(a: 0, b: 1, c: 2).map(v => v + 1)
```
    #[func]
    pub fn map(

The function to apply to each value.
    mapper: Func,

A value that can be cast to dictionary.
    pub struct ToDict(Dict);

The missing key access error message.
    #[cold]
    fn missing_key(key: &str) -> EcoString {

The missing key access error message when no default was given.
    #[cold]
    fn missing_key_no_default(key: &str) -> EcoString {


## foundations/duration.rs

Represents a positive or negative span of time.
    #[ty(scope, cast)]
    #[derive(Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct Duration(time::Duration);

Whether the duration is empty / zero.
    pub fn is_zero(&self) -> bool {

Decomposes the time into whole weeks, days, hours, minutes, and seconds.
    pub fn decompose(&self) -> [i64; 5] {

    #[scope]
Creates a new duration.

You can specify the @duration[duration] using weeks, days, hours,
minutes and seconds. You can also get a duration by subtracting two
@datetime[datetimes].

```example
#duration(
  days: 3,
  hours: 12,
).hours()
```
    #[func(constructor)]
    pub fn construct(

The number of seconds.
    #[named]
    #[default(0)]
    seconds: i64,

The number of minutes.
    #[named]
    #[default(0)]
    minutes: i64,

The number of hours.
    #[named]
    #[default(0)]
    hours: i64,

The number of days.
    #[named]
    #[default(0)]
    days: i64,

The number of weeks.
    #[named]
    #[default(0)]
    weeks: i64,

The duration expressed in seconds.

This function returns the total duration represented in seconds as a
floating-point number, rather than the seconds component of the
duration.
    #[func]
    pub fn seconds(&self) -> f64 {

The duration expressed in minutes.

This function returns the total duration represented in minutes as a
floating-point number, rather than the minutes component of the
duration.
    #[func]
    pub fn minutes(&self) -> f64 {

The duration expressed in hours.

This function returns the total duration represented in hours as a
floating-point number, rather than the hours component of the duration.
    #[func]
    pub fn hours(&self) -> f64 {

The duration expressed in days.

This function returns the total duration represented in days as a
floating-point number, rather than the days component of the duration.
    #[func]
    pub fn days(&self) -> f64 {

The duration expressed in weeks.

This function returns the total duration represented in weeks as a
floating-point number, rather than the weeks component of the duration.
    #[func]
    pub fn weeks(&self) -> f64 {


## foundations/fields.rs

Try to access a field on a value.

This function is exclusively for types which have predefined fields, such as
stroke and length.
    pub(crate) fn field(value: &Value, field: &str) -> StrResult<Value> {

The error message for a type not supporting field access.
    #[cold]
    fn no_fields(ty: Type) -> EcoString {

The missing field error message.
    #[cold]
    fn missing_field(ty: Type, field: &str) -> EcoString {

List the available fields for a type.
    pub fn fields_on(ty: Type) -> &'static [&'static str] {


## foundations/float.rs

A floating-point number.

A limited-precision representation of a real number. Typst uses 64 bits to
store floats. Wherever a float is expected, you can also pass an
@int[integer].

You can convert a value to a float with this type's constructor.

NaN and positive infinity are available as `{float.nan}` and `{float.inf}`
respectively.

= Example <example>
```example
#3.14 \
#1e4 \
#(10 / 4)
```
    #[ty(scope, cast, name = "float")]
    type f64;

    #[scope(ext)]
Positive infinity.
    const INF: f64 = f64::INFINITY;

A NaN value, as defined by the
[IEEE 754 standard](https://en.wikipedia.org/wiki/IEEE_754).
    const NAN: f64 = f64::NAN;

Converts a value to a float.

- Booleans are converted to `0.0` or `1.0`.
- Integers are converted to the closest 64-bit float. For integers with
  absolute value less than `{calc.pow(2, 53)}`, this conversion is
  exact.
- Ratios are divided by 100%.
- Strings are parsed in base 10 to the closest 64-bit float. Exponential
  notation is supported.

```example
#float(false) \
#float(true) \
#float(4) \
#float(40%) \
#float("2.7") \
#float("1e5")
```
    #[func(constructor)]
    pub fn construct(

The value that should be converted to a float.
    value: ToFloat,

Checks if a float is not a number.

In IEEE 754, more than one bit pattern represents a NaN. This function
returns `true` if the float is any of those bit patterns.

```example
#float.is-nan(0) \
#float.is-nan(1) \
#float.is-nan(float.nan)
```
    #[func]
    pub fn is_nan(self) -> bool {

Checks if a float is infinite.

Floats can represent positive infinity and negative infinity. This
function returns `{true}` if the float is an infinity.

```example
#float.is-infinite(0) \
#float.is-infinite(1) \
#float.is-infinite(float.inf)
```
    #[func]
    pub fn is_infinite(self) -> bool {

Calculates the sign of a floating point number.

- If the number is positive (including `{+0.0}`), returns `{1.0}`.
- If the number is negative (including `{-0.0}`), returns `{-1.0}`.
- If the number is NaN, returns `{float.nan}`.

```example
#(5.0).signum() \
#(-5.0).signum() \
#(0.0).signum() \
#float.nan.signum()
```
    #[func]
    pub fn signum(self) -> f64 {

Interprets bytes as a float.

```example
#float.from-bytes(bytes((0, 0, 0, 0, 0, 0, 240, 63))) \
#float.from-bytes(bytes((63, 240, 0, 0, 0, 0, 0, 0)), endian: "big")
```
    #[func]
    pub fn from_bytes(

The bytes that should be converted to a float.

Must have a length of either 4 or 8. The bytes are then interpreted
in #link("https://en.wikipedia.org/wiki/IEEE_754")[IEEE 754]'s
binary32 (single-precision) or binary64 (double-precision) format
depending on the length of the bytes.
    bytes: Bytes,

The endianness of the conversion.
    #[named]
    #[default(Endianness::Little)]
    endian: Endianness,

Converts a float to bytes.

```example
#array(1.0.to-bytes(endian: "big")) \
#array(1.0.to-bytes())
```
    #[func]
    pub fn to_bytes(

The endianness of the conversion.
    #[named]
    #[default(Endianness::Little)]
    endian: Endianness,

The size of the resulting bytes.

This must be either 4 or 8. The call will return the representation
of this float in either
#link("https://en.wikipedia.org/wiki/IEEE_754")[IEEE 754]'s binary32
(single-precision) or binary64 (double-precision) format depending
on the provided size.
    #[named]
    #[default(8)]
    size: u32,

A value that can be cast to a float.
    pub struct ToFloat(f64);

A floating-point number that must be positive (strictly larger than zero).
    #[derive(Debug, Copy, Clone, PartialEq, PartialOrd)]
    pub struct PositiveF64(f64);

Wrap a float if it is positive.
    pub fn new(value: f64) -> Option<Self> {

Get the underlying value.
    pub fn get(self) -> f64 {


## foundations/func.rs

A mapping from argument values to a return value.

You can call a function by writing a comma-separated list of function
_arguments_ enclosed in parentheses directly after the function name.
Additionally, you can pass any number of trailing content block arguments to
a function _after_ the normal argument list. If the normal argument list
would become empty, it can be omitted. Typst supports positional and named
arguments. The former are identified by position and type, while the latter
are written as `name: value`.

Within math mode, function calls have special behaviour. See the
@math[math documentation] for more details.

= Example <example>
```example
// Call a function.
#list([A], [B])

// Named arguments and trailing
// content blocks.
#enum(start: 2)[A][B]

// Version without parentheses.
#list[A][B]
```

Functions are a fundamental building block of Typst. Typst provides
functions for a variety of typesetting tasks. Moreover, the markup you write
is backed by functions and all styling happens through functions. This
reference lists all available functions and how you can use them. Please
also refer to the documentation about @reference:styling:set-rules[set] and
@reference:styling:show-rules[show] rules to learn about additional ways you
can work with functions in Typst.

= Element functions <element-functions>
Some functions are associated with _elements_ like @heading[headings] or
@table[tables]. When called, these create an element of their respective
kind. In contrast to normal functions, they can further be used in
@reference:styling:set-rules[set rules],
@reference:styling:show-rules[show rules], and @selector[selectors].

= Function scopes <function-scopes>
Functions can hold related definitions in their own scope, similar to a
@reference:scripting:modules[module]. Examples of this are @assert.eq or
@list.item. However, this feature is currently only available for built-in
functions.

= Defining functions <defining-functions>
You can define your own function with a
@reference:scripting:bindings[let binding] that has a parameter list after
the binding's name. The parameter list can contain mandatory positional
parameters, named parameters with default values and
@arguments[argument sinks].

The right-hand side of a function binding is the function body, which can be
a block or any other expression. It defines the function's return value and
can depend on the parameters. If the function body is a
@reference:scripting:blocks[code block], the return value is the result of
joining the values of each expression in the block.

Within a function body, the `return` keyword can be used to exit early and
optionally specify a return value. If no explicit return value is given, the
body evaluates to the result of joining all expressions preceding the
`return`.

Functions that don't return any meaningful value return @none instead. The
return type of such functions is not explicitly specified in the
documentation. (An example of this is @array.push).

```example
#let alert(body, fill: red) = {
  set text(white)
  set align(center)
  rect(
    fill: fill,
    inset: 8pt,
    radius: 4pt,
    [*Warning:\ #body*],
  )
}

#alert[
  Danger is imminent!
]

#alert(fill: blue)[
  KEEP OFF TRACKS
]
```

= Importing functions <importing-functions>
Functions can be imported from one file
(@reference:scripting:modules[`module`]) into another using `{import}`. For
example, assume that we have defined the `alert` function from the previous
example in a file called `foo.typ`. We can import it into another file by
writing `{import "foo.typ": alert}`.

= #short-or-long[Unnamed][Unnamed functions] <unnamed>
You can also create an unnamed function without creating a binding by
specifying a parameter list followed by `=>` and the function body. If your
function has just one parameter, the parentheses around the parameter list
are optional. Unnamed functions are mainly useful for show rules, but also
as arguments to other functions, like @array.position.

```example
#show "once?": it => [#it #it]
once?
```

= Note on function purity <note-on-function-purity>
In Typst, all functions are _pure._ This means that for the same arguments,
they always return the same result. They cannot "remember" things to produce
another value when they are called a second time.

The only exception are built-in methods like
@array.push[`array.push(value)`]. These can modify the values they are
called on.
    #[ty(scope, cast, name = "function")]
    #[derive(Clone, Hash)]
    pub struct Func {

The internal representation.
    inner: FuncInner,

The span with which errors are reported when this function is called.
    span: Span,

The different kinds of function representations.
    #[derive(Clone, PartialEq, Hash)]
    enum FuncInner {

A native Rust function.
    Native(Static<NativeFuncData>),

A function for an element.
    Element(Element),

A user-defined closure.
    Closure(Arc<LazyHash<Closure>>),

A plugin WebAssembly function.
    Plugin(Arc<PluginFunc>),

A nested function with pre-applied arguments.
    With(Arc<(Func, Args)>),

The function's name (e.g. `min`).

Returns `None` if this is an anonymous closure.
    pub fn name(&self) -> Option<&str> {

The function's title case name, for use in documentation (e.g. `Minimum`).

Returns `None` if this is a closure.
    pub fn title(&self) -> Option<&'static str> {

Documentation for the function (as Markdown).
    pub fn docs(&self) -> Option<&'static str> {

Whether the function is known to be contextual.
    pub fn contextual(&self) -> Option<bool> {

Get details about this function's parameters if available.
    pub fn params(&self) -> impl Iterator<Item = ParamInfo> {

Get the parameter info for a parameter with the given name if it exist.
    pub fn param(&self, name: &str) -> Option<ParamInfo> {

Get details about the function's return type.
    pub fn returns(&self) -> Option<&'static CastInfo> {

Search keywords for the function.
    pub fn keywords(&self) -> &'static [&'static str] {

Where the function is defined in the Rust source code (only `Some(_)` if
it is native, and even then it can be `None` if the function is
generated, like the typed HTML API).
    pub fn def_site(&self) -> Option<DefSite> {

The function's associated scope of sub-definition.
    pub fn scope(&self) -> Option<&'static Scope> {

Get a field from this function's scope, if possible.
    pub fn field(

Extract the element function, if it is one.
    pub fn to_element(&self) -> Option<Element> {

Extract the plugin function, if it is one.
    pub fn to_plugin(&self) -> Option<&PluginFunc> {

Call the function with the given context and arguments.
    pub fn call<A: IntoArgs>(

Non-generic implementation of `call`.
    #[typst_macros::time(name = "func call", span = self.span())]
    fn call_impl(

The function's span.
    pub fn span(&self) -> Span {

Attach a span to this function if it doesn't already have one.
    pub fn spanned(mut self, span: Span) -> Self {

    #[scope]
Returns a new function that has the given arguments pre-applied.
    #[func]
    pub fn with(

The arguments to apply to the function.
    #[external]
    #[variadic]
    arguments: Vec<Value>,

Returns a selector that filters for elements belonging to this function
whose fields have the values of the given arguments.

```example
#show heading.where(level: 2): set text(blue)
= Section
== Subsection
=== Sub-subsection
```
    #[func]
    pub fn where_(

The fields to filter for.
    #[variadic]
    #[external]
    fields: Vec<Value>,

Details about a function parameter.
    #[derive(Debug, Clone)]
    pub enum ParamInfo {

Details about a parameter of a native, Rust-defined function.
    Native(&'static NativeParamInfo),

Details about a user-defined function.
    Closure(Spanned<ClosureParamInfo>),

A plugin's sole variadic bytes parameter.
    Plugin,

Attempts to cast to a native parameter info.
    pub fn to_native(&self) -> Option<&'static NativeParamInfo> {

The parameter's name, if any.
    pub fn name(&self) -> Option<&str> {

The parameter's default value, if any.
    pub fn default(&self) -> Option<Value> {

Whether the parameter is positional (includes variadic).
    pub fn positional(&self) -> bool {

Whether the parameter is named.
    pub fn named(&self) -> bool {

Whether the parameter is variadic.
    pub fn variadic(&self) -> bool {

Whether the parameter is required.
    pub fn required(&self) -> bool {

Whether the parameter is settable.
    pub fn settable(&self) -> bool {

A Typst function that is defined by a native Rust type that shadows a
native Rust function.
    pub trait NativeFunc {

Get the function for the native Rust type.
    fn func() -> Func {

Get the function data for the native Rust function.
    fn data() -> &'static NativeFuncData;

Defines a native function.
    #[derive(Debug)]
    pub struct NativeFuncData {

The implementation of the function.
    pub function: NativeFuncPtr,

The function's normal name (e.g. `align`), as exposed to Typst.
    pub name: &'static str,

The function's title case name (e.g. `Align`).
    pub title: &'static str,

The documentation for this function as a string.
    pub docs: &'static str,

Where the function is defined in the source code.
    pub def_site: Option<DefSite>,

A list of alternate search terms for this function.
    pub keywords: &'static [&'static str],

Whether this function makes use of context.
    pub contextual: bool,

Definitions in the scope of the function.
    pub scope: DynLazyLock<Scope>,

A list of parameter information for each parameter.
    pub params: DynLazyLock<Vec<NativeParamInfo>>,

Information about the return value of this function.
    pub returns: DynLazyLock<CastInfo>,

A pointer to a native function's implementation.
    pub struct NativeFuncPtr(pub &'static NativeFuncSignature);

The signature of a native function's implementation.
    type NativeFuncSignature =

A `LazyLock` that uses a static closure for initialization instead of only
working with function pointers.

Can be created from a normal function or closure by prepending with a `&`,
e.g. `LazyLock::new(&|| "hello")`. Can be created from a dynamic closure
by allocating and then leaking it. This is equivalent to having it
statically allocated, but allows for it to be generated at runtime.
    type DynLazyLock<T> = LazyLock<T, &'static (dyn Fn() -> T + Send + Sync)>;

Describes a function parameter.
    #[derive(Debug, Clone)]
    pub struct NativeParamInfo {

The parameter's name.
    pub name: &'static str,

Documentation for the parameter.
    pub docs: &'static str,

Where the parameter is defined in the source code.
    pub def_site: Option<DefSite>,

Describe what values this parameter accepts.
    pub input: CastInfo,

Creates an instance of the parameter's default value.
    pub default: Option<fn() -> Value>,

Is the parameter positional?
    pub positional: bool,

Is the parameter named?

Can be true even if `positional` is true if the parameter can be given
in both variants.
    pub named: bool,

Can the parameter be given any number of times?
    pub variadic: bool,

Is the parameter required?
    pub required: bool,

Is the parameter settable with a set rule?
    pub settable: bool,

Distinguishes between variants of closures.
    #[derive(Debug, Hash)]
    pub enum ClosureNode {

A regular closure. Must always be castable to a `ast::Closure`.
    Closure(SyntaxNode),

Synthetic closure used for `context` expressions. Can be any `ast::Expr`
and has no parameters.
    Context(SyntaxNode),

A user-defined closure.
    #[derive(Debug, Hash)]
    pub struct Closure {

The closure's syntax node.
    pub node: ClosureNode,

Default values of named parameters.
    pub defaults: Vec<Value>,

Captured values from outer scopes.
    pub captured: Scope,

The number of positional parameters in the closure.
    pub num_pos_params: usize,

The name of the closure.
    pub fn name(&self) -> Option<&str> {

Returns details about this closure's parameters.
    pub fn params(&self) -> impl Iterator<Item = Spanned<ClosureParamInfo>> {

Details about a closure parameter.
    #[derive(Debug, Clone)]
    pub enum ClosureParamInfo {

A positional parameter. It might have a name, but it could also be a
pattern.
    Pos { name: Option<EcoString> },

A sink parameter. Might have a name, but could also just be a discarding
sink.
    Sink { name: Option<EcoString> },

A named parameter with its name and default value.
    Named { name: EcoString, default: Value },


## foundations/int.rs

An integer: a positive whole number, a negative whole number, or zero.

#let twos = link.with("https://en.wikipedia.org/wiki/Two%27s_complement")

Typst stores signed integers with the #twos[two's complement] representation
in 64 bits. This allows storing numbers up to $2^63-1$ or
`{9223372036854775807}`, and down to $-2^63$ or `{-9223372036854775808}`.
These values are accessible as `{int.max}` and `{int.min}`.

Integers can also be specified as hexadecimal, octal, or binary by starting
with the prefixes: `0x`, `0o`, or `0b`.

You can convert a value to an integer with this type's constructor.

= Example <example>
```example
#(1 + 2) \
#(2 - 5) \
#(3 + 4 < 8)

#0xff \
#0o10 \
#0b1001

#(int(3.8) + int("26"))

/ Max: #int.max
/ Min: #int.min
```
    #[ty(scope, cast, name = "int", title = "Integer")]
    type i64;

    #[scope(ext)]
The maximum value that can be represented by a Typst integer: $2^63-1$,
`{9223372036854775807}`, or `{0x7FFFFFFFFFFFFFFF}`.
    const MAX: i64 = i64::MAX;

The minimum value that can be represented by a Typst integer: $-(2^63)$,
`{-9223372036854775808}`, or `{0x8000000000000000}`.
    const MIN: i64 = i64::MIN;

Converts a value to an integer. Raises an error if there is an attempt
to parse an invalid string or produce an integer that doesn't fit into a
64-bit signed integer.

- Booleans are converted to `0` or `1`.
- Floats and decimals are rounded to the next 64-bit integer towards
  zero.
- Strings are parsed in base 10 by default.

```example
#int(false) \
#int(true) \
#int(2.7) \
#int(decimal("3.8")) \
#(int("27") + int("4")) \
#int("beef", base: 16)
```
    #[func(constructor)]
    pub fn construct(

The value that should be converted to an integer.
    value: Spanned<ToInt>,

The base (radix) for parsing strings, between 2 and 36.
    #[named]
    #[default(Spanned::new(Base::Default, Span::detached()))]
    base: Spanned<Base>,

Calculates the sign of an integer.

- If the number is positive, returns `{1}`.
- If the number is negative, returns `{-1}`.
- If the number is zero, returns `{0}`.

```example
#(5).signum() \
#(-5).signum() \
#(0).signum()
```
    #[func]
    pub fn signum(self) -> i64 {

Calculates the bitwise NOT of an integer.

For the purposes of this function, the operand is treated as a signed
integer of 64 bits.

```example
#4.bit-not() \
#(-1).bit-not()
```
    #[func(title = "Bitwise NOT")]
    pub fn bit_not(self) -> i64 {

Calculates the bitwise AND between two integers.

For the purposes of this function, the operands are treated as signed
integers of 64 bits.

```example
#128.bit-and(192)
```
    #[func(title = "Bitwise AND")]
    pub fn bit_and(

The right-hand operand of the bitwise AND.
    rhs: i64,

Calculates the bitwise OR between two integers.

For the purposes of this function, the operands are treated as signed
integers of 64 bits.

```example
#64.bit-or(32)
```
    #[func(title = "Bitwise OR")]
    pub fn bit_or(

The right-hand operand of the bitwise OR.
    rhs: i64,

Calculates the bitwise XOR between two integers.

For the purposes of this function, the operands are treated as signed
integers of 64 bits.

```example
#64.bit-xor(96)
```
    #[func(title = "Bitwise XOR")]
    pub fn bit_xor(

The right-hand operand of the bitwise XOR.
    rhs: i64,

Shifts the operand's bits to the left by the specified amount.

For the purposes of this function, the operand is treated as a signed
integer of 64 bits. An error will occur if the result is too large to
fit in a 64-bit integer.

```example
#33.bit-lshift(2) \
#(-1).bit-lshift(3)
```
    #[func(title = "Bitwise Left Shift")]
    pub fn bit_lshift(

The amount of bits to shift. Must not be negative.
    shift: u32,

Shifts the operand's bits to the right by the specified amount. Performs
an arithmetic shift by default (extends the sign bit to the left, such
that negative numbers stay negative), but that can be changed by the
`logical` parameter.

For the purposes of this function, the operand is treated as a signed
integer of 64 bits.

```example
#64.bit-rshift(2) \
#(-8).bit-rshift(2) \
#(-8).bit-rshift(2, logical: true)
```
    #[func(title = "Bitwise Right Shift")]
    pub fn bit_rshift(

The amount of bits to shift. Must not be negative.

Shifts larger than 63 are allowed and will cause the return value to
saturate. For non-negative numbers, the return value saturates at
`{0}`, while, for negative numbers, it saturates at `{-1}` if
`logical` is set to `{false}`, or `{0}` if it is `{true}`. This
behavior is consistent with just applying this operation multiple
times. Therefore, the shift will always succeed.
    shift: u32,

Toggles whether a logical (unsigned) right shift should be performed
instead of arithmetic right shift. If this is `{true}`, negative
operands will not preserve their sign bit, and bits which appear to
the left after the shift will be `{0}`. This parameter has no effect
on non-negative operands.
    #[named]
    #[default(false)]
    logical: bool,

Converts bytes to an integer.

```example
#int.from-bytes(bytes((0, 0, 0, 0, 0, 0, 0, 1))) \
#int.from-bytes(bytes((1, 0, 0, 0, 0, 0, 0, 0)), endian: "big")
```
    #[func]
    pub fn from_bytes(

The bytes that should be converted to an integer.

Must be of length at most 8 so that the result fits into a 64-bit
signed integer.
    bytes: Bytes,

The endianness of the conversion.
    #[named]
    #[default(Endianness::Little)]
    endian: Endianness,

Whether the bytes should be treated as a signed integer. If this is
`{true}` and the most significant bit is set, the resulting number
will negative.
    #[named]
    #[default(true)]
    signed: bool,

Converts an integer to bytes.

```example
#array(10000.to-bytes(endian: "big")) \
#array(10000.to-bytes(size: 4))
```
    #[func]
    pub fn to_bytes(

The endianness of the conversion.
    #[named]
    #[default(Endianness::Little)]
    endian: Endianness,

The size in bytes of the resulting bytes (must be at least zero). If
the integer is too large to fit in the specified size, the
conversion will truncate the remaining bytes based on the
endianness. To keep the same resulting value, if the endianness is
big-endian, the truncation will happen at the rightmost bytes.
Otherwise, if the endianness is little-endian, the truncation will
happen at the leftmost bytes.

Be aware that if the integer is negative and the size is not enough
to make the number fit, when passing the resulting bytes to
`int.from-bytes`, the resulting number might be positive, as the
most significant bit might not be set to 1.
    #[named]
    #[default(8)]
    size: usize,

Represents the byte order used for converting integers and floats to bytes
and vice versa.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum Endianness {

Big-endian byte order: The highest-value byte is at the beginning of the
bytes.
    Big,

Little-endian byte order: The lowest-value byte is at the beginning of
the bytes.
    Little,

A value that can be cast to an integer.
    pub enum ToInt {


## foundations/label.rs

A label for an element.

Inserting a label into content attaches it to the closest preceding element
that is not a space. The preceding element must be in the same scope as the
label, which means that `[Hello #[<label>]]`, for instance, wouldn't work.

A labelled element can be @ref[referenced], @query[queried] for, and
@reference:styling[styled] through its label.

Once constructed, you can get the name of a label using
@str.constructor[`str`].

= Example <example>
```example
#show <a>: set text(blue)
#show label("b"): set text(red)

= Heading <a>
*Strong* #label("b")
```

= Syntax <syntax>
This function also has dedicated syntax: You can create a label by enclosing
its name in angle brackets. This works both in markup and code. A label's
name can contain letters, numbers, `_`, `-`, `:`, and `.`. A label cannot be
empty.

Note that there is a syntactical difference when using the dedicated syntax
for this function. In the code below, the `[<a>]` terminates the heading and
thus attaches to the heading itself, whereas the `[#label("b")]` is part of
the heading and thus attaches to the heading's text.

```typ
// Equivalent to `#heading[Introduction] <a>`.
= Introduction <a>

// Equivalent to `#heading[Conclusion #label("b")]`.
= Conclusion #label("b")
```

Currently, labels can only be attached to elements in markup mode, not in
code mode. This might change in the future.
    #[ty(scope, cast)]
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Label(PicoStr);

Creates a label from an interned string.

Returns `None` if the given string is empty.
    pub fn new(name: PicoStr) -> Option<Self> {

Resolves the label to a string.
    pub fn resolve(self) -> ResolvedPicoStr {

Turns this label into its inner interned string.
    pub fn into_inner(self) -> PicoStr {

    #[scope]
Creates a label from a string.
    #[func(constructor)]
    pub fn construct(

The name of the label.

Unlike the @label:syntax[dedicated syntax], this constructor accepts
any non-empty string, including names with special characters.
    name: Str,

Indicates that an element cannot be labelled.
    pub trait Unlabellable {}


## foundations/mod.rs

Hook up all `foundations` definitions.
    pub(super) fn define(global: &mut Scope, inputs: Dict) {

Fails with an error.

Arguments are displayed to the user (not rendered in the document) as
strings, converting with `repr` if necessary.

= Example <example>
The code below produces the error `panicked with: this is wrong`.
```typ
#panic("this is wrong")
```
    #[func(keywords = ["error"])]
    pub fn panic(

The values to panic with and display to the user.
    #[variadic]
    values: Vec<Value>,

Ensures that a condition is fulfilled.

Fails with an error if the condition is not fulfilled. Does not produce any
output in the document.

If you wish to test equality between two values, see @assert.eq and
@assert.ne.

= Example <example>
```typ
#assert(1 < 2, message: "math broke")
```
    #[func(scope)]
    pub fn assert(

The condition that must be true for the assertion to pass.
    condition: bool,

The error message when the assertion fails.
    #[named]
    message: Option<EcoString>,

    #[scope]
Ensures that two values are equal.

Fails with an error if the first value is not equal to the second. Does
not produce any output in the document.

```typ
#assert.eq(10, 10)
```
    #[func(title = "Assert Equal")]
    pub fn eq(

The first value to compare.
    left: Value,

The second value to compare.
    right: Value,

An optional message to display on error instead of the
representations of the compared values.
    #[named]
    message: Option<EcoString>,

Ensures that two values are not equal.

Fails with an error if the first value is equal to the second. Does not
produce any output in the document.

```typ
#assert.ne(3, 4)
```
    #[func(title = "Assert Not Equal")]
    pub fn ne(

The first value to compare.
    left: Value,

The second value to compare.
    right: Value,

An optional message to display on error instead of the
representations of the compared values.
    #[named]
    message: Option<EcoString>,

Evaluates a string as Typst code.

This function should only be used as a last resort.

= Example <example>
```example
#eval("1 + 1") \
#eval("(1, 2, 3, 4)").len() \
#eval("*Markup!*", mode: "markup") \
```
    #[func(title = "Evaluate")]
    pub fn eval(

A string of Typst code to evaluate.
    source: Spanned<String>,

The @reference:syntax:modes[syntactical mode] in which the string is
parsed.

```example
#eval("= Heading", mode: "markup")
#eval("1_2^3", mode: "math")
```
    #[named]
    #[default(SyntaxMode::Code)]
    mode: SyntaxMode,

A scope of definitions that are made available.

```example
#eval("x + 1", scope: (x: 2)) \
#eval(
  "abc/xyz",
  mode: "math",
  scope: (
    abc: $a + b + c$,
    xyz: $x + y + z$,
  ),
)
```
    #[named]
    #[default]
    scope: Dict,


## foundations/module.rs

A collection of variables and functions that are commonly related to a
single theme.

A module can
- be built-in
- stem from a @reference:scripting:modules[file import]
- stem from a @reference:scripting:packages[package import] (and thus
  indirectly its entrypoint file)
- result from a call to the @plugin[plugin] function

You can access definitions from the module using
@reference:scripting:fields[field access notation] and interact with it
using the @reference:scripting:modules[import and include syntaxes].

```example
<<< #import "utils.typ"
<<< #utils.add(2, 5)

<<< #import utils: sub
<<< #sub(1, 4)
>>> #7
>>>
>>> #(-3)
```

You can check whether a definition is present in a module using the `{in}`
operator, with a string on the left-hand side. This can be useful to
@std:conditional-access[conditionally access] definitions in a module.

```example
#("table" in std) \
#("nope" in std)
```

Alternatively, it is possible to convert a module to a dictionary, and
therefore access its contents dynamically, using the
@dictionary.constructor[dictionary constructor].
    #[ty(cast)]
    #[derive(Clone, Hash)]
    pub struct Module {

The module's name.
    name: Option<EcoString>,

The reference-counted inner fields.
    inner: Arc<ModuleInner>,

The internal representation of a [`Module`].
    #[derive(Debug, Clone, Hash)]
    struct ModuleInner {

The top-level definitions that were bound in this module.
    scope: Scope,

The module's layoutable contents.
    content: Content,

The id of the file which defines the module, if any.
    file_id: Option<FileId>,

Create a new module.
    pub fn new(name: impl Into<EcoString>, scope: Scope) -> Self {

Create a new anonymous module without a name.
    pub fn anonymous(scope: Scope) -> Self {

Update the module's name.
    pub fn with_name(mut self, name: impl Into<EcoString>) -> Self {

Update the module's scope.
    pub fn with_scope(mut self, scope: Scope) -> Self {

Update the module's content.
    pub fn with_content(mut self, content: Content) -> Self {

Update the module's file id.
    pub fn with_file_id(mut self, file_id: FileId) -> Self {

Get the module's name.
    pub fn name(&self) -> Option<&EcoString> {

Access the module's scope.
    pub fn scope(&self) -> &Scope {

Access the module's file id.

Some modules are not associated with a file, like the built-in modules.
    pub fn file_id(&self) -> Option<FileId> {

Access the module's scope, mutably.
    pub fn scope_mut(&mut self) -> &mut Scope {

Try to access a definition in the module.
    pub fn field(&self, field: &str, sink: impl WarningSink) -> StrResult<&Value> {

Extract the module's content.
    pub fn content(self) -> Content {


## foundations/none.rs

A value that indicates the absence of any other value.

The none type has exactly one value: `{none}`.

When inserted into the document, it is not visible. This is also the value
that is produced by empty code blocks. It can be
@reference:scripting:blocks[joined] with any value, yielding the other
value.

= Example <example>
```example
Not visible: #none
```
    #[ty(cast, name = "none")]
    #[derive(Default, Copy, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    pub struct NoneValue;


## foundations/ops.rs

Bail with a type mismatch error.
    macro_rules! mismatch {

Join a value with another value.
    pub fn join(lhs: Value, rhs: Value) -> StrResult<Value> {

Apply the unary plus operator to a value.
    pub fn pos(value: Value) -> HintedStrResult<Value> {

Compute the negation of a value.
    pub fn neg(value: Value) -> HintedStrResult<Value> {

Compute the sum of two values.
    pub fn add(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Compute the difference of two values.
    pub fn sub(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Compute the product of two values.
    pub fn mul(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Compute the quotient of two values.
    pub fn div(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Whether a value is a numeric zero.
    fn is_zero(v: &Value) -> bool {

Try to divide two lengths.
    fn try_div_length(a: Length, b: Length) -> StrResult<f64> {

Try to divide two relative lengths.
    fn try_div_relative(a: Rel<Length>, b: Rel<Length>) -> StrResult<f64> {

Compute the logical "not" of a value.
    pub fn not(value: Value) -> HintedStrResult<Value> {

Compute the logical "and" of two values.
    pub fn and(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Compute the logical "or" of two values.
    pub fn or(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Compute whether two values are equal.
    pub fn eq(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Compute whether two values are unequal.
    pub fn neq(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Compute how a value compares with another value.
    pub fn $name(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Determine whether two values are equal.
    pub fn equal(lhs: &Value, rhs: &Value) -> bool {

Compare two values.
    pub fn compare(lhs: &Value, rhs: &Value) -> StrResult<Ordering> {

Try to compare two values.
    fn try_cmp_values<T: PartialOrd + Repr>(a: &T, b: &T) -> StrResult<Ordering> {

Try to compare two datetimes.
    fn try_cmp_datetimes(a: &Datetime, b: &Datetime) -> StrResult<Ordering> {

Try to compare arrays of values lexicographically.
    fn try_cmp_arrays(a: &[Value], b: &[Value]) -> StrResult<Ordering> {

Test whether one value is "in" another one.
    pub fn in_(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Test whether one value is "not in" another one.
    pub fn not_in(lhs: Value, rhs: Value) -> HintedStrResult<Value> {

Test for containment.
    pub fn contains(lhs: &Value, rhs: &Value) -> Option<bool> {


## foundations/path.rs

A file system path.

When splitting up your project or package across multiple files, or
referencing resources such as images or bibliographies, you'll need to
interact with _paths._

= Path strings <path-strings>
Commonly, paths are simply expressed as @str[strings]. Built-in functions
that expect paths typically also accept strings. For instance, you can
write:

```typ
#figure(
  // Path to an image
  image("tiger.jpg"),
  caption: [A tiger],
)

// Path to a Typst file
#include "chapter.typ"
```

There are two kinds of such path strings: Relative and absolute.

- A *relative path* resolves in relation to the parent directory of the
  Typst file where the function is called. While this is the default, a path
  can also be explicitly specified as being relative by starting it with
  `./`.

  ```typ
  #image("images/logo.png")
  #image("./images/logo.png") // This is equivalent
  ```

- An *absolute path* always resolves relative to the
  @path:project-root[_root_] of the project. Such a path is indicated by a
  leading `/`:

  ```typ
  #image("/assets/logo.png")
  ```

Paths consist of segments that are separated by forward slashes, with
interior segments indicating directories and the final one a file or a
directory. There are two path components that are treated specially:

- The segment `.` refers to the _current_ directory. This is why
  `{"./image.png"}` and `{"image.png"}` are equivalent.

- The segment `..` refers to the _parent_ directory. If you have three files
  `main.typ`, `utils.typ`, and `text/chapter1.typ`, then you can reference
  your utility file from chapter 1 through the path `{"../utils.typ"}`.

= #short-or-long[Path Type][The path type] <path-type>
For most typical usage of paths, strings are all you need. However,
sometimes you need a bit more control. For instance, you may want to resolve
a path relative to the file you are currently writing in, but then pass it
to a package and let the package read from the path. This is where the path
type comes in.

With it, you can fully resolve a path string relative to the file where you
construct it. Any following operations performed with the path (such as a
file read or an image load), will then behave the same regardless of where
in the code they occur.

Here's an example of how we could have a `main.typ` with a `data.json` file
directly next to it and still let a package we've built read that file.

```typ
// This is main.typ, with data.json next to it.
#import "@local/my-pkg:0.1.0": process
#let data-path = path("data.json")
#process(data-path)
```

= Roots <roots>
== #short-or-long[Project Root][The project root] <project-root>
For security and reproducibility reasons, Typst encapsulates file access. A
Typst project can only access paths within its _project root._ If you try to
create or access a path outside of this root, you'll get an error:

```typ
// ❌ Error: path `"../secret.txt"` would escape the project root
#path("../secret.txt")
```

By default, the project root is the parent directory of the main Typst file.
If you wish to use another folder as the root of your project, you can use
the CLI's `--root` flag:

```bash
typst compile --root .. file.typ
```

Make sure that the main file is contained in the folder's subtree, so that
Typst can access it.

In the web app, the project itself is the root directory. You can always
read all files within it, no matter which one is previewed (via the eye
toggle next to each Typst file in the file panel).

== Package roots <package-roots>
Just like the project, each package you import has its own root. Within a
package, absolute paths point to the package root rather than the project
root. On its own, code in a package cannot construct a path that lives in
the project or another package.

If you need to provide a package with resources from the project (such as a
logo image), you can do so by explicitly creating a path to the resource in
your code with the @path.constructor[path constructor]. You can then pass
the resulting path to the package. An example of this is shown in the
section @path:path-type["The path type"] above.

Alternatively, you can perform the path operation in your code and pass the
result to the package. This could, for example, be the result of a @read
call or a complete image (e.g. as a named parameter
`{logo: image("mylogo.svg")}`). Note that if you pass an image to a package
like this, you can still customize the image's appearance with a set rule
within the package.

= Further operations <further-operations>
For now, the path type's purpose is limited to correctly handling and
transferring paths across files in your project and packages. In the future,
it may enable additional capabilities like checking for the existence of a
file or enumerating files in a directory.
    #[ty(scope, name = "path")]
    #[derive(Debug, Clone, PartialEq, Hash)]
    type RootedPath;

    #[scope(ext)]
Creates a path from a string.

```typ
// A relative path without a leading slash.
// May optionally start with `./`.
#path("relative/path/to/file.typ")
#path("./relative/path/to/file.typ")

// An absolute path with a leading slash.
#path("/absolute/path/to/file.typ")
```
    #[func(constructor)]
    pub fn construct(

Converts a string or path to a path.

If this is a @path:path-strings[path string]:
- If the path is absolute, it is resolved relative to the root of
  the project or package in which this function is called.
- If the path is relative, it is resolved relative to the file where
  this function is called.

If this is already a `path`, it is returned unchanged.
    path: Spanned<PathOrStr>,

A string or a path.

This type is commonly accepted by functions that read from a path.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum PathOrStr {

Resolves this path or string relative to the file that resides at
`within`.

The path string may be absolute or relative. If relative, it's resolved
relative to the parent directory of `within` (which should point to a
file rather than a directory).
    pub fn resolve(&self, within: FileId) -> HintedStrResult<RootedPath> {

[Resolves](Self::resolve) the path if `within` is `Some(_)` or returns
an error that the file system could not be accessed, otherwise.
    pub fn resolve_if_some(&self, within: Option<FileId>) -> HintedStrResult<RootedPath> {

Format the user-facing error message for path resolving.
    fn format_resolve_error(err: PathError, root: &VirtualRoot, path: &str) -> HintedString {

A path in bundle output.

Unlike `PathOrStr`, a string cast through this is always an absolute path
instead of being resolve relative to a file. This is not used for normal
paths in Typst files, but rather for output file paths in bundle mode.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct BundlePath(VirtualPath);

Wraps a virtual path, ensuring it has at least one component.
    pub fn new(path: VirtualPath) -> StrResult<Self> {

Extracts the contained virtual path.
    pub fn into_inner(self) -> VirtualPath {

Format the user-facing error message for virtual path casts.
    fn format_bundle_error(err: PathError, path: &str) -> HintedString {


## foundations/plugin.rs

Loads a WebAssembly module.

The resulting @module[module] will contain one Typst @function[function] for
each function export of the loaded WebAssembly module.

Typst WebAssembly plugins need to follow a specific
@plugin:protocol[protocol]. To run as a plugin, a program needs to be
compiled to a 32-bit shared WebAssembly library. Plugin functions may accept
multiple @bytes[byte buffers] as arguments and return a single byte buffer.
They should typically be wrapped in idiomatic Typst functions that perform
the necessary conversions between native Typst types and bytes by leveraging
@str.constructor[`str`], @bytes.constructor[`bytes`], and
@reference:data-loading[data loading functions].

For security reasons, plugins run in isolation from your system. This means
that printing, reading files, or similar things are not supported.

= Example <example>
```example
#let myplugin = plugin("hello.wasm")
#let concat(a, b) = str(
  myplugin.concatenate(
    bytes(a),
    bytes(b),
  )
)

#concat("hello", "world")
```

Since the plugin function returns a module, it can be used with import
syntax:

```typ
#import plugin("hello.wasm"): concatenate
```

= Purity <purity>
Plugin functions *must be pure:* A plugin function call must not have any
observable side effects on future plugin calls and given the same arguments,
it must always return the same value.

The reason for this is that Typst functions must be pure (which is quite
fundamental to the language design) and, since Typst function can call
plugin functions, this requirement is inherited. In particular, if a plugin
function is called twice with the same arguments, Typst might cache the
results and call your function only once. Moreover, Typst may run multiple
instances of your plugin in multiple threads, with no state shared between
them.

Typst does not enforce plugin function purity (for efficiency reasons), but
calling an impure function will lead to unpredictable and irreproducible
results and must be avoided.

That said, mutable operations _can be_ useful for plugins that require
costly runtime initialization. Due to the purity requirement, such
initialization cannot be performed through a normal function call. Instead,
Typst exposes a @plugin.transition[plugin transition API], which executes a
function call and then creates a derived module with new functions which
will observe the side effects produced by the transition call. The original
plugin remains unaffected.

= Plugins and Packages <plugins-and-packages>
Any Typst code can make use of a plugin simply by including a WebAssembly
file and loading it. However, because the byte-based plugin interface is
quite low-level, plugins are typically exposed through a package containing
the plugin and idiomatic wrapper functions.

= WASI <wasi>
Many compilers will use the #link("https://wasi.dev/")[WASI ABI] by default
or as their only option (e.g. emscripten), which allows printing, reading
files, etc. This ABI will not directly work with Typst. You will either need
to compile to a different target or
#link("https://github.com/typst-community/wasm-minimal-protocol/tree/main/crates/wasi-stub")[stub all functions].

= Protocol <protocol>
To be used as a plugin, a WebAssembly module must conform to the following
protocol:

== Exports <exports>
A plugin module can export functions to make them callable from Typst. To
conform to the protocol, an exported function should:

- Take `n` 32-bit integer arguments `a_1`, `a_2`, ..., `a_n` (interpreted as
  lengths, so `usize/size_t` may be preferable), and return one 32-bit
  integer.

- The function should first allocate a buffer `buf` of length
  `a_1 + a_2 + ... + a_n`, and then call
  `wasm_minimal_protocol_write_args_to_buffer(buf.ptr)`.

- The `a_1` first bytes of the buffer now constitute the first argument, the
  `a_2` next bytes the second argument, and so on.

- The function can now do its job with the arguments and produce an output
  buffer. Before returning, it should call
  `wasm_minimal_protocol_send_result_to_host` to send its result back to the
  host.

- To signal success, the function should return `0`.

- To signal an error, the function should return `1`. The written buffer is
  then interpreted as an UTF-8 encoded error message.

== Imports <imports>
Plugin modules need to import two functions that are provided by the
runtime. (Types and functions are described using WAT syntax.)

- `(import "typst_env" "wasm_minimal_protocol_write_args_to_buffer" (func (param i32)))`

  Writes the arguments for the current function into a plugin-allocated
  buffer. When a plugin function is called, it
  @plugin:exports[receives the lengths] of its input buffers as arguments.
  It should then allocate a buffer whose capacity is at least the sum of
  these lengths. It should then call this function with a `ptr` to the
  buffer to fill it with the arguments, one after another.

- `(import "typst_env" "wasm_minimal_protocol_send_result_to_host" (func (param i32 i32)))`

  Sends the output of the current function to the host (Typst). The first
  parameter shall be a pointer to a buffer (`ptr`), while the second is the
  length of that buffer (`len`). The memory pointed at by `ptr` can be freed
  immediately after this function returns. If the message should be
  interpreted as an error message, it should be encoded as UTF-8.

= Resources <resources>
For more resources, check out the
#link("https://github.com/typst-community/wasm-minimal-protocol")[wasm-minimal-protocol repository].
It contains:

- A list of example plugin implementations and a test runner for these
  examples
- Wrappers to help you write your plugin in Rust
- A stubber for WASI
    #[func(scope)]
    pub fn plugin(

A path to a WebAssembly file or raw WebAssembly bytes.
    source: Spanned<DataSource>,

    #[scope]
Calls a plugin function that has side effects and returns a new module
with plugin functions that are guaranteed to have observed the results
of the mutable call.

Note that calling an impure function through a normal function call
(without use of the transition API) is forbidden and leads to
unpredictable behaviour. Read the @plugin:purity[section on purity] for
more details.

In the example below, we load the plugin `hello-mut.wasm` which exports
two functions: The `get()` function retrieves a global array as a
string. The `add(value)` function adds a value to the global array.

We call `add` via the transition API. The call `mutated.get()` on the
derived module will observe the addition. Meanwhile the original module
remains untouched as demonstrated by the `base.get()` call.

_Note:_ Due to limitations in the internal WebAssembly implementation,
the transition API can only guarantee to reflect changes in the plugin's
memory, not in WebAssembly globals. If your plugin relies on changes to
globals being visible after transition, you might want to avoid use of
the transition API for now. We hope to lift this limitation in the
future.

```typ
#let base = plugin("hello-mut.wasm")
#assert.eq(base.get(), "[]")

#let mutated = plugin.transition(base.add, "hello")
#assert.eq(base.get(), "[]")
#assert.eq(mutated.get(), "[hello]")
```
    #[func]
    pub fn transition(

The plugin function to call.
    func: PluginFunc,

The byte buffers to call the function with.
    #[variadic]
    arguments: Vec<Bytes>,

A function loaded from a WebAssembly plugin.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct PluginFunc {

The underlying plugin, shared by this and the other functions.
    plugin: Arc<Plugin>,

The name of the plugin function.
    name: EcoString,

The name of the plugin function.
    pub fn name(&self) -> &EcoString {

Call the WebAssembly function with the given arguments.
    #[comemo::memoize]
    #[typst_macros::time(name = "call plugin")]
    pub fn call(&self, args: Vec<Bytes>) -> StrResult<Bytes> {

Transition a plugin and turn the result into a module.
    #[comemo::memoize]
    #[typst_macros::time(name = "transition plugin")]
    pub fn transition(&self, args: Vec<Bytes>) -> StrResult<Module> {

A plugin with potentially multiple instances for multi-threaded
execution.
    struct Plugin {

Shared by all variants of the plugin.
    base: Arc<PluginBase>,

A pool of plugin instances.

When multiple plugin calls run concurrently due to multi-threading, we
create new instances whenever we run out of ones.
    pool: Mutex<Vec<PluginInstance>>,

A snapshot that new instances should be restored to.
    snapshot: Option<Snapshot>,

A combined hash that incorporates all function names and arguments used
in transitions of this plugin, such that this plugin has a deterministic
hash and equality check that can differentiate it from "siblings" (same
base, different transitions).
    fingerprint: u128,

Create a plugin and turn it into a module.
    #[comemo::memoize]
    #[typst_macros::time(name = "load plugin")]
    fn module(bytes: Bytes) -> StrResult<Module> {

Create a new plugin from raw WebAssembly bytes.
    fn new(bytes: Bytes) -> StrResult<Self> {

Execute a function with access to an instance.
    fn call(&self, func: &str, args: Vec<Bytes>) -> StrResult<Bytes> {

Call a mutable plugin function, producing a new mutable whose functions
are guaranteed to be able to observe the mutation.
    fn transition(&self, func: &str, args: Vec<Bytes>) -> StrResult<Plugin> {

Acquire an instance from the pool (or create a new one).
    fn acquire(&self) -> StrResult<PluginInstance> {

Turn a plugin into a Typst module containing plugin functions.
    fn into_module(self) -> Module {

Shared by all pooled & transitioned variants of the plugin.
    struct PluginBase {

The raw WebAssembly bytes.
    bytes: Bytes,

The compiled WebAssembly module.
    module: wasmi::Module,

A linker used to create a `Store` for execution.
    linker: wasmi::Linker<CallData>,

An single plugin instance for single-threaded execution.
    struct PluginInstance {

The underlying wasmi instance.
    instance: wasmi::Instance,

The execution store of this concrete plugin instance.
    store: wasmi::Store<CallData>,

A snapshot of a plugin instance.
    struct Snapshot {

The number of pages in the main memory.
    mem_pages: u64,

The data in the main memory.
    mem_data: Vec<u8>,

Create a new execution instance of a plugin, potentially restoring
a snapshot.
    #[typst_macros::time(name = "create plugin instance")]
    fn new(base: &PluginBase, snapshot: Option<&Snapshot>) -> StrResult<PluginInstance> {

Call a plugin function with byte arguments.
    fn call(&mut self, func: &str, args: Vec<Bytes>) -> StrResult<Bytes> {

Creates a snapshot of this instance from which another one can be
initialized.
    #[typst_macros::time(name = "save snapshot")]
    fn snapshot(&self) -> Snapshot {

Restores the instance to a snapshot.
    #[typst_macros::time(name = "restore snapshot")]
    fn restore(&mut self, snapshot: &Snapshot) {

Retrieves a handle to the plugin's main memory.
    fn memory(&self) -> Memory {

The persistent store data used for communication between store and host.
    #[derive(Default)]
    struct CallData {

Arguments for a current call.
    args: Vec<Bytes>,

The results of the current call.
    output: Vec<u8>,

A memory error that occurred during execution of the current call.
    memory_error: Option<MemoryError>,

If there was an error reading/writing memory, keep the offset + length to
display an error message.
    struct MemoryError {

Write the arguments to the plugin function into the plugin's memory.
    fn wasm_minimal_protocol_write_args_to_buffer(

Extracts the output of the plugin function from the plugin's memory.
    fn wasm_minimal_protocol_send_result_to_host(


## foundations/repr.rs

The Unicode minus sign.
    pub const MINUS_SIGN: &str = "\u{2212}";

Returns the string representation of a value.

When inserted into content, most values are displayed as this representation
in monospace with syntax-highlighting. The exceptions are `{none}`,
integers, floats, strings, content, and functions.

= Example <example>
```example
#none vs #repr(none) \
#"hello" vs #repr("hello") \
#(1, 2) vs #repr((1, 2)) \
#[*Hi*] vs #repr([*Hi*])
```

= #short-or-long[Debugging Only][For debugging purposes only] <debugging-only>
This function is for debugging purposes. Its output should not be considered
stable and may change at any time.

To be specific, having the same `repr` does not guarantee that values are
equivalent, and `repr` is not a strict inverse of @eval. In the following
example, for readability, the @length is rounded to two significant digits
and the parameter list and body of the @function:unnamed[unnamed `function`]
are omitted.

```example
#assert(2pt / 3 < 0.67pt)
#repr(2pt / 3)

#repr(x => x + 1)
```
    #[func(title = "Representation")]
    pub fn repr(

The value whose string representation to produce.
    value: Value,

A trait that defines the `repr` of a Typst value.
    pub trait Repr {

Return the debug representation of the value.
    fn repr(&self) -> EcoString;

Format an integer in a base.
    pub fn format_int_with_base(mut n: i64, base: i64) -> EcoString {

Converts a float to a string representation with a specific precision and a
unit, all with a single allocation.

The returned string is always valid Typst code. As such, it might not be a
float literal. For example, it may return `"float.inf"`.
    pub fn format_float(

Converts a float to a string representation with a precision of three
decimal places. This is intended to be used as part of a larger structure
containing multiple float components, such as colors.
    pub fn format_float_component(value: f64) -> EcoString {

Converts a float to a string representation with a precision of two decimal
places, followed by a unit.
    pub fn format_float_with_unit(value: f64, unit: &str) -> EcoString {

Converts a float to a string that can be used to display the float as text.
    pub fn display_float(value: f64) -> EcoString {

Formats pieces separated with commas and a final "and" or "or".
    pub fn separated_list(pieces: &[impl AsRef<str>], last: &str) -> String {

Formats a comma-separated list.

Tries to format horizontally, but falls back to vertical formatting if the
pieces are too long.
    pub fn pretty_comma_list(pieces: &[impl AsRef<str>], trailing_comma: bool) -> String {

Formats an array-like construct.

Tries to format horizontally, but falls back to vertical formatting if the
pieces are too long.
    pub fn pretty_array_like(parts: &[impl AsRef<str>], trailing_comma: bool) -> String {


## foundations/scope.rs

A stack of scopes.
    #[derive(Debug, Default, Clone)]
    pub struct Scopes<'a> {

The active scope.
    pub top: Scope,

The stack of lower scopes.
    pub scopes: Vec<Scope>,

The standard library.
    pub base: Option<&'a Library>,

Create a new, empty hierarchy of scopes.
    pub fn new(base: Option<&'a Library>) -> Self {

Enter a new scope.
    pub fn enter(&mut self) {

Exit the topmost scope.

This panics if no scope was entered.
    pub fn exit(&mut self) {

Try to access a binding immutably.
    pub fn get(&self, var: &str) -> HintedStrResult<&Binding> {

Try to access a binding mutably.
    pub fn get_mut(&mut self, var: &str) -> HintedStrResult<&mut Binding> {

Try to access a binding immutably in math.
    pub fn get_in_math(&self, var: &str) -> HintedStrResult<&Binding> {

Check if an std variable is shadowed.
    pub fn check_std_shadowed(&self, var: &str) -> bool {

A map from binding names to values.
    #[derive(Default, Clone)]
    pub struct Scope {

Scope construction.
    impl Scope {

Create a new empty scope.
    pub fn new() -> Self {

Create a new scope with duplication prevention.
    pub fn deduplicating() -> Self {

Enter a new category.
    pub fn start_category(&mut self, category: Category) {

Reset the category.
    pub fn reset_category(&mut self) {

Define a native function through a Rust type that shadows the function.
    #[track_caller]
    pub fn define_func<T: NativeFunc>(&mut self) -> &mut Binding {

Define a native function with raw function data.
    #[track_caller]
    pub fn define_func_with_data(

Define a native type.
    #[track_caller]
    pub fn define_type<T: NativeType>(&mut self) -> &mut Binding {

Define a native element.
    #[track_caller]
    pub fn define_elem<T: NativeElement>(&mut self) -> &mut Binding {

Define a built-in with compile-time known name and returns a mutable
reference to it.

When the name isn't compile-time known, you should instead use:
- `Vm::bind` if you already have [`Binding`]
- `Vm::define`  if you only have a [`Value`]
- [`Scope::bind`](Self::bind) if you are not operating in the context of
  a `Vm` or if you are binding to something that is not an AST
  identifier (e.g. when constructing a dynamic
  [`Module`](super::Module))
    #[track_caller]
    pub fn define(&mut self, name: &'static str, value: impl IntoValue) -> &mut Binding {

Scope manipulation and access.
    impl Scope {

Inserts a binding into this scope and returns a mutable reference to it.

Prefer `Vm::bind` if you are operating in the context of a `Vm`.
    pub fn bind(&mut self, name: EcoString, binding: Binding) -> &mut Binding {

Try to access a binding immutably.
    pub fn get(&self, var: &str) -> Option<&Binding> {

Try to access a binding mutably.
    pub fn get_mut(&mut self, var: &str) -> Option<&mut Binding> {

Iterate over all definitions.
    pub fn iter(&self) -> impl Iterator<Item = (&EcoString, &Binding)> {

Defines the associated scope of a Rust type.
    pub trait NativeScope {

The constructor function for the type, if any.
    fn constructor() -> Option<&'static NativeFuncData>;

Get the associated scope for the type.
    fn scope() -> Scope;

A bound value with metadata.
    #[derive(Debug, Clone, Hash)]
    pub struct Binding {

The bound value.
    value: Value,

The kind of binding, determines how the value can be accessed.
    kind: BindingKind,

A span associated with the binding.
    span: Span,

The category of the binding.
    category: Option<Category>,

The deprecation information if this item is deprecated.
    deprecation: Option<Box<Deprecation>>,

The different kinds of slots.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    enum BindingKind {

A normal, mutable binding.
    Normal,

A captured copy of another variable.
    Captured(Capturer),

Create a new binding with a span marking its definition site.
    pub fn new(value: impl IntoValue, span: Span) -> Self {

Create a binding without a span.
    pub fn detached(value: impl IntoValue) -> Self {

Marks this binding as deprecated, with the given `message`.
    pub fn deprecated(&mut self, deprecation: Deprecation) -> &mut Self {

Read the value.
    pub fn read(&self) -> &Value {

Read the value, checking for deprecation.

As the `sink`
- pass `()` to ignore the message.
- pass `(&mut engine, span)` to emit a warning into the engine.
    pub fn read_checked(&self, mut sink: impl WarningSink) -> &Value {

Try to write to the value.

This fails if the value is a read-only closure capture.
    pub fn write(&mut self) -> StrResult<&mut Value> {

Create a copy of the binding for closure capturing.
    pub fn capture(&self, capturer: Capturer) -> Self {

A span associated with the stored value.
    pub fn span(&self) -> Span {

A deprecation message for the value, if any.
    pub fn deprecation(&self) -> Option<&Deprecation> {

The category of the value, if any.
    pub fn category(&self) -> Option<Category> {

What the variable was captured by.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum Capturer {

Captured by a function / closure.
    Function,

Captured by a context expression.
    Context,

Information about a deprecated binding.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Deprecation {

A deprecation message for the definition.
    message: &'static str,

A version in which the deprecated binding is planned to be removed.
    until: Option<&'static str>,

Creates new deprecation info with a default message to display when
emitting the deprecation warning.
    pub fn new() -> Self {

Set the message to display when emitting the deprecation warning.
    pub fn with_message(mut self, message: &'static str) -> Self {

Set the version in which the binding is planned to be removed.
    pub fn with_until(mut self, version: &'static str) -> Self {

The message to display when emitting the deprecation warning.
    pub fn message(&self) -> &'static str {

The version in which the binding is planned to be removed.
    pub fn until(&self) -> Option<&'static str> {

The error message when trying to mutate a variable from the standard
library.
    #[cold]
    fn cannot_mutate_constant(var: &str) -> HintedString {

The error message when a variable wasn't found.
    #[cold]
    fn unknown_variable(var: &str) -> HintedString {

The error message when a variable wasn't found it math.
    #[cold]
    fn unknown_variable_math(var: &str, in_global: bool) -> HintedString {


## foundations/selector.rs

A helper macro to create a field selector used in [`Selector::Elem`]
    #[macro_export]
    #[doc(hidden)]
    macro_rules! __select_where {

A filter for selecting elements within the document.

To construct a selector you can:
- use an @function:element-functions[element function]
- filter for an element function with @function.where[specific fields]
- use a @str[string] or @regex[regular expression]
- use a @label[`{<label>}`]
- use a @location
- call the @selector constructor to convert any of the above types into a
  selector value and use the methods below to refine it

Selectors are used to @reference:styling:show-rules[apply styling rules] to
elements. You can also use selectors to @query[query] the document for
certain types of elements.

Furthermore, you can pass a selector to several of Typst's built-in
functions to configure their behaviour. One such example is the
@outline[outline] where it can be used to change which elements are listed
within the outline.

Multiple selectors can be combined using the methods shown below. However,
not all kinds of selectors are supported in all places, at the moment.

= Example <example>
```example
#context query(
  heading.where(level: 1)
    .or(heading.where(level: 2))
)

= This will be found
== So will this
=== But this will not.
```
    #[ty(scope, cast)]
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum Selector {

Matches a specific type of element.

If there is a dictionary, only elements with the fields from the
dictionary match.
    Elem(Element, Option<SmallVec<[(u8, Value); 1]>>),

Matches the element at the specified location.
    Location(Location),

Matches elements with a specific label.
    Label(Label),

Matches text elements through a regular expression.
    Regex(Regex),

Matches elements with a specific capability.

This is not exposed, but used internally.
    Can(TypeId),

Matches if any of the subselectors match.
    Or(EcoVec<Self>),

Matches if all of the subselectors match.
    And(EcoVec<Self>),

Matches all matches of `selector` before `end`.
    Before { selector: Arc<Self>, end: Arc<Self>, inclusive: bool },

Matches all matches of `selector` after `start`.
    After { selector: Arc<Self>, start: Arc<Self>, inclusive: bool },

Matches all matches of `selector` that are strictly within `ancestor`.

This is not yet exposed, but used internally.
    Within { selector: Arc<Self>, ancestor: Arc<Self> },

Define a simple text selector.
    pub fn text(text: &str) -> StrResult<Self> {

Define a regex selector.
    pub fn regex(regex: Regex) -> StrResult<Self> {

Define a simple [`Selector::Can`] selector.
    pub fn can<T: ?Sized + Any>() -> Self {

Whether the selector matches for the target.
    pub fn matches(&self, target: &Content, styles: Option<StyleChain>) -> bool {

    #[scope]
Turns a value into a selector. The following values are accepted:
- An element function like a `heading` or `figure`.
- A @str[string] or @regex[regular expression].
- A `{<label>}`.
- A @location.
- A more complex selector like `{heading.where(level: 1)}`.
    #[func(constructor)]
    pub fn construct(

Can be an element function like a `heading` or `figure`, a
`{<label>}` or a more complex selector like
`{heading.where(level: 1)}`.
    target: Selector,

Selects all elements that match this or any of the other selectors.
    #[func]
    pub fn or(

The other selectors to match on.
    #[variadic]
    others: Vec<Selector>,

Selects all elements that match this and all of the other selectors.
    #[func]
    pub fn and(

The other selectors to match on.
    #[variadic]
    others: Vec<Selector>,

Returns a modified selector that will only match elements that occur
before the first match of `end`.

_Note:_ This selector is currently only supported with introspection
functions, not in show rules.
    #[func]
    pub fn before(

The original selection will end at the first match of `end`.
    end: LocatableSelector,

Whether `end` itself should match or not. This is only relevant if
both selectors match the same type of element. Defaults to `{true}`.
    #[named]
    #[default(true)]
    inclusive: bool,

Returns a modified selector that will only match elements that occur
after the first match of `start`.

_Note:_ This selector is currently only supported with introspection
functions, not in show rules.
    #[func]
    pub fn after(

The original selection will start at the first match of `start`.
    start: LocatableSelector,

Whether `start` itself should match or not. This is only relevant if
both selectors match the same type of element. Defaults to `{true}`.
    #[named]
    #[default(true)]
    inclusive: bool,

Returns a modified selector that will only match elements that are
contained within any elements matching the `ancestor` selector.

#example(
  title: "Finding strong elements in lists",
  ```
  *Strong emphasis* that does not count.

  - An *important* word
  - Another *key* word

  Strong elements in lists:
  #context {
    query(selector(strong).within(list))
      .map(it => it.body)
      .join[, ]
  }
  ```
)

This can also be used in combination with @here to find all matches of a
selector within a @reference:context[context] expression. This can be
quite useful to have an introspection return results local to some
component you are building.

#example(
  title: "Counting elements locally in a context block",
  ```
  #let count(sel, body) = context {
    let n = query(selector(sel).within(here())).len()
    [#body (#n matches)]
  }

  - #count(emph)[Has _two_ matching _elements_]
  - #count(strong)[Has *one* matching element]
  ```
)

_Note:_ This selector is currently only supported with introspection
functions, not in show rules.
    #[func]
    pub fn within(

Only matches of `self` that are descendants of any element matching
this selector will be included in the output.

An element is not considered its own ancestor.
    ancestor: LocatableSelector,

A selector that can be used with `query`.

Hopefully, this is made obsolete by a more powerful query mechanism in the
future.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub struct LocatableSelector(pub Selector);

Resolve this selector into a location that is guaranteed to be unique.
    pub fn resolve_unique(

A selector that can be used with show rules.

Hopefully, this is made obsolete by a more powerful showing mechanism in the
future.
    #[derive(Clone, PartialEq, Hash)]
    pub struct ShowableSelector(pub Selector);


## foundations/str.rs

Create a new [`Str`] from a format string.
    #[macro_export]
    #[doc(hidden)]
    macro_rules! __format_str {

A sequence of Unicode codepoints.

You can iterate over the grapheme clusters of the string using a
@reference:scripting:loops[for loop]. Grapheme clusters are basically
characters but keep together things that belong together, e.g. multiple
codepoints that together form a flag emoji. Strings can be added with the
`+` operator, @reference:scripting:blocks[joined together] and multiplied
with integers.

Typst provides utility methods for string manipulation. Many of these
methods (e.g., @str.split[`split`], @str.trim[`trim`] and
@str.replace[`replace`]) operate on _patterns:_ A pattern can be either a
string or a @regex[regular expression]. This makes the methods quite
versatile.

All lengths and indices are expressed in terms of UTF-8 bytes. Indices are
zero-based and negative indices wrap around to the end of the string.

You can convert a value to a string with the `str` constructor.

= Example <example>
```example
#"hello world!" \
#"\"hello\n  world\"!" \
#"1 2 3".split() \
#"1,2;3".split(regex("[,;]")) \
#(regex("\\d+") in "ten euros") \
#(regex("\\d+") in "10 euros")
```

= #short-or-long[Escapes][Escape sequences] <escapes>
Just like in markup, you can escape a few symbols in strings:
- `[\\]` for a backslash
- `[\"]` for a quote
- `[\n]` for a newline
- `[\r]` for a carriage return
- `[\t]` for a tab
- `[\u{1f600}]` for a hexadecimal Unicode escape sequence
    #[ty(scope, cast, title = "String")]
    #[derive(Default, Clone, Eq, PartialEq, Ord, PartialOrd, Hash)]
    #[derive(Serialize, Deserialize)]
    #[serde(transparent)]
    pub struct Str(EcoString);

Create a new, empty string.
    pub fn new() -> Self {

Return `true` if the length is 0.
    pub fn is_empty(&self) -> bool {

Repeat the string a number of times.
    pub fn repeat(&self, n: usize) -> StrResult<Self> {

A string slice containing the entire string.
    pub fn as_str(&self) -> &str {

Resolve an index or throw an out of bounds error.
    fn locate(&self, index: i64) -> StrResult<usize> {

Resolve an index, if it is within bounds and on a valid char boundary.

`index == len` is considered in bounds.
    fn locate_opt(&self, index: i64) -> StrResult<Option<usize>> {

    #[scope]
Converts a value to a string.

- Integers are formatted in base 10. This can be overridden with the
  optional `base` parameter.
- Floats are formatted in base 10 and never in exponential notation.
- Negative integers and floats are formatted with the Unicode minus sign
  ("−" U+2212) instead of the ASCII minus sign ("-" U+002D).
- From labels the name is extracted.
- Bytes are decoded as UTF-8.

If you wish to convert from and to Unicode code points, see the
@str.to-unicode[`to-unicode`] and @str.from-unicode[`from-unicode`]
functions.

```example
#str(10) \
#str(4000, base: 16) \
#str(2.7) \
#str(1e8) \
#str(<intro>)
```
    #[func(constructor)]
    pub fn construct(

The value that should be converted to a string.
    value: ToStr,

The base (radix) to display integers in, between 2 and 36.
    #[named]
    #[default(Spanned::detached(Base::Default))]
    base: Spanned<Base>,

The length of the string in UTF-8 encoded bytes.
    #[func(title = "Length")]
    pub fn len(&self) -> usize {

Extracts the first grapheme cluster of the string.

Returns the provided default value if the string is empty or fails with
an error if no default value was specified.
    #[func]
    pub fn first(

A default value to return if the string is empty.
    #[named]
    default: Option<Str>,

Extracts the last grapheme cluster of the string.

Returns the provided default value if the string is empty or fails with
an error if no default value was specified.
    #[func]
    pub fn last(

A default value to return if the string is empty.
    #[named]
    default: Option<Str>,

Extracts the first grapheme cluster after the specified index. Returns
the default value if the index is out of bounds or fails with an error
if no default value was specified.
    #[func]
    pub fn at(

The byte index. If negative, indexes from the back.
    index: i64,

A default value to return if the index is out of bounds.
    #[named]
    default: Option<Value>,

Extracts a substring of the string. Fails with an error if the start or
end index is out of bounds.
    #[func]
    pub fn slice(

The start byte index (inclusive). If negative, indexes from the
back.
    start: i64,

The end byte index (exclusive). If omitted, the whole slice until
the end of the string is extracted. If negative, indexes from the
back.
    #[default]
    end: Option<i64>,

The number of bytes to extract. This is equivalent to passing
`start + count` as the `end` position. Mutually exclusive with
`end`.
    #[named]
    count: Option<i64>,

Returns the grapheme clusters of the string as an array of substrings.
    #[func]
    pub fn clusters(&self) -> Array {

Returns the Unicode codepoints of the string as an array of substrings.
    #[func]
    pub fn codepoints(&self) -> Array {

Converts a character into its corresponding code point.

```example
#"a".to-unicode() \
#("a\u{0300}"
   .codepoints()
   .map(str.to-unicode))
```
    #[func]
    pub fn to_unicode(

The character that should be converted.
    character: char,

Converts a unicode code point into its corresponding string.

```example
#str.from-unicode(97)
```
    #[func]
    pub fn from_unicode(

The code point that should be converted.
    value: u32,

Normalizes the string to the given Unicode normal form.

This is useful when manipulating strings containing Unicode combining
characters.

```typ
#assert.eq("é".normalize(form: "nfd"), "e\u{0301}")
#assert.eq("ſ́".normalize(form: "nfkc"), "ś")
```
    #[func]
    pub fn normalize(

Whether the string contains the specified pattern.

This method also has dedicated syntax: You can write `{"bc" in "abcd"}`
instead of `{"abcd".contains("bc")}`.
    #[func]
    pub fn contains(

The pattern to search for.
    pattern: StrPattern,

Whether the string starts with the specified pattern.
    #[func]
    pub fn starts_with(

The pattern the string might start with.
    pattern: StrPattern,

Whether the string ends with the specified pattern.
    #[func]
    pub fn ends_with(

The pattern the string might end with.
    pattern: StrPattern,

Searches for the specified pattern in the string and returns the first
match as a string or `{none}` if there is no match.
    #[func]
    pub fn find(

The pattern to search for.
    pattern: StrPattern,

Searches for the specified pattern in the string and returns the index
of the first match as an integer or `{none}` if there is no match.
    #[func]
    pub fn position(

The pattern to search for.
    pattern: StrPattern,

Searches for the specified pattern in the string and returns a
dictionary with details about the first match or `{none}` if there is no
match.

The returned dictionary has the following keys:
- `start`: The start offset of the match
- `end`: The end offset of the match
- `text`: The text that matched.
- `captures`: An array containing a string for each matched capturing
  group. The first item of the array contains the first matched
  capturing, not the whole match! This is empty unless the `pattern` was
  a regex with capturing groups.

#example(
  title: "Shape of the returned dictionary",
  ```
  #let pat = regex("not (a|an) (apple|cat)")
  #"I'm a doctor, not an apple.".match(pat) \
  #"I am not a cat!".match(pat)
  ```
)

#example(
  title: "Different kinds of patterns",
  ```
  #assert.eq("Is there a".match("for this?"), none)
  #"The time of my life.".match(regex("[mit]+e"))
  ```
)
    #[func]
    pub fn match_(

The pattern to search for.
    pattern: StrPattern,

Searches for the specified pattern in the string and returns an array of
dictionaries with details about all matches. For details about the
returned dictionaries, see @str.match[above].

```example
#"Day by Day.".matches("Day")
```
    #[func]
    pub fn matches(

The pattern to search for.
    pattern: StrPattern,

Replace at most `count` occurrences of the given pattern with a
replacement string or function (beginning from the start). If no count
is given, all occurrences are replaced.
    #[func]
    pub fn replace(

The pattern to search for.
    pattern: StrPattern,

The string to replace the matches with or a function that gets a
dictionary for each match and can return individual replacement
strings.

The dictionary passed to the function has the same shape as the
dictionary returned by @str.match[`match`].
    replacement: Replacement,

If given, only the first `count` matches of the pattern are
replaced.
    #[named]
    count: Option<usize>,

Removes matches of a pattern from one or both sides of the string, once
or repeatedly and returns the resulting string.
    #[func]
    pub fn trim(

The pattern to search for. If `{none}`, trims white spaces.
    #[default]
    pattern: Option<StrPattern>,

Can be `{start}` or `{end}` to only trim the start or end of the
string. If omitted, both sides are trimmed.
    #[named]
    at: Option<StrSide>,

Whether to repeatedly removes matches of the pattern or just once.
Defaults to `{true}`.
    #[named]
    #[default(true)]
    repeat: bool,

Splits a string at matches of a specified pattern and returns an array
of the resulting parts.

When the empty string is used as a separator, it separates every
character (i.e., Unicode code point) in the string, along with the
beginning and end of the string. In practice, this means that the
resulting list of parts will contain the empty string at the start and
end of the list.
    #[func]
    pub fn split(

The pattern to split at. Defaults to whitespace.
    #[default]
    pattern: Option<StrPattern>,

Reverses the string.

More specifically, this returns a string with the same grapheme
clusters, in reversed order.

```example
#"Pirate flag: 🏴‍☠️".rev()
```
    #[func(title = "Reverse")]
    pub fn rev(&self) -> Str {

A value that can be cast to a string.
    pub enum ToStr {

A string value ready to be used as-is.
    Str(Str),

An integer about to be formatted in a given base.
    Int(i64),

Similar to `Option<i64>`, but the default value casts to `10` rather than
`none`, so that the right default value is documented.
    #[derive(Debug, Copy, Clone)]
    pub enum Base {

A Unicode normalization form.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum UnicodeNormalForm {

Canonical composition where e.g. accented letters are turned into a
single Unicode codepoint.
    #[string("nfc")]
    Nfc,

Canonical decomposition where e.g. accented letters are split into a
separate base and diacritic.
    #[string("nfd")]
    Nfd,

Like NFC, but using the Unicode compatibility decompositions.
    #[string("nfkc")]
    Nfkc,

Like NFD, but using the Unicode compatibility decompositions.
    #[string("nfkd")]
    Nfkd,

Convert an item of std's `match_indices` to a dictionary.
    fn match_to_dict((start, text): (usize, &str)) -> Dict {

Convert regex captures to a dictionary.
    fn captures_to_dict(cap: regex::Captures) -> Dict {

The out of bounds access error message.
    #[cold]
    fn out_of_bounds(index: i64, len: usize) -> EcoString {

The out of bounds access error message when no default value was given.
    #[cold]
    fn no_default_and_out_of_bounds(index: i64, len: usize) -> EcoString {

The char boundary access error message.
    #[cold]
    fn not_a_char_boundary(index: i64) -> EcoString {

The error message when the string is empty.
    #[cold]
    fn string_is_empty() -> EcoString {

A regular expression.

Can be used as a @reference:styling:show-rules[show rule selector] and with
@str[string methods] like `find`, `split`, `replace`, and `match`.

#link("https://docs.rs/regex/latest/regex/#syntax")[See here] for a
specification of the supported syntax.

= Example <example>
```example
// Works with string methods.
#"a,b;c".split(regex("[,;]"))

// Works with show rules.
#show regex("\\d+"): set text(red)

The numbers 1 to 10.
```
    #[ty(scope)]
    #[derive(Debug, Clone)]
    pub struct Regex(regex::Regex);

Create a new regular expression.
    pub fn new(re: &str) -> StrResult<Self> {

    #[scope]
Create a regular expression from a string.
    #[func(constructor)]
    pub fn construct(

The regular expression as a string.

Both Typst strings and regular expressions use backslashes for
escaping. To produce a regex escape sequence that is also valid in
Typst, you need to escape the backslash itself (e.g., writing
`{regex("\\\\")}` for the regex `\\`). Regex escape sequences that
are not valid Typst escape sequences (e.g., `\d` and `\b`) can be
entered into strings directly, but it's good practice to still
escape them to avoid ambiguity (i.e., `{regex("\\b\\d")}`). See the
@str:escapes[list of valid string escape sequences].

If you need many escape sequences, you can also create a raw element
and extract its text to use it for your regular expressions:
``` {regex(`\d+\.\d+\.\d+`.text)}```.
    regex: Spanned<Str>,

A pattern which can be searched for in a string.
    #[derive(Debug, Clone)]
    pub enum StrPattern {

Just a string.
    Str(Str),

A regular expression.
    Regex(Regex),

A side of a string.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Ord, PartialOrd)]
    pub enum StrSide {

The logical start of the string, may be left or right depending on the
language.
    Start,

The logical end of the string.
    End,

A replacement for a matched [`Str`]
    pub enum Replacement {

A string a match is replaced with.
    Str(Str),

Function of type Dict -> Str (see `captures_to_dict` or `match_to_dict`)
whose output is inserted for the match.
    Func(Func),


## foundations/styles.rs

A list of style properties.
    #[ty(cast)]
    #[derive(Default, Clone, PartialEq, Hash)]
    pub struct Styles(EcoVec<LazyHash<Style>>);

Create a new, empty style list.
    pub const fn new() -> Self {

Whether this contains no styles.
    pub fn is_empty(&self) -> bool {

Iterate over the contained styles.
    pub fn iter(&self) -> impl Iterator<Item = &Style> {

Iterate over the contained styles.
    pub fn as_slice(&self) -> &[LazyHash<Style>] {

Set an inner value for a style property.

If the property needs folding and the value is already contained in the
style map, `self` contributes the outer values and `value` is the inner
one.
    pub fn set<E, const I: u8>(&mut self, field: Field<E, I>, value: E::Type)

Add a new style to the list.
    pub fn push(&mut self, style: impl Into<Style>) {

Remove the style that was last set.
    pub fn unset(&mut self) {

Apply outer styles. Like [`chain`](StyleChain::chain), but in-place.
    pub fn apply(&mut self, mut outer: Self) {

Apply one outer styles.
    pub fn apply_one(&mut self, outer: Style) {

Add an origin span to all contained properties.
    pub fn spanned(mut self, span: Span) -> Self {

Marks the styles as having been applied outside of any show rule.
    pub fn outside(mut self) -> Self {

Marks the styles as being allowed to be lifted up to the page level.
    pub fn liftable(mut self) -> Self {

Determines the styles used for content that it at the root, outside of
the user-controlled content (e.g. page marginals and footnotes). This
applies to both paged and HTML export.

As a base, we collect the styles that are shared by all elements in the
children (this can be a whole document in HTML or a page run in paged
export). As a fallback if there are no elements, we use the styles
active at the very start or, for page runs, at the pagebreak that
introduced the page. Then, to produce our trunk styles, we filter this
list of styles according to a few rules:

- Other styles are only kept if they are `outside && (initial ||
  liftable)`.
- "Outside" means they were not produced within a show rule or, for page
  runs, that the show rule "broke free" to the root level by emitting
  page styles.
- "Initial" means they were active where the children start (efor pages,
  at the pagebreak that introduced the page). Since these are
  intuitively already active, they should be kept even if not liftable.
  (E.g. `text(red, page(..)`) makes the footer red.)
- "Liftable" means they can be lifted to the root  level even though
  they weren't yet active at the very beginning. Set rule styles are
  liftable as opposed to direct constructor calls:
  - For `set page(..); set text(red)` the red text is kept even though
    it comes after the weak pagebreak from set page.
  - For `set page(..); text(red)[..]` the red isn't kept because the
    constructor styles are not liftable.
    pub fn root(children: &[(&Content, StyleChain)], initial: StyleChain) -> Styles {

A single style property or recipe.
    #[derive(Clone, Hash)]
    pub enum Style {

A style property originating from a set rule or constructor.
    Property(Property),

A show rule recipe.
    Recipe(Recipe),

Disables a specific show rule recipe.

Note: This currently only works for regex recipes since it's the only
place we need it for the moment. Normal show rules use guards directly
on elements instead.
    Revocation(RecipeIndex),

If this is a property, return it.
    pub fn property(&self) -> Option<&Property> {

If this is a recipe, return it.
    pub fn recipe(&self) -> Option<&Recipe> {

The style's span, if any.
    pub fn span(&self) -> Span {

Returns `Some(_)` with an optional span if this style is for
the given element.
    pub fn element(&self) -> Option<Element> {

Whether the style is allowed to be lifted up to the page level. Only
true for styles originating from set rules.
    pub fn liftable(&self) -> bool {

Whether the style was applied outside of any show rule. This is set
during realization.
    pub fn outside(&self) -> bool {

Turn this style into prehashed style.
    pub fn wrap(self) -> LazyHash<Style> {

A style property originating from a set rule or constructor.
    #[derive(Clone, Hash)]
    pub struct Property {

The element the property belongs to.
    elem: Element,

The property's ID.
    id: u8,

The property's value.
    value: Block,

The span of the set rule the property stems from.
    span: Span,

Whether the property is allowed to be lifted up to the page level.
    liftable: bool,

Whether the property was applied outside of any show rule.
    outside: bool,

Create a new property from a key-value pair.
    pub fn new<E, const I: u8>(_: Field<E, I>, value: E::Type) -> Self

Whether this property is the given one.
    pub fn is(&self, elem: Element, id: u8) -> bool {

Whether this property belongs to the given element.
    pub fn is_of(&self, elem: Element) -> bool {

Turn this property into prehashed style.
    pub fn wrap(self) -> LazyHash<Style> {

A block storage for storing style values.

We're using a `Box` since values will either be contained in an `Arc` and
therefore already on the heap or they will be small enough that we can just
clone them.
    #[derive(Hash)]
    struct Block(Box<dyn Blockable>);

Creates a new block.
    fn new<T: Blockable>(value: T) -> Self {

Downcasts the block to the specified type.
    fn downcast<T: 'static>(&self, func: Element, id: u8) -> &T {

A value that can be stored in a block.

Auto derived for all types that implement [`Any`], [`Clone`], [`Hash`],
[`Debug`], [`Send`] and [`Sync`].
    trait Blockable: Debug + Any + Send + Sync + 'static {

Equivalent to [`Hash`] for the block.
    fn dyn_hash(&self, state: &mut dyn Hasher);

Equivalent to [`Clone`] for the block.
    fn dyn_clone(&self) -> Block;

A show rule recipe.
    #[derive(Clone, PartialEq, Hash)]
    pub struct Recipe {

Determines whether the recipe applies to an element.

If this is `None`, then this recipe is from a show rule with
no selector (`show: rest => ...`), which is [eagerly applied][Content::styled_with_recipe]
to the rest of the content in the scope.
    selector: Option<Selector>,

The transformation to perform on the match.
    transform: Transformation,

The span that errors are reported with.
    span: Span,

Relevant properties of the kind of construct the style originated from
and where it was applied.
    outside: bool,

Create a new recipe from a key-value pair.
    pub fn new(

The recipe's selector.
    pub fn selector(&self) -> Option<&Selector> {

The recipe's transformation.
    pub fn transform(&self) -> &Transformation {

The recipe's span.
    pub fn span(&self) -> Span {

Apply the recipe to the given content.
    pub fn apply(

Identifies a show rule recipe from the top of the chain.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub struct RecipeIndex(pub usize);

A show rule transformation that can be applied to a match.
    #[derive(Clone, PartialEq, Hash)]
    pub enum Transformation {

Replacement content.
    Content(Content),

A function to apply to the match.
    Func(Func),

Apply styles to the content.
    Style(Styles),

A chain of styles, similar to a linked list.

A style chain allows to combine properties from multiple style lists in a
element hierarchy in a non-allocating way. Rather than eagerly merging the
lists, each access walks the hierarchy from the innermost to the outermost
map, trying to find a match and then folding it with matches further up the
chain.
    #[derive(Default, Copy, Clone, Hash)]
    pub struct StyleChain<'a> {

The first link of this chain.
    head: &'a [LazyHash<Style>],

The remaining links in the chain.
    tail: Option<&'a Self>,

Start a new style chain with root styles.
    pub fn new(root: &'a Styles) -> Self {

Retrieves the value of the given field from the style chain.

A `Field` value is a zero-sized value that specifies which field of an
element you want to retrieve on the type-system level. It also ensures
that Rust can infer the correct return type.

Should be preferred over [`get_cloned`](Self::get_cloned) or
[`get_ref`](Self::get_ref), but is only available for [`Copy`] types.
For other types an explicit decision needs to be made whether cloning is
necessary.
    pub fn get<E, const I: u8>(self, field: Field<E, I>) -> E::Type

Retrieves and clones the value from the style chain.

Prefer [`get`](Self::get) if the type is `Copy` and
[`get_ref`](Self::get_ref) if a reference suffices.
    pub fn get_cloned<E, const I: u8>(self, _: Field<E, I>) -> E::Type

Retrieves a reference to the value of the given field from the style
chain.

Not possible if the value needs folding.
    pub fn get_ref<E, const I: u8>(self, _: Field<E, I>) -> &'a E::Type

Retrieves the value and then immediately [resolves](Resolve) it.
    pub fn resolve<E, const I: u8>(

Whether there is a style for the given field of the given element.
    pub fn has<E: NativeElement, const I: u8>(&self, _: Field<E, I>) -> bool {

Retrieves a reference to a field, also taking into account the
instance's value if any.
    fn get_unfolded<T: 'static>(self, func: Element, id: u8) -> Option<&'a T> {

Retrieves a reference to a field, also taking into account the
instance's value if any.
    fn get_folded<T: 'static + Clone>(

Iterate over all values for the given property in the chain.
    fn find(self, func: Element, id: u8) -> Option<&'a Block> {

Iterate over all values for the given property in the chain.
    fn properties(self, func: Element, id: u8) -> impl Iterator<Item = &'a Block> {

Make the given chainable the first link of this chain.

The resulting style chain contains styles from `local` as well as
`self`. The ones from `local` take precedence over the ones from
`self`. For folded properties `local` contributes the inner value.
    pub fn chain<'b, C>(&'b self, local: &'b C) -> StyleChain<'b>

Iterate over the entries of the chain.
    pub fn entries(self) -> Entries<'a> {

Iterate over the recipes in the chain.
    pub fn recipes(self) -> impl Iterator<Item = &'a Recipe> {

Iterate over the links of the chain.
    pub fn links(self) -> Links<'a> {

Convert to a style map.
    pub fn to_map(self) -> Styles {

Build owned styles from the suffix (all links beyond the `len`) of the
chain.
    pub fn suffix(self, len: usize) -> Styles {

Remove the last link from the chain.
    pub fn pop(&mut self) {

Determine the shared trunk of a collection of style chains.
    pub fn trunk(iter: impl IntoIterator<Item = Self>) -> Option<Self> {

Determines the shared trunk of a list of elements.

This will ignore styles for tags (conceptually, they just don't exist).
    pub fn trunk_from_pairs(iter: &[(&Content, Self)]) -> Option<Self> {

Things that can be attached to a style chain.
    pub trait Chainable {

Attach `self` as the first link of the chain.
    fn chain<'a>(&'a self, outer: &'a StyleChain<'_>) -> StyleChain<'a>;

An iterator over the entries in a style chain.
    pub struct Entries<'a> {

An iterator over the links of a style chain.
    pub struct Links<'a>(Option<StyleChain<'a>>);

A property that is resolved with other properties from the style chain.
    pub trait Resolve {

The type of the resolved output.
    type Output;

Resolve the value using the style chain.
    fn resolve(self, styles: StyleChain) -> Self::Output;

A property that is folded to determine its final value.

In the example below, the chain of stroke values is folded into a single
value: `4pt + red`.

```example
#set rect(stroke: red)
#set rect(stroke: 4pt)
#rect()
```

Note: Folding must be associative, i.e. any implementation must satisfy
`fold(fold(a, b), c) == fold(a, fold(b, c))`.
    pub trait Fold {

Fold this inner value with an outer folded value.
    fn fold(self, outer: Self) -> Self;

A [folding](Fold) function.
    pub type FoldFn<T> = fn(T, T) -> T;

A variant of fold for foldable optional (`Option<T>`) values where an inner
`None` value isn't respected (contrary to `Option`'s usual `Fold`
implementation, with which folding with an inner `None` always returns
`None`). Instead, when either of the `Option` objects is `None`, the other
one is necessarily returned by `fold_or`. Normal folding still occurs when
both values are `Some`, using `T`'s `Fold` implementation.

This is useful when `None` in a particular context means "unspecified"
rather than "absent", in which case a specified value (`Some`) is chosen
over an unspecified one (`None`), while two specified values are folded
together.
    pub trait AlternativeFold {

Attempts to fold this inner value with an outer value. However, if
either value is `None`, returns the other one instead of folding.
    fn fold_or(self, outer: Self) -> Self;

A type that accumulates depth when folded.
    #[derive(Debug, Default, Copy, Clone, PartialEq, Hash)]
    pub struct Depth(pub usize);

Holds native show rules.
    #[derive(Debug, Clone)]
    pub struct NativeRuleMap {

The signature of a native show rule.
    pub type ShowFn<T> = fn(

Creates a new rule map.

Should be populated with rules for all target-element combinations that
are supported.

Contains built-in rules for a few special elements.
    pub fn new() -> Self {

Registers a rule for a target.

Panics if a rule already exists for this target-element combination.
    #[track_caller]
    pub fn register<T: NativeElement>(&mut self, target: Target, f: ShowFn<T>) {

Replaces a rule for a target.

Panics if no rule exists for this target-element combination.
    #[track_caller]
    pub fn replace<T: NativeElement>(&mut self, target: Target, f: ShowFn<T>) {

Retrieves the rule that applies to the `content` on the current
`target`.
    pub fn get(&self, target: Target, content: &Content) -> Option<NativeShowRule> {

The show rule for a native element.
    #[derive(Copy, Clone, Hash)]
    pub struct NativeShowRule {

The element to which this rule applies.
    elem: Element,

Must only be called with content of the appropriate type.
    f: unsafe fn(

Create a new type-erased show rule.
    pub fn new<T: NativeElement>(f: ShowFn<T>) -> Self {

Applies the rule to content. Panics if the content is of the wrong
type.
    pub fn apply(


## foundations/symbol.rs

A Unicode symbol.

Typst defines common symbols so that they can easily be written with
standard keyboards. The symbols are defined in modules, from which they can
be accessed using @reference:scripting:fields[field access notation]:

- General symbols are defined in the @sym[`sym` module] and are accessible
  without the `sym.` prefix in math mode.
- Emoji are defined in the @emoji[`emoji` module]

Moreover, you can define custom symbols with this type's constructor
function.

```example
#sym.arrow.r \
#sym.gt.eq.not \
$gt.eq.not$ \
#emoji.face.halo
```

Many symbols have different variants, which can be selected by appending the
modifiers with dot notation. The order of the modifiers is not relevant.
Visit the documentation pages of the symbol modules and click on a symbol to
see its available variants.

```example
$arrow.l$ \
$arrow.r$ \
$arrow.t.quad$
```
    #[ty(scope, cast)]
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct Symbol(SymbolInner);

The internal representation of a [`Symbol`].
    #[derive(Clone, Eq, PartialEq, Hash)]
    enum SymbolInner {

A native symbol that has no named variant.
    Single(&'static str),

A native symbol with multiple named variants.
    Complex(&'static [Variant<&'static str>]),

A symbol that has modifiers applied.
    Modified(Arc<Modified>),

A symbol with multiple named variants, where some modifiers may have been
applied. Also used for symbols defined at runtime by the user with no
modifier applied.
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    struct Modified {

The full list of variants.
    list: List,

The modifiers that are already applied.
    modifiers: ModifierSet<EcoString>,

Whether we already emitted a deprecation warning for the currently
applied modifiers.
    deprecated: bool,

A symbol variant, consisting of a set of modifiers, the variant's value, and an
optional deprecation message.
    type Variant<S> = (ModifierSet<S>, S, Option<S>);

A collection of symbols.
    #[derive(Clone, Eq, PartialEq, Hash)]
    enum List {

Create a new symbol from a single value.
    pub const fn single(value: &'static str) -> Self {

Create a symbol with a static variant list.
    #[track_caller]
    pub const fn list(list: &'static [Variant<&'static str>]) -> Self {

Create a symbol from a runtime char.
    pub fn runtime_char(c: char) -> Self {

Create a symbol with a runtime variant list.
    #[track_caller]
    pub fn runtime(list: Box<[Variant<EcoString>]>) -> Self {

Get the symbol's value.
    pub fn get(&self) -> &str {

Try to get the function associated with the symbol, if any.
    pub fn func(&self) -> StrResult<Func> {

Apply a modifier to the symbol.
    pub fn modified(

The characters that are covered by this symbol.
    pub fn variants(&self) -> impl Iterator<Item = Variant<&str>> {

Possible modifiers.
    pub fn modifiers(&self) -> impl Iterator<Item = &str> + '_ {

    #[scope]
Create a custom symbol with modifiers.

```example
#let envelope = symbol(
  "🖂",
  ("stamped", "🖃"),
  ("stamped.pen", "🖆"),
  ("lightning", "🖄"),
  ("fly", "🖅"),
)

#envelope
#envelope.stamped
#envelope.stamped.pen
#envelope.lightning
#envelope.fly
```
    #[func(constructor)]
    pub fn construct(

The variants of the symbol.

Can be a just a string consisting of a single character for the
modifierless variant or an array with two strings specifying the
modifiers and the symbol. Individual modifiers should be separated
by dots. When displaying a symbol, Typst selects the first from the
variants that have all attached modifiers and the minimum number of
other modifiers.
    #[variadic]
    variants: Vec<Spanned<SymbolVariant>>,

The characters that are covered by this list.
    fn variants(&self) -> Variants<'_> {

A value that can be cast to a symbol.
    pub struct SymbolVariant(EcoString, EcoString);

Iterator over variants.
    enum Variants<'a> {

A single character.
    #[elem(Repr, PlainText)]
    pub struct SymbolElem {

The symbol's value.
    #[required]
    pub text: EcoString, // This is called `text` for consistency with `TextElem`.

Creates a new symbol element and directly packs it into type-erased
content.
    pub fn packed(text: impl Into<EcoString>) -> Content {

Use a custom repr that matches normal content.
    fn repr(&self) -> EcoString {


## foundations/sys.rs

A module with system-related things.
    pub fn module(inputs: Dict) -> Module {


## foundations/target.rs

A compilation output for a particular target.

Has a 1-1 relationship with the variants of [`Target`].
    pub trait Output: Any {

The target associated with the output.
    fn target() -> Target

Creates the output.
    fn create(

Get the output's introspector.
    fn introspector(&self) -> &dyn Introspector;

A trait for accepting an arbitrary kind of output as an argument.

Can be used to accept a reference to
- any kind of sized type that implements [`Output`], or
- the trait object [`&dyn Output`].

Should be used as `impl AsOutput` rather than `&impl AsOutput`.

# Why is this needed?
Unfortunately, `&impl Output` can't be turned into `&dyn Output` in a
generic function. Directly accepting `&dyn Output` is of course also
possible, but is less convenient, especially in cases where the document is
optional.

See also
<https://users.rust-lang.org/t/converting-from-generic-unsized-parameter-to-trait-object/72376>
    pub trait AsOutput {

Turns the reference into the trait object.
    fn as_output(&self) -> &dyn Output;

The compilation target.
    #[derive(Debug, Default, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum Target {

The target that is used for paged, fully laid-out content.
    #[default]
    Paged,

The target that is used for HTML export.
    Html,

The target for _bundle_ export. This export target can produce multiple
[documents]($document) and [assets]($asset) from a single Typst project.
    Bundle,

Whether this is the HTML target.
    pub fn is_html(self) -> bool {

This element exists solely to host the `target` style chain field. It is
never constructed and not visible to users.
    #[elem]
    pub struct TargetElem {

The compilation target.
    pub target: Target,

Returns the current export target.

This function returns
- `{"paged"}` in @pdf[PDF], @reference:png[PNG], and
  @reference:svg[SVG] export, or within an @html.frame[HTML frame]
- `{"html"}` in @html[HTML] export
- `{"bundle"}` in @reference:bundle[Bundle] export

= When to use it <when-to-use-it>
This function allows you to format your document properly across the paged,
HTML, and multi file export targets. It should primarily be used in
templates and show rules, rather than directly in content. This way, the
document's contents can be fully agnostic to the export target and content
can be shared between different export targets.

= Varying targets <varying-targets>
This function is @reference:context[contextual] as the target can vary
within a single compilation: When exporting to HTML, the target will be
`{"paged"}` while within an @html.frame.

= Example <example>
```example
#let kbd(it) = context {
  if target() == "html" {
    html.elem("kbd", it)
  } else {
    set text(fill: rgb("#1f2328"))
    let r = 3pt
    box(
      fill: rgb("#f6f8fa"),
      stroke: rgb("#d1d9e0b3"),
      outset: (y: r),
      inset: (x: r),
      radius: r,
      raw(it)
    )
  }
}

Press #kbd("F1") for help.
```
    #[func(contextual)]
    pub fn target(context: Tracked<Context>) -> HintedStrResult<Target> {


## foundations/ty.rs

Describes a kind of value.

To style your document, you need to work with values of different kinds:
Lengths specifying the size of your elements, colors for your text and
shapes, and more. Typst categorizes these into clearly defined _types_ and
tells you where it expects which type of value.

Apart from basic types for numeric values and @int[typical] @float[types]
@str[known] @array[from] @dictionary[programming] languages, Typst provides
a special type for @content[_content._] A value of this type can hold
anything that you can enter into your document: Text, elements like headings
and shapes, and style information.

= Example <example>
```example
#let x = 10
#if type(x) == int [
  #x is an integer!
] else [
  #x is another value...
]

An image is of type
#type(image("glacier.jpg")).
```

The type of `{10}` is `int`. Now, what is the type of `int` or even `type`?

```example
#type(int) \
#type(type)
```

Unlike other types like `int`, @none[none] and @auto[auto] do not have a
name representing them. To test if a value is one of these, compare your
value to them directly, e.g:

```example
#let val = none
#if val == none [
  Yep, it's none.
]
```

Note that `type` will return @content for all document elements. To
programmatically determine which kind of content you are dealing with, see
@content.func.
    #[ty(scope, cast)]
    #[derive(Copy, Clone, Eq, PartialEq, Hash)]
    pub struct Type(Static<NativeTypeData>);

Get the type for `T`.
    pub fn of<T: NativeType>() -> Self {

The type's short name, how it is used in code (e.g. `str`).
    pub fn short_name(&self) -> &'static str {

The type's long name, for use in diagnostics (e.g. `string`).
    pub fn long_name(&self) -> &'static str {

The type's title case name, for use in documentation (e.g. `String`).
    pub fn title(&self) -> &'static str {

Documentation for the type (as Markdown).
    pub fn docs(&self) -> &'static str {

Where the function is type in the Rust source code.
    pub fn def_site(&self) -> DefSite {

Search keywords for the type.
    pub fn keywords(&self) -> &'static [&'static str] {

This type's constructor function.
    pub fn constructor(&self) -> StrResult<Func> {

The type's associated scope that holds sub-definitions.
    pub fn scope(&self) -> &'static Scope {

Get a field from this type's scope, if possible.
    pub fn field(

    #[scope]
Determines a value's type.

```example
#type(12) \
#type(14.7) \
#type("hello") \
#type(<glacier>) \
#type([Hi]) \
#type(x => x + 1) \
#type(type)
```
    #[func(constructor)]
    pub fn construct(

The value whose type's to determine.
    value: Value,

A Typst type that is defined by a native Rust type.
    pub trait NativeType {

The type's name.

In contrast to `data()`, this is usable in const contexts.
    const NAME: &'static str;

Get the type for the native Rust type.
    fn ty() -> Type {

Defines a native type.
    #[derive(Debug)]
    pub struct NativeTypeData {

The type's normal name (e.g. `str`), as exposed to Typst.
    pub name: &'static str,

The type's long name (e.g. `string`), for error messages.
    pub long_name: &'static str,

The function's title case name (e.g. `String`).
    pub title: &'static str,

The documentation for this type as a string.
    pub docs: &'static str,

Where the function is defined in the source code.
    pub def_site: DefSite,

A list of alternate search terms for this type.
    pub keywords: &'static [&'static str],

The constructor for this type.
    pub constructor: LazyLock<Option<&'static NativeFuncData>>,

Definitions in the scope of the type.
    pub scope: LazyLock<Scope>,


## foundations/value.rs

A computational value.
    #[derive(Default, Clone)]
    pub enum Value {

The value that indicates the absence of a meaningful value.
    #[default]
    None,

A value that indicates some smart default behaviour.
    Auto,

A boolean: `true, false`.
    Bool(bool),

An integer: `120`.
    Int(i64),

A floating-point number: `1.2`, `10e-4`.
    Float(f64),

A length: `12pt`, `3cm`, `1.5em`, `1em - 2pt`.
    Length(Length),

An angle: `1.5rad`, `90deg`.
    Angle(Angle),

A ratio: `50%`.
    Ratio(Ratio),

A relative length, combination of a ratio and a length: `20% + 5cm`.
    Relative(Rel<Length>),

A fraction: `1fr`.
    Fraction(Fr),

A color value: `#f79143ff`.
    Color(Color),

A gradient value: `gradient.linear(...)`.
    Gradient(Gradient),

A tiling fill: `tiling(...)`.
    Tiling(Tiling),

A symbol: `arrow.l`.
    Symbol(Symbol),

A version.
    Version(Version),

A string: `"string"`.
    Str(Str),

Raw bytes.
    Bytes(Bytes),

A label: `<intro>`.
    Label(Label),

A datetime
    Datetime(Datetime),

A decimal value: `decimal("123.4500")`
    Decimal(Decimal),

A duration
    Duration(Duration),

A content value: `[*Hi* there]`.
    Content(Content),

An array of values: `(1, "hi", 12cm)`.
    Array(Array),

A dictionary value: `(a: 1, b: "hi")`.
    Dict(Dict),

An executable function.
    Func(Func),

Captured arguments to a function.
    Args(Args),

A type.
    Type(Type),

A module.
    Module(Module),

A dynamic value.
    Dyn(Dynamic),

Create a new dynamic value.
    pub fn dynamic<T>(any: T) -> Self

Create a numeric value from a number with a unit.
    pub fn numeric(pair: (f64, ast::Unit)) -> Self {

The type of this value.
    pub fn ty(&self) -> Type {

Try to cast the value into a specific type.
    pub fn cast<T: FromValue>(self) -> HintedStrResult<T> {

Try to access a field on the value.
    pub fn field(&self, field: &str, sink: impl WarningSink) -> StrResult<Value> {

The associated scope, if this is a function, type, or module.
    pub fn scope(&self) -> Option<&Scope> {

Try to extract documentation for the value.
    pub fn docs(&self) -> Option<&'static str> {

Return the display representation of the value.
    pub fn display(self) -> Content {

Attach a span to the value, if possible.
    pub fn spanned(self, span: Span) -> Self {

Visitor for value deserialization.
    struct ValueVisitor;

A value that is not part of the built-in enum.
    #[derive(Clone, Hash)]
    pub struct Dynamic(Arc<dyn Bounds>);

Create a new instance from any value that satisfies the required bounds.
    pub fn new<T>(any: T) -> Self

Whether the wrapped type is `T`.
    pub fn is<T: 'static>(&self) -> bool {

Try to downcast to a reference to a specific type.
    pub fn downcast<T: 'static>(&self) -> Option<&T> {

The name of the stored value's type.
    pub fn ty(&self) -> Type {

Implements traits for primitives (Value enum variants).
    macro_rules! primitive {


## foundations/version.rs

A version with an arbitrary number of components.

The first three components have names that can be used as fields: `major`,
`minor`, `patch`. All following components do not have names.

The list of components is semantically extended by an infinite list of
zeros. This means that, for example, `0.8` is the same as `0.8.0`. As a
special case, the empty version (that has no components at all) is the same
as `0`, `0.0`, `0.0.0`, and so on.

The current version of the Typst compiler is available as `sys.version`.

You can convert a version to an array of explicitly given components using
the @array constructor.
    #[ty(scope, cast)]
    #[derive(Debug, Default, Clone, Hash)]
    pub struct Version(EcoVec<u32>);

The names for the first components of a version.
    pub const COMPONENTS: [&'static str; 3] = ["major", "minor", "patch"];

Create a new (empty) version.
    pub fn new() -> Self {

Get a named component of a version.

Always non-negative. Returns `0` if the version isn't specified to the
necessary length.
    pub fn component(&self, name: &str) -> StrResult<i64> {

Push a component to the end of this version.
    pub fn push(&mut self, component: u32) {

The values of the version
    pub fn values(&self) -> &[u32] {

    #[scope]
Creates a new version.

It can have any number of components (even zero).

#example(
  title: "Constructing versions",
  ```
  #version() \
  #version(1) \
  #version(1, 2, 3, 4) \
  #version((1, 2, 3, 4)) \
  #version((1, 2), 3)
  ```
)

As a practical use case, this allows comparing the current version
(@version[`{sys.version}`]) to a specific one.

#example(
  title: "Comparing with the current version",
  ```
  Current version: #sys.version \
  #(sys.version >= version(0, 14, 0)) \
  #(version(3, 2, 0) > version(4, 1, 0))
  ```
)
    #[func(constructor)]
    pub fn construct(

The components of the version (array arguments are flattened)
    #[variadic]
    components: Vec<VersionComponents>,

Retrieves a component of a version.

The returned integer is always non-negative. Returns `0` if the version
isn't specified to the necessary length.
    #[func]
    pub fn at(

The index at which to retrieve the component. If negative, indexes
from the back of the explicitly given components.
    index: i64,

One or multiple version components.
    pub enum VersionComponents {

