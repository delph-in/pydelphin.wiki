> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ **itsdb**


The itsdb module makes it easy to work with [incr tsdb()] profiles.
The ItsdbProfile class works with whole profiles, but it generally
relies on the module-level functions to do its work (such as
get_relations() or decode_row()). Queries over profiles can be
customized through the use of filters (see filter_rows()), applicators
(see apply_rows()), and selectors (see select_rows()). In addition,
one can create a new skeleton using the make_skeleton() function.



# Classes and Functions

## Field

<a name="Field" href="#Field">`#`</a>
delphin.itsdb.**Field**(_name, datatype, key=False, partial=False, comment=None_)


A tuple describing a column in an [incr tsdb()] profile.

Args:
* name - the column name
* datatype - e.g. ":string" or ":integer"
* key - True if the column is a key in the database
* partial - True if the column is a partial key
* comment - a description of the column


Methods:

* <a name="Field-default_value" href="#Field-default_value">`#`</a>
  Field.**default_value**()
  
  Get the default value of the field.
  
  

## Relation

<a name="Relation" href="#Relation">`#`</a>
delphin.itsdb.**Relation**(_name, fields_)


A [incr tsdb()] table schema.

Args:
* name - the table name
* fields - a list of Field objects


Methods:

* <a name="Relation-index" href="#Relation-index">`#`</a>
  Relation.**index**(_fieldname_)
  
  Return the Field given by *fieldname*.
  
  
* <a name="Relation-keys" href="#Relation-keys">`#`</a>
  Relation.**keys**()
  
  Return the tuple of field names of key fields.
  
  

## Relations

<a name="Relations" href="#Relations">`#`</a>
delphin.itsdb.**Relations**(_tables_)


A [incr tsdb()] database schema.

Users should instantiate this class via one of its class methods:
- Relations.from_file()
- Relations.from_string()

Args:
* tables - a list of (table, [Field]) tuples


Methods:

* <a name="Relations-from_file" href="#Relations-from_file">`#`</a>
  Relations.**from_file**()
  
  Instantiate Relations from a relations file.
  
  
* <a name="Relations-from_string" href="#Relations-from_string">`#`</a>
  Relations.**from_string**()
  
  Instantiate Relations from a relations string.
  
  
* <a name="Relations-items" href="#Relations-items">`#`</a>
  Relations.**items**()
  
  Return a list of (table, [Field]) for each table.
  
  

## Record

<a name="Record" href="#Record">`#`</a>
delphin.itsdb.**Record**(_fields, iterable_)


A row in a [incr tsdb()] table.

Args:
* fields - the Relation schema for this table
* iterable - an iterable containing the data for the record


Methods:

* <a name="Record-get" href="#Record-get">`#`</a>
  Record.**get**(_key, default=None_)
  
  Return the field data given by field name *key*.
  
  Args:
  * key - the field name of the data to return
  * default - the value to return if *key* is not in the row
  
  

## Table

<a name="Table" href="#Table">`#`</a>
delphin.itsdb.**Table**(_name, fields, records=None_)


A [incr tsdb()] table.

Instances of this class contain a collection of rows with the data
stored in the database. Generally a Table will be created by a
TestSuite object for a database, but a Table can also be instantiated
individually by the Table.from_file() class method, and the relations
file in the same directory is used to get the schema.

Args:
* name - the table name
* fields - the Relation schema for this table
* records - the collection of Record objects containing the table data


Methods:

* <a name="Table-from_file" href="#Table-from_file">`#`</a>
  Table.**from_file**(_name=None, fields=None_)
  
  Instantiate a Table from a database file.
  
  Args:
  * path - the path to the table file
  * name - the table name (inferred by the filename if not given)
  * fields - the Relation schema for the table (loaded from the
    relations file in the same directory if not given)
  
  
* <a name="Table-select" href="#Table-select">`#`</a>
  Table.**select**(_cols, mode='list'_)
  
  Select columns from each row in the table.
  
  See select_rows() for a description of how to use the
  *mode* parameter.
  
  Args:
  * cols - an interable of Field (column) names
  * mode - how to return the data
  
  

## TestSuite

<a name="TestSuite" href="#TestSuite">`#`</a>
delphin.itsdb.**TestSuite**(_path=None, relations=None_)


A [incr tsdb()] test suite database.

Args:
* path - the path to the test suite's directory
* relations - the relations file describing the schema of
  the database; if not given, the relations file under
  *path* will be used


Methods:

* <a name="TestSuite-reload" href="#TestSuite-reload">`#`</a>
  TestSuite.**reload**()
  
  Discard temporary changes and reload the databse from disk.
  
  
* <a name="TestSuite-select" href="#TestSuite-select">`#`</a>
  TestSuite.**select**(_arg, cols=None, mode='list'_)
  
  Select columns from each row in the table.
  
  The first parameter, *arg*, may either be a table name or a
  data specifier. If the former, the *cols* parameter selects the
  columns from the table. If the latter, *cols* is left
  unspecified and both the table and columns are taken from the
  data specifier; e.g., `select('item:i-id@i-input')` is
  equivalent to `select('item', ('i-id', 'i-input')).
  
  See select_rows() for a description of how to use the *mode*
  parameter.
  
  Args:
  * arg - a table name, if *cols* is specified, otherwise a data
    specifier
  * cols - an interable of Field (column) names
  * mode - how to return the data
  
  
* <a name="TestSuite-write" href="#TestSuite-write">`#`</a>
  TestSuite.**write**(_tables=None, path=None, append=False, gzip=None_)
  
  Write the test suite to disk.
  
  Args:
  * tables - an iterable of names of tables to write; if `None`,
    all tables will be written
  * path - the destination directory; if `None` use the path
    assigned to the TestSuite
  * append - if `True`, append to rather than overwrite tables
  * gzip - compress non-empty tables with gzip
  
  

## ItsdbProfile

<a name="ItsdbProfile" href="#ItsdbProfile">`#`</a>
delphin.itsdb.**ItsdbProfile**(_path, relations=None, filters=None, applicators=None, index=True_)


A [incr tsdb()] profile, analyzed and ready for reading or writing.

Args:
* path - The path of the directory containing the profile
* filters - A list of tuples [(table, cols, condition)] such
  that only rows in table where condition(row, row[col])
  evaluates to a non-false value are returned; filters are
  tested in order for a table.
* applicators - A list of tuples [(table, cols, function)]
  which will be used when reading rows from a table---the
  function will be applied to the contents of the column
  cell in the table. For each table, each column-function
  pair will be applied in order. Applicators apply after
  the filters.
* index - If `True`, indices are created based on the keys of
  each table.


Methods:

* <a name="ItsdbProfile-add_filter" href="#ItsdbProfile-add_filter">`#`</a>
  ItsdbProfile.**add_filter**(_table, cols, condition_)
  
  Add a filter. When reading *table*, rows in *table* will be
  filtered by filter_rows().
  
  Args:
  * table - The table the filter applies to.
  * cols - The columns in *table* to filter on.
  * condition - The filter function.
  
  
* <a name="ItsdbProfile-add_applicator" href="#ItsdbProfile-add_applicator">`#`</a>
  ItsdbProfile.**add_applicator**(_table, cols, function_)
  
  Add an applicator. When reading *table*, rows in *table* will be
  modified by apply_rows().
  
  Args:
  * table - The table to apply the function to.
  * cols - The columns in *table* to apply the function on.
  * function - The applicator function.
  
  
* <a name="ItsdbProfile-table_relations" href="#ItsdbProfile-table_relations">`#`</a>
  ItsdbProfile.**table_relations**(_table_)
  
  
* <a name="ItsdbProfile-read_raw_table" href="#ItsdbProfile-read_raw_table">`#`</a>
  ItsdbProfile.**read_raw_table**(_table_)
  
  Yield rows in the [incr tsdb()] *table*. A row is a dictionary
  mapping column names to values. Data from a profile is decoded
  by decode_row(). No filters or applicators are used.
  
  
* <a name="ItsdbProfile-read_table" href="#ItsdbProfile-read_table">`#`</a>
  ItsdbProfile.**read_table**(_table, key_filter=True_)
  
  Yield rows in the [incr tsdb()] *table* that pass any defined
  filters, and with values changed by any applicators. If no
  filters or applicators are defined, the result is the same as
  from ItsdbProfile.read_raw_table().
  
  
* <a name="ItsdbProfile-select" href="#ItsdbProfile-select">`#`</a>
  ItsdbProfile.**select**(_table, cols, mode='list', key_filter=True_)
  
  Yield selected rows from *table*. This method just calls
  select_rows() on the rows read from *table*.
  
  
* <a name="ItsdbProfile-join" href="#ItsdbProfile-join">`#`</a>
  ItsdbProfile.**join**(_table1, table2, key_filter=True_)
  
  Yield rows from a table built by joining *table1* and *table2*.
  The column names in the rows have the original table name
  prepended and separated by a colon. For example, joining tables
  'item' and 'parse' will result in column names like
  'item:i-input' and 'parse:parse-id'.
  
  
* <a name="ItsdbProfile-write_table" href="#ItsdbProfile-write_table">`#`</a>
  ItsdbProfile.**write_table**(_table, rows, append=False, gzip=False_)
  
  Encode and write out *table* to the profile directory.
  
  Args:
  * table - The name of the table to write
  * rows - The rows to write to the table
  * append - If `True`, append the encoded rows to any existing
    data.
  * gzip - If `True`, compress the resulting table with `gzip`.
    The table's filename will have `.gz` appended.
  
  
* <a name="ItsdbProfile-write_profile" href="#ItsdbProfile-write_profile">`#`</a>
  ItsdbProfile.**write_profile**(_profile_directory, relations_filename=None, key_filter=True, append=False, gzip=None_)
  
  Write all tables (as specified by the relations) to a profile.
  
  Args:
  * profile_directory - The directory of the output profile
  * relations_filename - If given, read and use the relations
    at this path instead of the current profile's
    relations
  * key_filter - If True, filter the rows by keys in the index
  * append - If `True`, append profile data to existing tables
    in the output profile directory
  * gzip - If `True`, compress tables using `gzip`. Table
    filenames will have `.gz` appended. If `False`, only
    write out text files. If `None`, use whatever the
    original file was.
  
  
* <a name="ItsdbProfile-exists" href="#ItsdbProfile-exists">`#`</a>
  ItsdbProfile.**exists**(_table=None_)
  
  Return True if the profile or a table exist.
  
  If *table* is `None`, this function returns True if the root
  directory exists and contains a valid relations file. If *table*
  is given, the function returns True if the table exists as a
  file (even if empty). Otherwise it returns False.
  
  
* <a name="ItsdbProfile-size" href="#ItsdbProfile-size">`#`</a>
  ItsdbProfile.**size**(_table=None_)
  
  Return the size, in bytes, of the profile or *table*.
  
  If *table* is `None`, this function returns the size of the
  whole profile (i.e. the sum of the table sizes). Otherwise, it
  returns the size of *table*.
  
  Note: if the file is gzipped, it returns the compressed size.
  
  

<a name="get_data_specifier" href="#get_data_specifier">`#`</a>
delphin.itsdb.**get_data_specifier**(_string_)


Return a tuple (table, col) for some [incr tsdb()] data specifier.
For example::

```
item              -> ('item', None)
item:i-input      -> ('item', ['i-input'])
item:i-input@i-wf -> ('item', ['i-input', 'i-wf'])
:i-input          -> (None, ['i-input'])
(otherwise)       -> (None, None)
```


<a name="decode_row" href="#decode_row">`#`</a>
delphin.itsdb.**decode_row**(_line, fields=None_)


Decode a raw line from a profile into a list of column values.

Decoding involves splitting the line by the field delimiter ('@'
by default) and unescaping special characters. If *fields* is
given, cast the values into the datatype given by their respective
Field object.

Args:
* line - a raw line from a [incr tsdb()] profile.
* fields - a list or Relation object of Fields for the row

Returns:

A list of column values.


<a name="encode_row" href="#encode_row">`#`</a>
delphin.itsdb.**encode_row**(_fields_)


Encode a list of column values into a [incr tsdb()] profile line.

Encoding involves escaping special characters for each value, then
joining the values into a single string with the field delimiter
('@' by default). It does not fill in default values (see
make_row()).

Args:
* fields - a list of column values

Returns:

A [incr tsdb()]-encoded string


<a name="escape" href="#escape">`#`</a>
delphin.itsdb.**escape**(_string_)


Replace any special characters with their [incr tsdb()] escape
sequences. Default sequences are::

```
@         -> \s
(newline) -> \\n
\\        -> \\\\
```

Also see unescape()

Args:
* string - the string to escape

Returns:

The escaped string


<a name="unescape" href="#unescape">`#`</a>
delphin.itsdb.**unescape**(_string_)


Replace [incr tsdb()] escape sequences with the regular equivalents.
See escape().

Args:
* string - the escaped string

Returns:

The string with escape sequences replaced


<a name="make_row" href="#make_row">`#`</a>
delphin.itsdb.**make_row**(_row, fields_)


Encode a mapping of column name to values into a [incr tsdb()]
profile line. The *fields* parameter determines what columns are
used, and default values are provided if a column is missing from
the mapping.

Args:
* row - a dictionary mapping column names to values
* fields - an iterable of [Field] objects

Returns:

A [incr tsdb()]-encoded string


<a name="select_rows" href="#select_rows">`#`</a>
delphin.itsdb.**select_rows**(_cols, rows, mode='list'_)


Yield data selected from rows.

It is sometimes useful to select a subset of data from a profile.
This function selects the data in *cols* from *rows* and yields it
in a form specified by *mode*. Possible values of *mode* are:

| mode           | description       | example `['i-id', 'i-wf']` |
| -------------- | ----------------- | -------------------------- |
| list (default) | a list of values  | `[10, 1]`                  |
| dict           | col to value map  | `{'i-id':'10','i-wf':'1'}` |
| row            | [incr tsdb()] row | `'10@1'`                   |

Args:
* cols - an iterable of column names to select data for
* rows - the rows to select column data from
* mode - the form yielded data should take

Yields:

Selected data in the form specified by *mode*.


<a name="match_rows" href="#match_rows">`#`</a>
delphin.itsdb.**match_rows**(_rows1, rows2, key, sort_keys=True_)


Yield triples of (value, left_rows, right_rows) where `left_rows`
and `right_rows` are lists of rows that share the same column
value for *key*.


<a name="join" href="#join">`#`</a>
delphin.itsdb.**join**(_table1, table2, on=None, how='inner', name=None_)


Join two tables and return the resulting Table object.

Fields in the resulting table have their names prefixed with their
corresponding table name. For example, when joining `item` and
`parse` tables, the `i-input` field of the `item` table will be
named `item:i-input` in the resulting Table. Note that this means
the shared keys will appear twice---once for each table.

Both inner and left joins are possible by setting the *how*
parameter to `inner` and `left`, respectively.

Args:
* table1 - the left table to join
* table2 - the right table to join
* on - the shared key to use for joining; if `None`, find shared
  keys using the schemata of the tables
* how - the method used for joining
* name - the name assigned to the resulting table


<a name="get_relations" href="#get_relations">`#`</a>
delphin.itsdb.**get_relations**(_path_)


Parse the relations file and return a Relations object that
describes the database structure.

**Note**: for backward-compatibility only; use Relations.from_file()

Args:
* path - The path of the relations file.

Returns:

A dictionary mapping a table name to a list of Field tuples.


<a name="default_value" href="#default_value">`#`</a>
delphin.itsdb.**default_value**(_fieldname, datatype_)


Return the default value for a column.

If the column name (e.g. *i-wf*) is defined to have an idiosyncratic
value, that value is returned. Otherwise the default value for the
column's datatype is returned.

Args:
* fieldname - the column name (e.g. `i-wf`)
* datatype - the datatype of the column (e.g. `:integer`)

Returns:

The default value for the column.


<a name="make_skeleton" href="#make_skeleton">`#`</a>
delphin.itsdb.**make_skeleton**(_path, relations, item_rows, gzip=False_)


Instantiate a new profile skeleton (only the relations file and
item file) from an existing relations file and a list of rows
for the item table. For standard relations files, it is suggested
to have, as a minimum, the `i-id` and `i-input` fields in the
item rows.

Args:
* path - the destination directory of the skeleton---must not
  already exist, as it will be created
* relations - the path to the relations file
* item_rows - the rows to use for the item file
* gzip - if `True`, the item file will be compressed

Returns:

An ItsdbProfile containing the skeleton data (but the profile
data will already have been written to disk).

Raises:

ItsdbError if the destination directory could not be created.


<a name="filter_rows" href="#filter_rows">`#`</a>
delphin.itsdb.**filter_rows**(_filters, rows_)


Yield rows matching all applicable filters.

Filter functions have binary arity (e.g. `filter(row, col)`) where
the first parameter is the dictionary of row data, and the second
parameter is the data at one particular column.

Args:
* filters - a tuple of (cols, filter_func) where filter_func will
  be tested (filter_func(row, col)) for each col in cols where
  col exists in the row
* rows - an iterable of rows to filter

Yields:

Rows matching all applicable filters


<a name="apply_rows" href="#apply_rows">`#`</a>
delphin.itsdb.**apply_rows**(_applicators, rows_)


Yield rows after applying the applicator functions to them.

Applicators are simple unary functions that return a value, and that
value is stored in the yielded row. E.g.
`row[col] = applicator(row[col])`. These are useful to, e.g., cast
strings to numeric datatypes, to convert formats stored in a cell,
extract features for machine learning, and so on.

Args:
* applicators - a tuple of (cols, applicator) where the applicator
  will be applied to each col in cols
* rows - an iterable of rows for applicators to be called on

Yields:

Rows with specified column values replaced with the results of
the applicators


<a name="ItsdbSkeleton" href="#ItsdbSkeleton">`#`</a>
delphin.itsdb.**ItsdbSkeleton**(_path, relations=None, filters=None, applicators=None, index=True_)


A [incr tsdb()] skeleton, analyzed and ready for reading or writing.

See [ItsdbProfile] for initialization parameters.



