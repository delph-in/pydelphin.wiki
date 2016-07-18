> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ [mrs](delphin.mrs#1) ▸ **simplemrs**
  
Serialization functions for the SimpleMRS format.  




# Classes and Functions

<a name="highlight" href="delphin.mrs.simplemrs#highlight">#</a>
delphin.mrs.simplemrs.**highlight**(_text_)
  
<a name="load" href="delphin.mrs.simplemrs#load">#</a>
delphin.mrs.simplemrs.**load**(_fh, single=False, version=1.1, strict=False, errors='warn'_)
  
Deserialize SimpleMRSs from a file (handle or filename)  


**Args**

* `fh` - filename or file object  
* `single` - if `True`, only return the first read [Xmrs] object  
* `strict` - deprecated; a `True` value is the same as
  `errors='strict', and a `False` value is the same as
  `errors='warn'  
* `errors` - if `strict`, ill-formed MRSs raise an error; if
  `warn`, raise a warning instead; if `ignore`, do not warn
  or raise errors for ill-formed MRSs  

**Returns**

a generator of [Xmrs] objects (unless the *single* option is
`True`)  



<a name="loads" href="delphin.mrs.simplemrs#loads">#</a>
delphin.mrs.simplemrs.**loads**(_s, single=False, version=1.1, strict=False, errors='warn'_)
  
Deserialize SimpleMRS string representations  


**Args**

* `s` - a SimpleMRS string  
* `single` - if `True`, only return the first read [Xmrs] object  

**Returns**

a generator of [Xmrs] objects (unless the *single* option is
`True`)  



<a name="dump" href="delphin.mrs.simplemrs#dump">#</a>
delphin.mrs.simplemrs.**dump**(_fh, ms, single=False, version=1.1, pretty_print=False, color=False, kwargs_)
  
Serialize [Xmrs] objects to a SimpleMRS representation and write
to a file  


**Args**

* `fh` - filename or file object  
* `ms` - an iterator of [Xmrs] objects to serialize (unless the
  *single* option is `True`)  
* `single` - if `True`, treat *ms* as a single [Xmrs] object
  instead of as an iterator  
* `pretty_print` - if `True`, the output is formatted to be easier
  to read  
* `color` - if `True`, colorize the output with ANSI color codes  

**Returns**

None  



<a name="dumps" href="delphin.mrs.simplemrs#dumps">#</a>
delphin.mrs.simplemrs.**dumps**(_ms, single=False, version=1.1, pretty_print=False, color=False, kwargs_)
  
Serialize an [Xmrs] object to a SimpleMRS representation  


**Args**

* `ms` - an iterator of [Xmrs] objects to serialize (unless the
  *single* option is `True`)  
* `single` - if `True`, treat *ms* as a single [Xmrs] object instead
  of as an iterator  
* `pretty_print` - if `True`, the output is formatted to be easier to
  read  
* `color` - if `True`, colorize the output with ANSI color codes  

**Returns**

a SimpleMrs string representation of a corpus of [Xmrs]  



<a name="tokenize" href="delphin.mrs.simplemrs#tokenize">#</a>
delphin.mrs.simplemrs.**tokenize**(_string_)
  
Split the SimpleMrs string into tokens.  



<a name="deserialize" href="delphin.mrs.simplemrs#deserialize">#</a>
delphin.mrs.simplemrs.**deserialize**(_string, version=1.1, strict=True, errors='warn'_)
  
<a name="serialize" href="delphin.mrs.simplemrs#serialize">#</a>
delphin.mrs.simplemrs.**serialize**(_ms, version=1.1, pretty_print=False, color=False_)
  
Serialize an MRS structure into a SimpleMRS string.  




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

