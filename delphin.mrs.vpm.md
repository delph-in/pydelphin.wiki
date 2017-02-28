> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [mrs](delphin.mrs) ▸ **vpm**


Variable property mappings (VPMs) convert grammar-internal variables
(e.g. `event5`) to the grammar-external form (e.g. `e5`), and also map
variable properties (e.g. `PNG: 1pl` might map to `PERS: 1` and
`NUM: pl`). See http://moin.delph-in.net/RmrsVpm for more information.



# Classes and Functions

## VPM

<a name="VPM" href="#VPM">`#`</a>
delphin.mrs.vpm.**VPM**(_typemap, propmap, semi=None_)


A variable-property mapping.

This class contains the rules for mapping variable properties from
the grammar-internal definitions to grammar-external ones, and back
again.

Args:
* typemap - an iterable of (src, OP, tgt) iterables
* propmap - an iterable of (featset, valmap) tuples, where
  featmap is a tuple of two lists: (source_features,
  target_features); and valmap is a list of value tuples:
  (source_values, OP, target_values)
* semi - if provided, the [SemI] object is used for more
  sophisticated value comparisons


Methods:

* <a name="VPM-apply" href="#VPM-apply">`#`</a>
  VPM.**apply**(_var, props, reverse=False_)
  
  Apply the VPM to variable *var* and properties *props*.
  
  Args:
  * var - a variable
  * props - a dictionary mapping properties to values
  * reverse - if True, apply the rules in reverse (e.g. from
    grammar-external to grammar-internal forms)
  
  Returns:
  
  a tuple (v, p) of the mapped variable and properties
  
  

<a name="load" href="#load">`#`</a>
delphin.mrs.vpm.**load**(_source, semi=None_)


Read a variable-property mapping from *source* and return the VPM.

Args:
* source - a filename or file-like object containing the VPM
  definitions
* semi - a [SemI] instance; if provided, it is passed to the VPM
  constructor

Returns:

a VPM instance



