> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [mrs](delphin.mrs) ▸ **prolog**


Serialization functions for the Prolog format.



# Classes and Functions

<a name="dump" href="#dump">`#`</a>
delphin.mrs.prolog.**dump**(_fh, ms, single=False, pretty_print=False, kwargs_)


Serialize [Xmrs] objects to the Prolog representation and write
to a file

Args:
* fh - filename or file object
* ms - an iterator of [Xmrs] objects to serialize (unless the
  *single* option is `True`)
* single - if `True`, treat *ms* as a single [Xmrs] object
  instead of as an iterator
* pretty_print - if `True`, the output is formatted to be easier
  to read

Returns:

None


<a name="dumps" href="#dumps">`#`</a>
delphin.mrs.prolog.**dumps**(_ms, single=False, pretty_print=False, kwargs_)


Serialize an [Xmrs] object to the Prolog representation

Args:
* ms - an iterator of [Xmrs] objects to serialize (unless the
  *single* option is `True`)
* single - if `True`, treat *ms* as a single [Xmrs] object instead
  of as an iterator
* pretty_print - if `True`, the output is formatted to be easier to
  read

Returns:

the Prolog string representation of a corpus of [Xmrs]


<a name="serialize" href="#serialize">`#`</a>
delphin.mrs.prolog.**serialize**(_ms, pretty_print=False, kwargs_)


Serialize an MRS structure into Prolog.



