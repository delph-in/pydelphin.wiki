
> [[Home]] ▸ [[API Reference]] ▸ [[Mrs]] ▸ **MrsPath**

### Classes

### Functions

<a name="find" href="Mrs-Path#find">#</a>
path.**find**(_xmrs_, _path_)

Return the first object in _xmrs_ found by _path_. The _path_ parameter
may be an [MrsPath](#MrsPath) or a string representing one.

<a name="findall" href="Mrs-Path#findall">#</a>
path.**findall**(_xmrs_, _path_)

Return all objects in _xmrs_ found by _path_. Arguments are the same as
in [find()](#find).

<a name="findsubgraphs" href="Mrs-Path#findsubgraphs">#</a>
path.**findsubgraphs**(_xmrs_, _path_)

Return all subgraphs in _xmrs_ that match the entire _path_. Arguments
are the same as in [find()](#find).

<a name="get_paths" href="Mrs-Path#get_paths">#</a>
path.**get_paths**(_xmrs_, _method="top-down"_, _flags=path.DEFAULT_)
