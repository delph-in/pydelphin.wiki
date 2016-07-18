> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ [mrs](delphin.mrs#1) ▸ **compare**
  

# Classes and Functions

<a name="isomorphic" href="delphin.mrs.compare#isomorphic">#</a>
delphin.mrs.compare.**isomorphic**(_q, g, check_varprops=True_)
  
Return `True` if Xmrs objects *q* and *g* are isomorphic.  

Isomorphicity compares the predicates of an Xmrs, the variable
properties of their predications (if `check_varprops=True`),
constant arguments, and the argument structure between
predications. Node IDs and Lnk values are ignored.  


**Args**

* `q` - the left Xmrs to compare  
* `g` - the right Xmrs to compare  
* `check_varprops` - if `True`, make sure variable properties are
  equal for mapped predications  


<a name="compare_bags" href="delphin.mrs.compare#compare_bags">#</a>
delphin.mrs.compare.**compare_bags**(_testbag, goldbag, count_only=True_)
  
Compare two bags of Xmrs objects, returning a triple of
(unique in test, shared, unique in gold).  


**Args**

* `testbag` - An iterable of Xmrs objects to test.  
* `goldbag` - An iterable of Xmrs objects to compare against.  
* `count_only` - If True, the returned triple will only have the
  counts of each; if False, a list of Xmrs objects will be
  returned for each (using the ones from testbag for the
  shared set)  

**Returns**

A triple of (unique in test, shared, unique in gold), where
each of the three items is an integer count if the count_only
parameter is True, or a list of Xmrs objects otherwise.  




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

