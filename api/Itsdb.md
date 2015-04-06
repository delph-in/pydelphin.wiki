
 > [[Home]] ▸ [[API Reference]] ▸ **Itsdb**


`delphin.itsdb`


## Classes


### ItsdbProfile

<a name="ItsdbProfile" href="Itsdb#ItsdbProfile">#</a>
itsdb.**ItsdbProfile**(_path_, _filters=None_, _applicators=None_, _index=True_)


##### Members and Properties

<a name="ItsdbProfile_root" href="Itsdb#ItsdbProfile_root">#</a>
itsdb.ItsdbProfile.**root**

<a name="ItsdbProfile_relations" href="Itsdb#ItsdbProfile_relations">#</a>
itsdb.ItsdbProfile.**relations**

<a name="ItsdbProfile_filters" href="Itsdb#ItsdbProfile_filters">#</a>
itsdb.ItsdbProfile.**filters**

<a name="ItsdbProfile_applicators" href="Itsdb#ItsdbProfile_applicators">#</a>
itsdb.ItsdbProfile.**applicators**


##### Methods

<a name="ItsdbProfile_read_table" href="Itsdb#ItsdbProfile_read_table">#</a>
itsdb.ItsdbProfile.**read_table**(_table_, _key_fitler=True_)

<a name="ItsdbProfile_read_raw_table" href="Itsdb#ItsdbProfile_read_raw_table">#</a>
itsdb.ItsdbProfile.**read_raw_table**(_table_)

<a name="ItsdbProfile_select" href="Itsdb#ItsdbProfile_select">#</a>
itsdb.ItsdbProfile.**select**(_table_, _cols_, _mode='list'_, _key_fitler=True_)

<a name="ItsdbProfile_write_table" href="Itsdb#ItsdbProfile_write_table">#</a>
itsdb.ItsdbProfile.**write_table**(_table_, _rows_, _append=False_, _gzip=False_)

<a name="ItsdbProfile_write_profile" href="Itsdb#ItsdbProfile_write_profile">#</a>
itsdb.ItsdbProfile.**write_profile**(_profile_directory_, _relations_filename=None_, _key_filter=True_, _append=False_, _gzip=None_)

<a name="ItsdbProfile_add_filter" href="Itsdb#ItsdbProfile_add_filter">#</a>
itsdb.ItsdbProfile.**add_filter**(_table_, _cols_, _condition_)

<a name="ItsdbProfile_add_applicator" href="Itsdb#ItsdbProfile_add_applicator">#</a>
itsdb.ItsdbProfile.**add_applicator**(_table_, _cols_, _function_)

<a name="ItsdbProfile_table_relations" href="Itsdb#ItsdbProfile_table_relations">#</a>
itsdb.ItsdbProfile.**table_relations**(_table_)


### Functions

<a name="get_relations" href="Itsdb#get_relations">#</a>
itsdb.**get_relations**(_path_)

<a name="get_data_specifier" href="Itsdb#get_data_specifier">#</a>
itsdb.**get_data_specifier**(_string_)

<a name="decode_row" href="Itsdb#decode_row">#</a>
itsdb.**decode_row**(_line_)

<a name="encode_row" href="Itsdb#encode_row">#</a>
itsdb.**encode_row**(_fields_)

<a name="escape" href="Itsdb#escape">#</a>
itsdb.**escape**(_string_)

<a name="unescape" href="Itsdb#unescape">#</a>
itsdb.**unescape**(_string_)

<a name="make_row" href="Itsdb#make_row">#</a>
itsdb.**make_row**(_row_, _fields_)

<a name="default_value" href="Itsdb#default_value">#</a>
itsdb.**default_value**(_fieldname_, _datatype_)

<a name="filter_rows" href="Itsdb#filter_rows">#</a>
itsdb.**filter_rows**(_filters_, _rows_)

<a name="apply_rows" href="Itsdb#apply_rows">#</a>
itsdb.**apply_rows**(_applicators_, _rows_)

<a name="select_rows" href="Itsdb#select_rows">#</a>
itsdb.**select_rows**(_cols_, _rows_, _mode='list'_)

<a name="match_rows" href="Itsdb#match_rows">#</a>
itsdb.**match_rows**(_rows1_, _rows2_, _key_, _sort_keys=True_)

<a name="make_skeleton" href="Itsdb#make_skeleton">#</a>
itsdb.**make_skeleton**(_path_, _relations_, _item_rows_, _gzip=False_)
