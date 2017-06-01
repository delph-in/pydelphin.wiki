> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [mrs](delphin.mrs) ▸ **penman**


Serialization functions for the PENMAN graph format.

Unlike other *MRS serializers, this one takes a *model* argument for
the load(), loads(), dump(), and dumps() methods, which determines what
the graph will look like. This is because DMRS and EDS (and possibly
others) yield different graph structures, but both can be encoded as
PENMAN graphs. In this sense, it's more like JSON formatting of *MRS.



# Classes and Functions

## XMRSCodec

<a name="XMRSCodec" href="#XMRSCodec">`#`</a>
delphin.mrs.penman.**XMRSCodec**(_indent=True, relation_sort=original_order_)


A parameterized encoder/decoder for graphs in PENMAN notation.



<a name="load" href="#load">`#`</a>
delphin.mrs.penman.**load**(_fh, model_)


Deserialize PENMAN graphs from a file (handle or filename)

Args:
* fh - filename or file object
* model - the Xmrs subclass instantiated from decoded triples

Returns:

a list of objects (of class *model*)


<a name="loads" href="#loads">`#`</a>
delphin.mrs.penman.**loads**(_s, model_)


Deserialize PENMAN graphs from a string

Args:
* s - a string containing PENMAN graphs
* model - the Xmrs subclass instantiated from decoded triples

Returns:

a list of objects (of class *model*)


<a name="dump" href="#dump">`#`</a>
delphin.mrs.penman.**dump**(_fh, xs, model=None, properties=False, indent=True, kwargs_)


Serialize [Xmrs] (or subclass) objects to PENMAN and write to a file

Args:
* fh - filename or file object
* xs - an iterator of [Xmrs] objects to serialize
* model - the Xmrs subclass used to get triples
* properties - if True, encode variable properties
* indent - if True, adaptively indent; if False or None, don't
  indent; if a non-negative integer N, indent N spaces per level
* pretty_print - (deprecated) if set, it overrides indent

Returns:

None


<a name="dumps" href="#dumps">`#`</a>
delphin.mrs.penman.**dumps**(_xs, model=None, properties=False, indent=True, kwargs_)


Serialize [Xmrs] (or subclass) objects to PENMAN notation

Args:
* xs - an iterator of [Xmrs] objects to serialize
* model - the Xmrs subclass used to get triples
* properties - if True, encode variable properties
* indent - if True, adaptively indent; if False or None, don't
  indent; if a non-negative integer N, indent N spaces per level
* pretty_print - (deprecated) if set, it overrides indent

Returns:

the PENMAN serialization of *xs*



