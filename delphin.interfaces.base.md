> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ [interfaces](delphin.interfaces#1) ▸ **base**
  

# Classes and Functions

## ParseResult

<a name="ParseResult-init" href="delphin.interfaces.base#ParseResult-init">#</a>
delphin.interfaces.base.**ParseResult**(_?_)
  
A wrapper around a result dictionary to automate deserialization
for supported formats. A ParseResult is still a dictionary, so the
raw data can be obtained using dict access.  




**Methods**

<a name="ParseResult-derivation" href="delphin.interfaces.base#ParseResult-derivation">#</a>
ParseResult.**derivation**()
  
Deserialize and return a Derivation object for UDF- or
JSON-formatted derivation data; otherwise return the original
string.  




--

<a name="ParseResult-tree" href="delphin.interfaces.base#ParseResult-tree">#</a>
ParseResult.**tree**()
  
Deserialize and return a labeled syntax tree. The tree data
may be a standalone datum, or embedded in the derivation.  




--

<a name="ParseResult-mrs" href="delphin.interfaces.base#ParseResult-mrs">#</a>
ParseResult.**mrs**()
  
Deserialize and return an Mrs object for simplemrs or
JSON-formatted MRS data; otherwise return the original string.  




--

<a name="ParseResult-eds" href="delphin.interfaces.base#ParseResult-eds">#</a>
ParseResult.**eds**()
  
Deserialize and return an Eds object for native- or
JSON-formatted EDS data; otherwise return the original string.  




--

<a name="ParseResult-dmrs" href="delphin.interfaces.base#ParseResult-dmrs">#</a>
ParseResult.**dmrs**()
  
Deserialize and return a Dmrs object for JSON-formatted DMRS
data; otherwise return the original string.  




--


## ParseResponse

<a name="ParseResponse-init" href="delphin.interfaces.base#ParseResponse-init">#</a>
delphin.interfaces.base.**ParseResponse**(_?_)
  
A wrapper around the response dictionary for more convenient
access to results.  




**Methods**

<a name="ParseResponse-results" href="delphin.interfaces.base#ParseResponse-results">#</a>
ParseResponse.**results**()
  
Return ParseResult objects for each result.  




--

<a name="ParseResponse-result" href="delphin.interfaces.base#ParseResponse-result">#</a>
ParseResponse.**result**(_i_)
  
Return a ParseResult object for the *i*th result.  




--

<a name="ParseResponse-tokens" href="delphin.interfaces.base#ParseResponse-tokens">#</a>
ParseResponse.**tokens**(_tokenset='internal'_)
  
Deserialize and return a YyTokenLattice object for the
initial or internal token set, if provided, from the YY
format or the JSON-formatted data; otherwise return the
original string.  


**Args**

* `tokenset` - either `initial` or `internal` (default: `internal`)  



--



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

