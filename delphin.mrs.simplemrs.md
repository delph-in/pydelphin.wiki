> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [mrs](delphin.mrs) ▸ **simplemrs**


Serialization functions for the SimpleMRS format.



# Classes and Functions

<a name="highlight" href="#highlight">`#`</a>
delphin.mrs.simplemrs.**highlight**(_text_)



<a name="load" href="#load">`#`</a>
delphin.mrs.simplemrs.**load**(_fh, single=False, version=1.1, strict=False, errors='warn'_)


Deserialize SimpleMRSs from a file (handle or filename)

Args:
* fh - filename or file object
* single - if `True`, only return the first read [Xmrs] object
* strict - deprecated; a `True` value is the same as
  `errors='strict', and a `False` value is the same as
  `errors='warn'
* errors - if `strict`, ill-formed MRSs raise an error; if
  `warn`, raise a warning instead; if `ignore`, do not warn
  or raise errors for ill-formed MRSs

Returns:

a generator of [Xmrs] objects (unless the *single* option is
`True`)


<a name="loads" href="#loads">`#`</a>
delphin.mrs.simplemrs.**loads**(_s, single=False, version=1.1, strict=False, errors='warn'_)


Deserialize SimpleMRS string representations

Args:
* s - a SimpleMRS string
* single - if `True`, only return the first read [Xmrs] object

Returns:

a generator of [Xmrs] objects (unless the *single* option is
`True`)


<a name="dump" href="#dump">`#`</a>
delphin.mrs.simplemrs.**dump**(_fh, ms, single=False, version=1.1, properties=True, pretty_print=False, color=False, kwargs_)


Serialize [Xmrs] objects to a SimpleMRS representation and write
to a file

Args:
* fh - filename or file object
* ms - an iterator of [Xmrs] objects to serialize (unless the
  *single* option is `True`)
* single - if `True`, treat *ms* as a single [Xmrs] object
  instead of as an iterator
* properties - if False, suppress variable properties
* pretty_print - if `True`, the output is formatted to be easier
  to read
* color - if `True`, colorize the output with ANSI color codes

Returns:

None


<a name="dumps" href="#dumps">`#`</a>
delphin.mrs.simplemrs.**dumps**(_ms, single=False, version=1.1, properties=True, pretty_print=False, color=False, kwargs_)


Serialize an [Xmrs] object to a SimpleMRS representation

Args:
* ms - an iterator of [Xmrs] objects to serialize (unless the
  *single* option is `True`)
* single - if `True`, treat *ms* as a single [Xmrs] object instead
  of as an iterator
* properties - if False, suppress variable properties
* pretty_print - if `True`, the output is formatted to be easier to
  read
* color - if `True`, colorize the output with ANSI color codes

Returns:

a SimpleMrs string representation of a corpus of [Xmrs]


<a name="tokenize" href="#tokenize">`#`</a>
delphin.mrs.simplemrs.**tokenize**(_string_)


Split the SimpleMrs string into tokens.


<a name="deserialize" href="#deserialize">`#`</a>
delphin.mrs.simplemrs.**deserialize**(_string, version=1.1, strict=True, errors='warn'_)



<a name="serialize" href="#serialize">`#`</a>
delphin.mrs.simplemrs.**serialize**(_ms, version=1.1, properties=True, pretty_print=False, color=False_)


Serialize an MRS structure into a SimpleMRS string.



