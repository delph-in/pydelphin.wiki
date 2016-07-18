> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ [mrs](delphin.mrs#1) ▸ **path**
  
Classes and functions for path exploration on semantic graphs.  




# Classes and Functions

## XmrsPathError

<a name="XmrsPathError-init" href="delphin.mrs.path#XmrsPathError-init">#</a>
delphin.mrs.path.**XmrsPathError**(_args, kwargs_)
  
Raised when there is an error processing *MRS objects.  




## XmrsPathNode

<a name="XmrsPathNode-init" href="delphin.mrs.path#XmrsPathNode-init">#</a>
delphin.mrs.path.**XmrsPathNode**(_nodeid, pred, context=None, links=None_)
  

**Methods**

<a name="XmrsPathNode-update" href="delphin.mrs.path#XmrsPathNode-update">#</a>
XmrsPathNode.**update**(_other_)
  

--

<a name="XmrsPathNode-depth" href="delphin.mrs.path#XmrsPathNode-depth">#</a>
XmrsPathNode.**depth**()
  

--

<a name="XmrsPathNode-order" href="delphin.mrs.path#XmrsPathNode-order">#</a>
XmrsPathNode.**order**()
  

--


<a name="axis_sort" href="delphin.mrs.path#axis_sort">#</a>
delphin.mrs.path.**axis_sort**(_axis_)
  
<a name="step_sort" href="delphin.mrs.path#step_sort">#</a>
delphin.mrs.path.**step_sort**(_step_)
  
<a name="walk" href="delphin.mrs.path#walk">#</a>
delphin.mrs.path.**walk**(_xmrs, start=0, method='headed', sort_key=step_sort_)
  
<a name="link_is_directed" href="delphin.mrs.path#link_is_directed">#</a>
delphin.mrs.path.**link_is_directed**(_link_)
  
<a name="headed" href="delphin.mrs.path#headed">#</a>
delphin.mrs.path.**headed**(_axis_)
  
<a name="get_nodeids" href="delphin.mrs.path#get_nodeids">#</a>
delphin.mrs.path.**get_nodeids**(_node_)
  
<a name="get_preds" href="delphin.mrs.path#get_preds">#</a>
delphin.mrs.path.**get_preds**(_node_)
  
<a name="copy" href="delphin.mrs.path#copy">#</a>
delphin.mrs.path.**copy**(_node, depth=-1, flags=255_)
  
<a name="follow" href="delphin.mrs.path#follow">#</a>
delphin.mrs.path.**follow**(_obj, axes_)
  
<a name="merge" href="delphin.mrs.path#merge">#</a>
delphin.mrs.path.**merge**(_base, obj, location=None_)
  
merge is like XmrsPathNode.update() except it raises errors on
unequal non-None values.  



<a name="format" href="delphin.mrs.path#format">#</a>
delphin.mrs.path.**format**(_node, sort_key=axis_sort, depth=-1, flags=190_)
  
<a name="find_paths" href="delphin.mrs.path#find_paths">#</a>
delphin.mrs.path.**find_paths**(_xmrs, nodeids=None, method='top-down', flags=190, max_distance=-1, subpath_select=list_)
  
<a name="explore" href="delphin.mrs.path#explore">#</a>
delphin.mrs.path.**explore**(_xmrs, nodeids=None, method='top-down', flags=190, max_distance=-1, subpath_select=list_)
  
<a name="read_path" href="delphin.mrs.path#read_path">#</a>
delphin.mrs.path.**read_path**(_path_string_)
  
<a name="find_node" href="delphin.mrs.path#find_node">#</a>
delphin.mrs.path.**find_node**(_base, node=None, nodeid=None, pred=None, context=None_)
  
<a name="match" href="delphin.mrs.path#match">#</a>
delphin.mrs.path.**match**(_pattern, p, flags=190_)
  
<a name="subpaths" href="delphin.mrs.path#subpaths">#</a>
delphin.mrs.path.**subpaths**(_p_)
  
<a name="reify_xmrs" href="delphin.mrs.path#reify_xmrs">#</a>
delphin.mrs.path.**reify_xmrs**(_path_)
  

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

