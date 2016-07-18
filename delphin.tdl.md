> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ **tdl**
  
Classes and functions for parsing and inspecting TDL.  

This module makes it easy to inspect what is written on definitions in
Typed Description Language (TDL), but it doesn't interpret type
hierarchies (such as by performing unification, subsumption
calculations, or creating GLB types). That is, while it wouldn't be
useful for creating a parser, it is useful if you want to statically
inspect the types in a grammar and the constraints they apply.  




# Classes and Functions

## TdlDefinition

<a name="TdlDefinition-init" href="delphin.tdl#TdlDefinition-init">#</a>
delphin.tdl.**TdlDefinition**(_supertypes=None, featvals=None, comment=None_)
  
A TdlDefinition is like a TypedFeatureStructure but each structure
may have a list of supertypes instead of a type. It also allows for
comments.  




**Methods**

<a name="TdlDefinition-default" href="delphin.tdl#TdlDefinition-default">#</a>
TdlDefinition.**default**()
  

--

<a name="TdlDefinition-local_constraints" href="delphin.tdl#TdlDefinition-local_constraints">#</a>
TdlDefinition.**local_constraints**()
  

--


## TdlConsList

<a name="TdlConsList-init" href="delphin.tdl#TdlConsList-init">#</a>
delphin.tdl.**TdlConsList**(_supertypes=None, featvals=None, comment=None_)
  
A TdlDefinition is like a TypedFeatureStructure but each structure
may have a list of supertypes instead of a type. It also allows for
comments.  




**Methods**

<a name="TdlConsList-default" href="delphin.tdl#TdlConsList-default">#</a>
TdlConsList.**default**()
  

--

<a name="TdlConsList-local_constraints" href="delphin.tdl#TdlConsList-local_constraints">#</a>
TdlConsList.**local_constraints**()
  

--

<a name="TdlConsList-values" href="delphin.tdl#TdlConsList-values">#</a>
TdlConsList.**values**()
  

--


## TdlDiffList

<a name="TdlDiffList-init" href="delphin.tdl#TdlDiffList-init">#</a>
delphin.tdl.**TdlDiffList**(_supertypes=None, featvals=None, comment=None_)
  
A TdlDefinition is like a TypedFeatureStructure but each structure
may have a list of supertypes instead of a type. It also allows for
comments.  




**Methods**

<a name="TdlDiffList-default" href="delphin.tdl#TdlDiffList-default">#</a>
TdlDiffList.**default**()
  

--

<a name="TdlDiffList-local_constraints" href="delphin.tdl#TdlDiffList-local_constraints">#</a>
TdlDiffList.**local_constraints**()
  

--

<a name="TdlDiffList-values" href="delphin.tdl#TdlDiffList-values">#</a>
TdlDiffList.**values**()
  

--


## TdlType

<a name="TdlType-init" href="delphin.tdl#TdlType-init">#</a>
delphin.tdl.**TdlType**(_identifier, definition, coreferences=None_)
  
A TdlDefinition is like a TypedFeatureStructure but each structure
may have a list of supertypes instead of a type. It also allows for
comments.  




**Methods**

<a name="TdlType-default" href="delphin.tdl#TdlType-default">#</a>
TdlType.**default**()
  

--

<a name="TdlType-local_constraints" href="delphin.tdl#TdlType-local_constraints">#</a>
TdlType.**local_constraints**()
  

--


## TdlInflRule

<a name="TdlInflRule-init" href="delphin.tdl#TdlInflRule-init">#</a>
delphin.tdl.**TdlInflRule**(_identifier, affix=None, kwargs_)
  
A TdlDefinition is like a TypedFeatureStructure but each structure
may have a list of supertypes instead of a type. It also allows for
comments.  




**Methods**

<a name="TdlInflRule-default" href="delphin.tdl#TdlInflRule-default">#</a>
TdlInflRule.**default**()
  

--

<a name="TdlInflRule-local_constraints" href="delphin.tdl#TdlInflRule-local_constraints">#</a>
TdlInflRule.**local_constraints**()
  

--


<a name="tokenize" href="delphin.tdl#tokenize">#</a>
delphin.tdl.**tokenize**(_s_)
  
<a name="lex" href="delphin.tdl#lex">#</a>
delphin.tdl.**lex**(_stream_)
  
Yield (line_no, event, obj)  



<a name="parse" href="delphin.tdl#parse">#</a>
delphin.tdl.**parse**(_f_)
  
<a name="parse_typedef" href="delphin.tdl#parse_typedef">#</a>
delphin.tdl.**parse_typedef**(_tokens_)
  
<a name="parse_affixes" href="delphin.tdl#parse_affixes">#</a>
delphin.tdl.**parse_affixes**(_tokens_)
  
<a name="parse_conjunction" href="delphin.tdl#parse_conjunction">#</a>
delphin.tdl.**parse_conjunction**(_tokens_)
  
<a name="parse_avm" href="delphin.tdl#parse_avm">#</a>
delphin.tdl.**parse_avm**(_tokens_)
  
<a name="parse_attr_val" href="delphin.tdl#parse_attr_val">#</a>
delphin.tdl.**parse_attr_val**(_tokens_)
  
<a name="parse_cons_list" href="delphin.tdl#parse_cons_list">#</a>
delphin.tdl.**parse_cons_list**(_tokens_)
  
<a name="parse_diff_list" href="delphin.tdl#parse_diff_list">#</a>
delphin.tdl.**parse_diff_list**(_tokens_)
  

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

