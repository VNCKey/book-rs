# Referencia: loading

## loading/cbor.rs

Reads structured data from a CBOR file.

The file must contain a valid CBOR serialization. The CBOR values will be
converted into corresponding Typst values as listed in the
@cbor:conversion[table below].

The function returns a dictionary, an array or, depending on the CBOR file,
another CBOR data type.

= #short-or-long[Conversion][Conversion details] <conversion>
#docs-table(
  table.header[CBOR value][Converted into Typst],

  [integer],
  [@int (or @float)],

  [bytes],
  [@bytes],

  [float],
  [@float],

  [text],
  [@str],

  [bool],
  [@bool],

  [null],
  [`{none}`],

  [array],
  [@array],

  [map],
  [@dictionary],
)

#docs-table(
  table.header[Typst value][Converted into CBOR],

  [types that can be converted from CBOR],
  [corresponding CBOR value],

  [@symbol],
  [text],

  [@content],
  [a map describing the content],

  [other types (@length, etc.)],
  [text via @repr],
)

== Notes <notes>
- Be aware that CBOR integers larger than 2#super[63]-1 or smaller
  than -2#super[63] will be converted to floating point numbers, which may
  result in an approximative value.

- CBOR tags are not supported, and an error will be thrown.

- The `repr` function is @repr:debugging-only[for debugging purposes only],
  and its output is not guaranteed to be stable across Typst versions.
    #[func(scope, title = "CBOR")]
    pub fn cbor(

A path to a CBOR file or raw CBOR bytes.
    source: Spanned<DataSource>,

Format a user-facing error encountered while parsing a CBOR file
([`ciborium::de::Error`]'s [`Display`](std::fmt::Display) implementation
just forwards to [`Debug`]).
    fn format_cbor_error(error: Error<std::io::Error>) -> LoadError {

    #[scope]
Encode structured data into CBOR bytes.
    #[func(title = "Encode CBOR")]
    pub fn encode(

Value to be encoded.
    value: Spanned<Value>,


## loading/csv.rs

Reads structured data from a CSV file.

The CSV file will be read and parsed into a 2-dimensional array of strings:
Each row in the CSV file will be represented as an array of strings, and all
rows will be collected into a single array. Header rows will not be
stripped.

= Example <example>
```example
#let results = csv("example.csv")

#table(
  columns: 2,
  [*Condition*], [*Result*],
  ..results.flatten(),
)
```
    #[func(title = "CSV")]
    pub fn csv(

A path to a CSV file or raw CSV bytes.
    source: Spanned<DataSource>,

The delimiter that separates columns in the CSV file. Must be a single
ASCII character.
    #[named]
    #[default]
    delimiter: Delimiter,

How to represent the file's rows.

- If set to `array`, each row is represented as a plain array of
  strings.
- If set to `dictionary`, each row is represented as a dictionary
  mapping from header keys to strings. This option only makes sense when
  a header row is present in the CSV file.
    #[named]
    #[default(RowType::Array)]
    row_type: RowType,

The delimiter to use when parsing CSV files.
    pub struct Delimiter(char);

The type of parsed rows.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum RowType {

Format the user-facing CSV error message.
    fn format_csv_error(err: ::csv::Error, line: usize) -> LoadError {


## loading/json.rs

Reads structured data from a JSON file.

The file must contain a valid JSON value, such as object or array. The JSON
values will be converted into corresponding Typst values as listed in the
@json:conversion[table below].

The function returns a dictionary, an array or, depending on the JSON file,
another JSON data type.

The JSON files in the example contain objects with the keys `temperature`,
`unit`, and `weather`.

= Example <example>
```example
#let forecast(day) = block[
  #box(square(
    width: 2cm,
    inset: 8pt,
    fill: if day.weather == "sunny" {
      yellow
    } else {
      aqua
    },
    align(
      bottom + right,
      strong(day.weather),
    ),
  ))
  #h(6pt)
  #set text(22pt, baseline: -8pt)
  #day.temperature °#day.unit
]

#forecast(json("monday.json"))
#forecast(json("tuesday.json"))
```

= #short-or-long[Conversion][Conversion details] <conversion>
#docs-table(
  table.header[JSON value][Converted into Typst],

  [`null`],
  [`{none}`],

  [bool],
  [@bool],

  [number],
  [@float or @int],

  [string],
  [@str],

  [array],
  [@array],

  [object],
  [@dictionary],
)

#docs-table(
  table.header[Typst value][Converted into JSON],

  [types that can be converted from JSON],
  [corresponding JSON value],

  [@bytes],
  [string via @repr],

  [@symbol],
  [string],

  [@content],
  [an object describing the content],

  [other types (@length, etc.)],
  [string via @repr],
)

== Notes <notes>
- In most cases, JSON numbers will be converted to floats or integers
  depending on whether they are whole numbers. However, be aware that
  integers larger than 2#super[63]-1 or smaller than -2#super[63] will be
  converted to floating-point numbers, which may result in an approximative
  value.

- Bytes are not encoded as JSON arrays for performance and readability
  reasons. Consider using @cbor.encode for binary data.

- The `repr` function is @repr:debugging-only[for debugging purposes only],
  and its output is not guaranteed to be stable across Typst versions.
    #[func(scope, title = "JSON")]
    pub fn json(

A path to a JSON file or raw JSON bytes.
    source: Spanned<DataSource>,

    #[scope]
Encodes structured data into a JSON string.
    #[func(title = "Encode JSON")]
    pub fn encode(

Value to be encoded.
    value: Spanned<Value>,

Whether to pretty print the JSON with newlines and indentation.
    #[named]
    #[default(true)]
    pretty: bool,


## loading/mod.rs

Hook up all `data-loading` definitions.
    pub(super) fn define(global: &mut Scope) {

Something we can retrieve byte data from.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum DataSource {

A path to a file.
    Path(PathOrStr),

Raw bytes.
    Bytes(Bytes),

Loads data from a path or provided bytes.
    pub trait Load {

Bytes or a list of bytes (if there are multiple sources).
    type Output;

Load the bytes.
    fn load(&self, world: Tracked<dyn World + '_>) -> SourceResult<Self::Output>;

Data loaded from a [`DataSource`].
    #[derive(Debug, Clone, Eq, PartialEq, Hash)]
    pub struct Loaded {

Details about where `data` was loaded from.
    pub source: Spanned<LoadSource>,

The loaded data.
    pub data: Bytes,

A loaded [`DataSource`].
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash)]
    pub enum LoadSource {

A value that can be read from a file.
    #[derive(Debug, Clone, PartialEq, Hash)]
    pub enum Readable {

A decoded string.
    Str(Str),

Raw bytes.
    Bytes(Bytes),


## loading/read.rs

Reads plain text or data from a file.

By default, the file will be read as UTF-8 and returned as a @str[string].

If you specify `{encoding: none}`, this returns raw @bytes[bytes] instead.

= Example <example>
```example
An example for a HTML file: \
#let text = read("example.html")
#raw(text, block: true, lang: "html")

Raw bytes:
#read("tiger.jpg", encoding: none)
```
    #[func]
    pub fn read(

Path to a file.
    path: Spanned<PathOrStr>,

The encoding to read the file with.

If set to `{none}`, this function returns raw bytes.
    #[named]
    #[default(Some(Encoding::Utf8))]
    encoding: Option<Encoding>,

An encoding of a file.
    #[derive(Debug, Copy, Clone, Eq, PartialEq, Hash, Cast)]
    pub enum Encoding {

The Unicode UTF-8 encoding.
    Utf8,


## loading/toml.rs

Reads structured data from a TOML file.

The file must contain a valid TOML table. The TOML values will be converted
into corresponding Typst values as listed in the
@toml:conversion[table below].

The function returns a dictionary representing the TOML table.

The TOML file in the example consists of a table with the keys `title`,
`version`, and `authors`.

= Example <example>
```example
#let details = toml("details.toml")

Title: #details.title \
Version: #details.version \
Authors: #(details.authors
  .join(", ", last: " and "))
```

= #short-or-long[Conversion][Conversion details] <conversion>
First of all, TOML documents are tables. Other values must be put in a table
to be encoded or decoded.

#docs-table(
  table.header[TOML value][Converted into Typst],

  [string],
  [@str],

  [integer],
  [@int],

  [float],
  [@float],

  [boolean],
  [@bool],

  [datetime],
  [@datetime],

  [array],
  [@array],

  [table],
  [@dictionary],
)

#docs-table(
  table.header[Typst value][Converted into TOML],

  [types that can be converted from TOML],
  [corresponding TOML value],

  [`{none}`],
  [ignored],

  [@bytes],
  [string via @repr],

  [@symbol],
  [string],

  [@content],
  [a table describing the content],

  [other types (@length, etc.)],
  [string via @repr],
)

== Notes <notes>
- Be aware that TOML integers larger than 2#super[63]-1 or smaller
  than -2#super[63] cannot be represented losslessly in Typst, and an error
  will be thrown according to the
  #link("https://toml.io/en/v1.0.0#integer")[specification].

- Bytes are not encoded as TOML arrays for performance and readability
  reasons. Consider using @cbor.encode for binary data.

- The `repr` function is @repr:debugging-only[for debugging purposes only],
  and its output is not guaranteed to be stable across Typst versions.
    #[func(scope, title = "TOML")]
    pub fn toml(

A path to a TOML file or raw TOML bytes.
    source: Spanned<DataSource>,

    #[scope]
Encodes structured data into a TOML string.
    #[func(title = "Encode TOML")]
    pub fn encode(

Value to be encoded.

TOML documents are tables. Therefore, only dictionaries are
suitable.
    value: Spanned<Dict>,

Whether to pretty-print the resulting TOML.
    #[named]
    #[default(true)]
    pretty: bool,

Format the user-facing TOML error message.
    fn format_toml_error(error: ::toml::de::Error) -> LoadError {


## loading/xml.rs

Reads structured data from an XML file.

The XML file is parsed into an array of dictionaries and strings. XML nodes
can be elements or strings. Elements are represented as dictionaries with
the following keys:

- `tag`: The name of the element as a string.
- `attrs`: A dictionary of the element's attributes as strings.
- `children`: An array of the element's child nodes.

The XML file in the example contains a root `news` tag with multiple
`article` tags. Each article has a `title`, `author`, and `content` tag. The
`content` tag contains one or more paragraphs, which are represented as `p`
tags.

= Example <example>
```example
#let find-child(elem, tag) = {
  elem.children
    .find(e => "tag" in e and e.tag == tag)
}

#let article(elem) = {
  let title = find-child(elem, "title")
  let author = find-child(elem, "author")
  let pars = find-child(elem, "content")

  [= #title.children.first()]
  text(10pt, weight: "medium")[
    Published by
    #author.children.first()
  ]

  for p in pars.children {
    if type(p) == dictionary {
      parbreak()
      p.children.first()
    }
  }
}

#let data = xml("example.xml")
#for elem in data.first().children {
  if type(elem) == dictionary {
    article(elem)
  }
}
```
    #[func(title = "XML")]
    pub fn xml(

A path to an XML file or raw XML bytes.
    source: Spanned<DataSource>,

Convert an XML node to a Typst value.
    fn convert_xml(node: roxmltree::Node) -> Value {

Format the user-facing XML error message.
    fn format_xml_error(error: roxmltree::Error) -> LoadError {


## loading/yaml.rs

Reads structured data from a YAML file.

The file must contain a valid YAML object or array. The YAML values will be
converted into corresponding Typst values as listed in the
@yaml:conversion[table below].

The function returns a dictionary, an array or, depending on the YAML file,
another YAML data type.

The YAML files in the example contain objects with authors as keys, each
with a sequence of their own submapping with the keys "title" and
"published".

= Example <example>
```example
#let bookshelf(contents) = {
  for (author, works) in contents {
    author
    for work in works [
      - #work.title (#work.published)
    ]
  }
}

#bookshelf(
  yaml("scifi-authors.yaml")
)
```

= #short-or-long[Conversion][Conversion details] <conversion>
#docs-table(
  table.header[YAML value][Converted into Typst],

  [null-values (`null`, `~` or empty ` `)],
  [`{none}`],

  [boolean],
  [@bool],

  [number],
  [@float or @int],

  [string],
  [@str],

  [sequence],
  [@array],

  [mapping],
  [@dictionary],
)

#docs-table(
  table.header[Typst value][Converted into YAML],

  [types that can be converted from YAML],
  [corresponding YAML value],

  [@bytes],
  [string via @repr],

  [@symbol],
  [string],

  [@content],
  [a mapping describing the content],

  [other types (@length, etc.)],
  [string via @repr],
)

== Notes <notes>
- In most cases, YAML numbers will be converted to floats or integers
  depending on whether they are whole numbers. However, be aware that
  integers larger than 2#super[63]-1 or smaller than -2#super[63] will be
  converted to floating-point numbers, which may result in an approximative
  value.

- Custom YAML tags are ignored, though the loaded value will still be
  present.

- Bytes are not encoded as YAML sequences for performance and readability
  reasons. Consider using @cbor.encode for binary data.

- The `repr` function is @repr:debugging-only[for debugging purposes only],
  and its output is not guaranteed to be stable across Typst versions.
    #[func(scope, title = "YAML")]
    pub fn yaml(

A path to a YAML file or raw YAML bytes.
    source: Spanned<DataSource>,

    #[scope]
Encode structured data into a YAML string.
    #[func(title = "Encode YAML")]
    pub fn encode(

Value to be encoded.
    value: Spanned<Value>,

Format the user-facing YAML error message.
    pub fn format_yaml_error(error: serde_yaml::Error) -> LoadError {

