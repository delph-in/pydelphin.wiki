> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [mrs](delphin.mrs) ▸ **simpledmrs**


Serialization for the SimpleDMRS format.

Note that this format is provided by PyDelphin and not defined
anywhere, so it should only be used for user's convenience and not
used as an interchange format or for other practical purposes. It was
created with human legibility in mind (e.g. for investigating DMRSs
at the command line, because XML (DMRX) is not easy to read).
Deserialization is not provided.



# Classes and Functions

<a name="dump" href="#dump">`#`</a>
delphin.mrs.simpledmrs.**dump**(_fh, ms, kwargs_)



<a name="dumps" href="#dumps">`#`</a>
delphin.mrs.simpledmrs.**dumps**(_ms, single=False, properties=True, pretty_print=False, kwargs_)



<a name="serialize" href="#serialize">`#`</a>
delphin.mrs.simpledmrs.**serialize**(_ms, properties=True, encoding='unicode', indent=2_)




