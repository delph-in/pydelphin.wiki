> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ [mrs](delphin.mrs#1) ▸ **query**
  
Functions for inspecting and interpreting the structure of an Xmrs.  




# Classes and Functions

<a name="select_nodeids" href="delphin.mrs.query#select_nodeids">#</a>
delphin.mrs.query.**select_nodeids**(_xmrs, iv=None, label=None, pred=None_)
  
Return the list of all nodeids whose respective [EP] has the
matching *iv* (intrinsic variable), *label*, or *pred* values. If
none match, return an empty list.  



<a name="select_nodes" href="delphin.mrs.query#select_nodes">#</a>
delphin.mrs.query.**select_nodes**(_xmrs, nodeid=None, pred=None_)
  
Return the list of all [Nodes] that have the matching *nodeid*
and/or *pred* values. If none match, return an empty list.  



<a name="select_eps" href="delphin.mrs.query#select_eps">#</a>
delphin.mrs.query.**select_eps**(_xmrs, nodeid=None, iv=None, label=None, pred=None_)
  
Return the list of all [EPs] that have the matching *nodeid*,
*iv*, *label*, and or *pred* values. If none match, return an
empty list.  



<a name="select_args" href="delphin.mrs.query#select_args">#</a>
delphin.mrs.query.**select_args**(_xmrs, nodeid=None, rargname=None, value=None_)
  
Return a list of triples (nodeid, rargname, value) for all arguments
matching *nodeid*, *rargname*, and/or *value* values. If none match,
return an empty list.  



<a name="select_links" href="delphin.mrs.query#select_links">#</a>
delphin.mrs.query.**select_links**(_xmrs, start=None, end=None, rargname=None, post=None_)
  
Return the list of all [Links] that have the matching *start*,
*end*, *rargname*, and/or *post* values. If none match, return
an empty list.  



<a name="select_hcons" href="delphin.mrs.query#select_hcons">#</a>
delphin.mrs.query.**select_hcons**(_xmrs, hi=None, relation=None, lo=None_)
  
Return the list of all [HandleConstraints] that have the matching
*hi*, *relation*, and/or *lo* values. If none match, return an
empty list.  



<a name="select_icons" href="delphin.mrs.query#select_icons">#</a>
delphin.mrs.query.**select_icons**(_xmrs, left=None, relation=None, right=None_)
  
Return the list of all [IndividualConstraints] that have the
matching *left*, *relation*, and/or *right* values. If none
match, return an empty list.  



<a name="find_argument_target" href="delphin.mrs.query#find_argument_target">#</a>
delphin.mrs.query.**find_argument_target**(_xmrs, nodeid, rargname_)
  
Return the target of an argument (rather than just the variable).  


**Args**

* `xmrs` - The [Xmrs] object to use.  
* `nodeid` - The nodeid of the argument.  
* `rargname` - The role-argument name of the argument.  

**Returns**

The object that is the target of the argument. Possible values
include:  

| Arg value          | e.g.  | Target                        |
| ------------------ | ----- | ----------------------------- |
| intrinsic variable | x4    | nodeid; of the EP with the IV |
| hole variable      | h0    | nodeid; HCONS's labelset head |
| label              | h1    | nodeid; label's labelset head |
| unbound variable   | i3    | the variable itself           |
| constant           | "IBM" | the constant itself           |  


**Note**

If the argument value is an intrinsic variable whose target is
an EP that has a quantifier, the non-quantifier EP's nodeid
will be returned. With this nodeid, one can then use
find_quantifier() to get its quantifier's nodeid.  



<a name="find_subgraphs_by_preds" href="delphin.mrs.query#find_subgraphs_by_preds">#</a>
delphin.mrs.query.**find_subgraphs_by_preds**(_xmrs, preds, connected=None_)
  
Yield subgraphs matching a list of preds. Because preds may match
multiple EPs/nodes in the Xmrs, more than one subgraph is
possible.  


**Args**

* `xmrs` - The [Xmrs] object to use.  
* `preds` - An iterable of [Preds] to include in subgraphs.  
* `connected` - If True, all yielded subgraphs must be connected,
  as determined by Xmrs.is_connected().  

**Yields**

[Xmrs] objects for the found subgraphs.  



<a name="intrinsic_variable" href="delphin.mrs.query#intrinsic_variable">#</a>
delphin.mrs.query.**intrinsic_variable**(_xmrs, nid_)
  
<a name="intrinsic_variables" href="delphin.mrs.query#intrinsic_variables">#</a>
delphin.mrs.query.**intrinsic_variables**(_xmrs_)
  
<a name="bound_variables" href="delphin.mrs.query#bound_variables">#</a>
delphin.mrs.query.**bound_variables**(_xmrs_)
  
<a name="in_labelset" href="delphin.mrs.query#in_labelset">#</a>
delphin.mrs.query.**in_labelset**(_xmrs, nodeids, label=None_)
  
Test if all nodeids share a label.  


**Args**

* `nodeids` - An iterable of nodeids.  
* `label` - If given, all nodeids must share this label.  

**Returns**

True if all nodeids share a label, otherwise False.  



<a name="find_quantifier" href="delphin.mrs.query#find_quantifier">#</a>
delphin.mrs.query.**find_quantifier**(_xmrs, nodeid_)
  
<a name="get_outbound_args" href="delphin.mrs.query#get_outbound_args">#</a>
delphin.mrs.query.**get_outbound_args**(_xmrs, nodeid, allow_unbound=True_)
  
<a name="nodeid" href="delphin.mrs.query#nodeid">#</a>
delphin.mrs.query.**nodeid**(_xmrs, iv, quantifier=False_)
  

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

