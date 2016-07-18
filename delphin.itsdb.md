> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ **itsdb**
  
The itsdb module makes it easy to work with [incr tsdb()] profiles.
The ItsdbProfile class works with whole profiles, but it generally
relies on the module-level functions to do its work (such as
get_relations() or decode_row()). Queries over profiles can be
customized through the use of filters (see filter_rows()), applicators
(see apply_rows()), and selectors (see select_rows()). In addition,
one can create a new skeleton using the make_skeleton() function.  




# Classes and Functions

## Field

<a name="Field-init" href="delphin.itsdb#Field-init">#</a>
delphin.itsdb.**Field**(_name, datatype, key, other, comment_)
  
Field(name, datatype, key, other, comment)  




## ItsdbProfile

<a name="ItsdbProfile-init" href="delphin.itsdb#ItsdbProfile-init">#</a>
delphin.itsdb.**ItsdbProfile**(_path, filters=None, applicators=None, index=True_)
  
A [incr tsdb()] profile, analyzed and ready for reading or writing.  




**Methods**

<a name="ItsdbProfile-add_filter" href="delphin.itsdb#ItsdbProfile-add_filter">#</a>
ItsdbProfile.**add_filter**(_table, cols, condition_)
  
Add a filter. When reading *table*, rows in *table* will be
filtered by filter_rows().  


**Args**

* `table` - The table the filter applies to.  
* `cols` - The columns in *table* to filter on.  
* `condition` - The filter function.  



--

<a name="ItsdbProfile-add_applicator" href="delphin.itsdb#ItsdbProfile-add_applicator">#</a>
ItsdbProfile.**add_applicator**(_table, cols, function_)
  
Add an applicator. When reading *table*, rows in *table* will be
modified by apply_rows().  


**Args**

* `table` - The table to apply the function to.  
* `cols` - The columns in *table* to apply the function on.  
* `function` - The applicator function.  



--

<a name="ItsdbProfile-table_relations" href="delphin.itsdb#ItsdbProfile-table_relations">#</a>
ItsdbProfile.**table_relations**(_table_)
  

--

<a name="ItsdbProfile-read_raw_table" href="delphin.itsdb#ItsdbProfile-read_raw_table">#</a>
ItsdbProfile.**read_raw_table**(_table_)
  
Yield rows in the [incr tsdb()] *table*. A row is a dictionary
mapping column names to values. Data from a profile is decoded
by decode_row(). No filters or applicators are used.  




--

<a name="ItsdbProfile-read_table" href="delphin.itsdb#ItsdbProfile-read_table">#</a>
ItsdbProfile.**read_table**(_table, key_filter=True_)
  
Yield rows in the [incr tsdb()] *table* that pass any defined
filters, and with values changed by any applicators. If no
filters or applicators are defined, the result is the same as
from ItsdbProfile.read_raw_table().  




--

<a name="ItsdbProfile-select" href="delphin.itsdb#ItsdbProfile-select">#</a>
ItsdbProfile.**select**(_table, cols, mode='list', key_filter=True_)
  
Yield selected rows from *table*. This method just calls
select_rows() on the rows read from *table*.  




--

<a name="ItsdbProfile-join" href="delphin.itsdb#ItsdbProfile-join">#</a>
ItsdbProfile.**join**(_table1, table2, key_filter=True_)
  
Yield rows from a table built by joining *table1* and *table2*.
The column names in the rows have the original table name
prepended and separated by a colon. For example, joining tables
'item' and 'parse' will result in column names like
'item:i-input' and 'parse:parse-id'.  




--

<a name="ItsdbProfile-write_table" href="delphin.itsdb#ItsdbProfile-write_table">#</a>
ItsdbProfile.**write_table**(_table, rows, append=False, gzip=False_)
  
Encode and write out *table* to the profile directory.  


**Args**

* `table` - The name of the table to write  
* `rows` - The rows to write to the table  
* `append` - If `True`, append the encoded rows to any existing
  data.  
* `gzip` - If `True`, compress the resulting table with `gzip`.
  The table's filename will have `.gz` appended.  



--

<a name="ItsdbProfile-write_profile" href="delphin.itsdb#ItsdbProfile-write_profile">#</a>
ItsdbProfile.**write_profile**(_profile_directory, relations_filename=None, key_filter=True, append=False, gzip=None_)
  
Write all tables (as specified by the relations) to a profile.  


**Args**

* `profile_directory` - The directory of the output profile  
* `relations_filename` - If given, read and use the relations
  at this path instead of the current profile's
  relations  
* `key_filter` - If True, filter the rows by keys in the index  
* `append` - If `True`, append profile data to existing tables
  in the output profile directory  
* `gzip` - If `True`, compress tables using `gzip`. Table
  filenames will have `.gz` appended. If `False`, only
  write out text files. If `None`, use whatever the
  original file was.  



--


## ItsdbSkeleton

<a name="ItsdbSkeleton-init" href="delphin.itsdb#ItsdbSkeleton-init">#</a>
delphin.itsdb.**ItsdbSkeleton**(_path, filters=None, applicators=None, index=True_)
  
A [incr tsdb()] skeleton, analyzed and ready for reading or writing.  




**Methods**

<a name="ItsdbSkeleton-add_filter" href="delphin.itsdb#ItsdbSkeleton-add_filter">#</a>
ItsdbSkeleton.**add_filter**(_table, cols, condition_)
  
Add a filter. When reading *table*, rows in *table* will be
filtered by filter_rows().  


**Args**

* `table` - The table the filter applies to.  
* `cols` - The columns in *table* to filter on.  
* `condition` - The filter function.  



--

<a name="ItsdbSkeleton-add_applicator" href="delphin.itsdb#ItsdbSkeleton-add_applicator">#</a>
ItsdbSkeleton.**add_applicator**(_table, cols, function_)
  
Add an applicator. When reading *table*, rows in *table* will be
modified by apply_rows().  


**Args**

* `table` - The table to apply the function to.  
* `cols` - The columns in *table* to apply the function on.  
* `function` - The applicator function.  



--

<a name="ItsdbSkeleton-table_relations" href="delphin.itsdb#ItsdbSkeleton-table_relations">#</a>
ItsdbSkeleton.**table_relations**(_table_)
  

--

<a name="ItsdbSkeleton-read_raw_table" href="delphin.itsdb#ItsdbSkeleton-read_raw_table">#</a>
ItsdbSkeleton.**read_raw_table**(_table_)
  
Yield rows in the [incr tsdb()] *table*. A row is a dictionary
mapping column names to values. Data from a profile is decoded
by decode_row(). No filters or applicators are used.  




--

<a name="ItsdbSkeleton-read_table" href="delphin.itsdb#ItsdbSkeleton-read_table">#</a>
ItsdbSkeleton.**read_table**(_table, key_filter=True_)
  
Yield rows in the [incr tsdb()] *table* that pass any defined
filters, and with values changed by any applicators. If no
filters or applicators are defined, the result is the same as
from ItsdbProfile.read_raw_table().  




--

<a name="ItsdbSkeleton-select" href="delphin.itsdb#ItsdbSkeleton-select">#</a>
ItsdbSkeleton.**select**(_table, cols, mode='list', key_filter=True_)
  
Yield selected rows from *table*. This method just calls
select_rows() on the rows read from *table*.  




--

<a name="ItsdbSkeleton-join" href="delphin.itsdb#ItsdbSkeleton-join">#</a>
ItsdbSkeleton.**join**(_table1, table2, key_filter=True_)
  
Yield rows from a table built by joining *table1* and *table2*.
The column names in the rows have the original table name
prepended and separated by a colon. For example, joining tables
'item' and 'parse' will result in column names like
'item:i-input' and 'parse:parse-id'.  




--

<a name="ItsdbSkeleton-write_table" href="delphin.itsdb#ItsdbSkeleton-write_table">#</a>
ItsdbSkeleton.**write_table**(_table, rows, append=False, gzip=False_)
  
Encode and write out *table* to the profile directory.  


**Args**

* `table` - The name of the table to write  
* `rows` - The rows to write to the table  
* `append` - If `True`, append the encoded rows to any existing
  data.  
* `gzip` - If `True`, compress the resulting table with `gzip`.
  The table's filename will have `.gz` appended.  



--

<a name="ItsdbSkeleton-write_profile" href="delphin.itsdb#ItsdbSkeleton-write_profile">#</a>
ItsdbSkeleton.**write_profile**(_profile_directory, relations_filename=None, key_filter=True, append=False, gzip=None_)
  
Write all tables (as specified by the relations) to a profile.  


**Args**

* `profile_directory` - The directory of the output profile  
* `relations_filename` - If given, read and use the relations
  at this path instead of the current profile's
  relations  
* `key_filter` - If True, filter the rows by keys in the index  
* `append` - If `True`, append profile data to existing tables
  in the output profile directory  
* `gzip` - If `True`, compress tables using `gzip`. Table
  filenames will have `.gz` appended. If `False`, only
  write out text files. If `None`, use whatever the
  original file was.  



--


<a name="get_relations" href="delphin.itsdb#get_relations">#</a>
delphin.itsdb.**get_relations**(_path_)
  
Parse the relations file and return a dictionary describing the database
structure.  


**Args**

* `path` - The path of the relations file.  

**Returns**

A dictionary mapping a table name to a list of Field tuples.  



<a name="get_data_specifier" href="delphin.itsdb#get_data_specifier">#</a>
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



<a name="decode_row" href="delphin.itsdb#decode_row">#</a>
delphin.itsdb.**decode_row**(_line_)
  
Decode a raw line from a profile into a list of column values.  

Decoding involves splitting the line by the field delimiter ('@' by
default) and unescaping special characters.  


**Args**

* `line` - a raw line from a [incr tsdb()] profile.  

**Returns**

A list of column values.  



<a name="encode_row" href="delphin.itsdb#encode_row">#</a>
delphin.itsdb.**encode_row**(_fields_)
  
Encode a list of column values into a [incr tsdb()] profile line.  

Encoding involves escaping special characters for each value, then
joining the values into a single string with the field delimiter
('@' by default). It does not fill in default values (see
make_row()).  


**Args**

* `fields` - a list of column values  

**Returns**

A [incr tsdb()]-encoded string  



<a name="escape" href="delphin.itsdb#escape">#</a>
delphin.itsdb.**escape**(_string_)
  
Replace any special characters with their [incr tsdb()] escape
sequences. Default sequences are::  

```
@         -> \s
(newline) -> \n
\         -> \\
```  

Also see unescape()  


**Args**

* `string` - the string to escape  

**Returns**

The escaped string  



<a name="unescape" href="delphin.itsdb#unescape">#</a>
delphin.itsdb.**unescape**(_string_)
  
Replace [incr tsdb()] escape sequences with the regular equivalents.
See escape().  


**Args**

* `string` - the escaped string  

**Returns**

The string with escape sequences replaced  



<a name="make_row" href="delphin.itsdb#make_row">#</a>
delphin.itsdb.**make_row**(_row, fields_)
  
Encode a mapping of column name to values into a [incr tsdb()]
profile line. The *fields* parameter determines what columns are
used, and default values are provided if a column is missing from
the mapping.  


**Args**

* `row` - a dictionary mapping column names to values  
* `fields` - an iterable of [Field] objects  

**Returns**

A [incr tsdb()]-encoded string  



<a name="default_value" href="delphin.itsdb#default_value">#</a>
delphin.itsdb.**default_value**(_fieldname, datatype_)
  
Return the default value for a column.  

If the column name (e.g. *i-wf*) is defined to have an idiosyncratic
value, that value is returned. Otherwise the default value for the
column's datatype is returned.  


**Args**

* `fieldname` - the column name (e.g. `i-wf`)  
* `datatype` - the datatype of the column (e.g. `:integer`)  

**Returns**

The default value for the column.  



<a name="filter_rows" href="delphin.itsdb#filter_rows">#</a>
delphin.itsdb.**filter_rows**(_filters, rows_)
  
Yield rows matching all applicable filters.  

Filter functions have binary arity (e.g. `filter(row, col)`) where
the first parameter is the dictionary of row data, and the second
parameter is the data at one particular column.  


**Args**

* `filters` - a tuple of (cols, filter_func) where filter_func will
  be tested (filter_func(row, col)) for each col in cols where
  col exists in the row  
* `rows` - an iterable of rows to filter  

**Yields**

Rows matching all applicable filters  



<a name="apply_rows" href="delphin.itsdb#apply_rows">#</a>
delphin.itsdb.**apply_rows**(_applicators, rows_)
  
Yield rows after applying the applicator functions to them.  

Applicators are simple unary functions that return a value, and that
value is stored in the yielded row. E.g.
`row[col] = applicator(row[col])`. These are useful to, e.g., cast
strings to numeric datatypes, to convert formats stored in a cell,
extract features for machine learning, and so on.  


**Args**

* `applicators` - a tuple of (cols, applicator) where the applicator
  will be applied to each col in cols  
* `rows` - an iterable of rows for applicators to be called on  

**Yields**

Rows with specified column values replaced with the results of
the applicators  



<a name="select_rows" href="delphin.itsdb#select_rows">#</a>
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


**Args**

* `cols` - an iterable of column names to select data for  
* `rows` - the rows to select column data from  
* `mode` - the form yielded data should take  

**Yields**

Selected data in the form specified by *mode*.  



<a name="match_rows" href="delphin.itsdb#match_rows">#</a>
delphin.itsdb.**match_rows**(_rows1, rows2, key, sort_keys=True_)
  
Yield triples of (value, left_rows, right_rows) where `left_rows`
and `right_rows` are lists of rows that share the same column
value for *key*.  



<a name="make_skeleton" href="delphin.itsdb#make_skeleton">#</a>
delphin.itsdb.**make_skeleton**(_path, relations, item_rows, gzip=False_)
  
Instantiate a new profile skeleton (only the relations file and
item file) from an existing relations file and a list of rows
for the item table. For standard relations files, it is suggested
to have, as a minimum, the `i-id` and `i-input` fields in the
item rows.  


**Args**

* `path` - the destination directory of the skeleton---must not
  already exist, as it will be created  
* `relations` - the path to the relations file  
* `item_rows` - the rows to use for the item file  
* `gzip` - if `True`, the item file will be compressed  

**Returns**

An ItsdbProfile containing the skeleton data (but the profile
data will already have been written to disk).  


**Raises**

ItsdbError if the destination directory could not be created.  




[AceGenerator]: ../delphin.interfaces.ace#acegenerator
[AceParser]: ../delphin.interfaces.ace#aceparser
[AceProcess]: ../delphin.interfaces.ace#aceprocess
[DelphinRestClient]: ../delphin.interfaces.rest#delphinrestclient
[Derivation]: ../delphin.derivation#derivation
[Dmrs]: ../delphin.mrs.xmrs#dmrs
[Eds]: ../delphin.mrs.eds#eds
[ElementaryPredication]: ../delphin.mrs.components#elementarypredication
[Field]: ../delphin.itsdb#field
[HandleConstraint]: ../delphin.mrs.components#handleconstraint
[IndividualConstraint]: ../delphin.mrs.components#individualconstraint
[ItsdbError]: ../delphin.exceptions#itsdberror
[ItsdbProfile]: ../delphin.itsdb#itsdbprofile
[ItsdbSkeleton]: ../delphin.itsdb#itsdbskeleton
[Link]: ../delphin.mrs.components#link
[Lnk]: ../delphin.mrs.components#lnk
[Mrs]: ../delphin.mrs.xmrs#mrs
[Node]: ../delphin.mrs.components#node
[ParseResponse]: ../delphin.interfaces.base#parseresponse
[ParseResult]: ../delphin.interfaces.base#parseresult
[Pred]: ../delphin.mrs.components#pred
[PyDelphinException]: ../delphin.exceptions#pydelphinexception
[PyDelphinWarning]: ../delphin.exceptions#pydelphinwarning
[SimpleMrsLexer]: ../delphin.extra.highlight#simplemrslexer
[TdlConsList]: ../delphin.tdl#tdlconslist
[TdlDefinition]: ../delphin.tdl#tdldefinition
[TdlDiffList]: ../delphin.tdl#tdldifflist
[TdlError]: ../delphin.exceptions#tdlerror
[TdlInflRule]: ../delphin.tdl#tdlinflrule
[TdlLexer]: ../delphin.extra.highlight#tdllexer
[TdlParsingError]: ../delphin.exceptions#tdlparsingerror
[TdlType]: ../delphin.tdl#tdltype
[TypedFeatureStructure]: ../delphin.tfs#typedfeaturestructure
[UdfNode]: ../delphin.derivation#udfnode
[UdfTerminal]: ../delphin.derivation#udfterminal
[UdfToken]: ../delphin.derivation#udftoken
[Xmrs]: ../delphin.mrs.xmrs#xmrs
[XmrsDeserializationError]: ../delphin.exceptions#xmrsdeserializationerror
[XmrsError]: ../delphin.exceptions#xmrserror
[XmrsPathError]: ../delphin.mrs.path#xmrspatherror
[XmrsPathNode]: ../delphin.mrs.path#xmrspathnode
[XmrsSerializationError]: ../delphin.exceptions#xmrsserializationerror
[XmrsStructureError]: ../delphin.exceptions#xmrsstructureerror
[XmrsWarning]: ../delphin.exceptions#xmrswarning
[YyToken]: ../delphin.tokens#yytoken
[YyTokenLattice]: ../delphin.tokens#yytokenlattice

