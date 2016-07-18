> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ **tokens**
  

# Classes and Functions

## YyToken

<a name="YyToken-init" href="delphin.tokens#YyToken-init">#</a>
delphin.tokens.**YyToken**(_id, start, end, lnk, paths, form, surface, ipos, lrules, pos_)
  
YyToken(id, start, end, lnk, paths, form, surface, ipos, lrules, pos)  





## YyTokenLattice

<a name="YyTokenLattice-init" href="delphin.tokens#YyTokenLattice-init">#</a>
delphin.tokens.**YyTokenLattice**(_tokens_)
  
A lattice of YY Tokens.  


**Args**

* `tokens` - a list of YyToken objects  



**Methods**

<a name="YyTokenLattice-from_string" href="delphin.tokens#YyTokenLattice-from_string">#</a>
YyTokenLattice.**from_string**()
  
Decode from the YY token lattice format.  




--

<a name="YyTokenLattice-from_list" href="delphin.tokens#YyTokenLattice-from_list">#</a>
YyTokenLattice.**from_list**()
  
Decode from a list as from YyTokenLattice.to_list().  




--

<a name="YyTokenLattice-to_list" href="delphin.tokens#YyTokenLattice-to_list">#</a>
YyTokenLattice.**to_list**()
  
Encode the token lattice as a list suitable for JSON serialization.  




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

