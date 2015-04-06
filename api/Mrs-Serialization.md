
> [[Home]] ▸ [[API Reference]] ▸ [[Mrs]] ▸ **Serialization**

\*MRS serializers in pyDelphin take an Xmrs object, or iterable of Xmrs
objects, and serialize them to a text stream. Deserializers go the other
way, taking a stream of text and yielding an Xmrs object or iterable of
Xmrs objects. All serialization modules use the
[Pickle protocol](https://docs.python.org/3/library/pickle.html) and
provide [load()](#load), [loads()](#loads), [dump()](#dump), and
[dumps()](#dumps) functions for reading or writing from files or
strings.

### Common interface

The following functions are implemented for each serializer.

<a name="load" href="Serialization#load">#</a>
**load**(_fh_, _single=False_)

Read and deserialize \*MRS objects from the file-like object _fh_. If
_single_ is _False_, load() returns a generator that yields each
deserialized object. If _single_ is _True_, load() returns the first
object deserialized from _fh_.

<a name="loads" href="Serialization#loads">#</a>
**loads**(_s_, _single=False_)

Read and deserialize \*MRS objects from the string _s_. If _single_ is
_False_, loads() returns a generator that yields each deserialized
object. If _single_ is _True_, loads() returns the first object
deserialized from _s_.

<a name="dump" href="Serialization#dump">#</a>
**dump**(_fh_, _xs_, _single=False_, _\*\*kwargs_)

Serialize \*MRS objects and write them to the file-like object _fh_.
If _single_ is _False_, _xs_ is considered an iterable of \*MRS objects,
otherwise if _single_ is _True_, _xs_ is considered a single \*MRS
object instance. Additional keyword arguments given by \*\*kwargs may be
defined for individual serializers for custom output formatting.

<a name="dumps" href="Serialization#dumps">#</a>
**dumps**(_xs_, _single=False_, _\*\*kwargs_)

Serialize \*MRS objects to a string which is returned by dumps(). If
_single_ is _False_, _xs_ is considered an iterable of \*MRS objects,
otherwise if _single_ is _True_, _xs_ is considered a single \*MRS
object instance. Additional keyword arguments given by \*\*kwargs may be
defined for individual serializers for custom output formatting.

### Common interface (additional functions)

These functions may be implemented for a serializer for convenience.

<a name="load_one" href="Serialization#load_one">#</a>
**load_one**(_fh_, _\*\*kwargs_)

Call [load()](#load) with _single=True_.

<a name="loads_one" href="Serialization#loads_one">#</a>
**loads_one**(_s_, _\*\*kwargs_)

Call [loads()](#loads) with _single=True_.

<a name="dump_one" href="Serialization#dump_one">#</a>
**dump_one**(_fh_, _xs_, _\*\*kwargs_)

Call [dump()](#dump) with _single=True_.

<a name="dumps_one" href="Serialization#dumps_one">#</a>
**dumps_one**(_xs_, _\*\*kwargs_)

Call [dumps()](#dumps) with _single=True_.


# SimpleMrs

`delphin.mrs.simplemrs`

<a name="simplemrs_load" href="Serialization#simplemrs_load">#</a>
simplemrs.**load**(_fh_, _single=False_)

<a name="simplemrs_loads" href="Serialization#simplemrs_loads">#</a>
simplemrs.**loads**(_s_, _single=False_)

<a name="simplemrs_dump" href="Serialization#simplemrs_dump">#</a>
simplemrs.**dump**(_fh_, _xs_, _single=False_, _version=1.1_, _pretty_print=False_, _color=False_, _\*\*kwargs_)

<a name="simplemrs_dumps" href="Serialization#simplemrs_dumps">#</a>
simplemrs.**dumps**(_xs_, _single=False_, _version=1.1_, _pretty_print=False_, _color=False_, _\*\*kwargs_)

<a name="simplemrs_load_one" href="Serialization#simplemrs_load_one">#</a>
simplemrs.**load_one**(_fh_, _\*\*kwargs_)

<a name="simplemrs_loads_one" href="Serialization#simplemrs_loads_one">#</a>
simplemrs.**loads_one**(_s_, _\*\*kwargs_)

<a name="simplemrs_dump_one" href="Serialization#simplemrs_dump_one">#</a>
simplemrs.**dump_one**(_fh_, _xs_, _\*\*kwargs_)

<a name="simplemrs_dumps_one" href="Serialization#simplemrs_dumps_one">#</a>
simplemrs.**dumps_one**(_xs_, _\*\*kwargs_)


# MRX

`delphin.mrs.mrx`

<a name="mrx_load" href="Serialization#mrx_load">#</a>
mrx.**load**(_fh_, _single=False_)

<a name="mrx_loads" href="Serialization#mrx_loads">#</a>
mrx.**loads**(_s_, _single=False_, _encoding='utf-8'_)

<a name="mrx_dump" href="Serialization#mrx_dump">#</a>
mrx.**dump**(_fh_, _xs_, _single=False_, _encoding='unicode'_, _pretty_print=False_, _\*\*kwargs_)

<a name="mrx_dumps" href="Serialization#mrx_dumps">#</a>
mrx.**dumps**(_xs_, _single=False_, _encoding='unicode'_, _pretty_print=False_, _\*\*kwargs_)

<a name="mrx_load_one" href="Serialization#mrx_load_one">#</a>
mrx.**load_one**(_fh_, _\*\*kwargs_)

<a name="mrx_loads_one" href="Serialization#mrx_loads_one">#</a>
mrx.**loads_one**(_s_, _\*\*kwargs_)

<a name="mrx_dump_one" href="Serialization#mrx_dump_one">#</a>
mrx.**dump_one**(_fh_, _xs_, _\*\*kwargs_)

<a name="mrx_dumps_one" href="Serialization#mrx_dumps_one">#</a>
mrx.**dumps_one**(_xs_, _\*\*kwargs_)


# DMRX

`delphin.mrs.dmrx`

<a name="dmrx_load" href="Serialization#dmrx_load">#</a>
dmrx.**load**(_fh_, _single=False_)

<a name="dmrx_loads" href="Serialization#dmrx_loads">#</a>
dmrx.**loads**(_s_, _single=False_, _encoding='utf-8'_)

<a name="dmrx_dump" href="Serialization#dmrx_dump">#</a>
dmrx.**dump**(_fh_, _xs_, _single=False_, _encoding='unicode'_, _pretty_print=False_, _\*\*kwargs_)

<a name="dmrx_dumps" href="Serialization#dmrx_dumps">#</a>
dmrx.**dumps**(_xs_, _single=False_, _encoding='unicode'_, _pretty_print=False_, _\*\*kwargs_)

<a name="dmrx_load_one" href="Serialization#dmrx_load_one">#</a>
dmrx.**load_one**(_fh_, _\*\*kwargs_)

<a name="dmrx_loads_one" href="Serialization#dmrx_loads_one">#</a>
dmrx.**loads_one**(_s_, _\*\*kwargs_)

<a name="dmrx_dump_one" href="Serialization#dmrx_dump_one">#</a>
dmrx.**dump_one**(_fh_, _xs_, _\*\*kwargs_)

<a name="dmrx_dumps_one" href="Serialization#dmrx_dumps_one">#</a>
dmrx.**dumps_one**(_xs_, _\*\*kwargs_)


# EDS

`delphin.mrs.eds`

<a name="eds_dump" href="Serialization#eds_dump">#</a>
eds.**dump**(_fh_, _xs_, _single=False_, _pretty_print=False_, _\*\*kwargs_)

<a name="eds_dumps" href="Serialization#eds_dumps">#</a>
eds.**dumps**(_xs_, _single=False_, _pretty_print=False_, _\*\*kwargs_)
