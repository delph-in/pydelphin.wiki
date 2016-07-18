> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ **derivation**
  
Classes and functions related to Derivation trees.
see here: http://moin.delph-in.net/ItsdbDerivations  

For the following example from Jacy:  

```
遠く    に  銃声    が  聞こえ た 。
tooku   ni  juusei  ga  kikoe-ta
distant LOC gunshot NOM can.hear-PFV
"Shots were heard in the distance."
```  

Here is the derivation tree of a parse:  

```
(utterance-root
(564 utterance_rule-decl-finite 1.02132 0 6
 (563 hf-adj-i-rule 1.04014 0 6
  (557 hf-complement-rule -0.27164 0 2
   (556 quantify-n-rule 0.311511 0 1
    (23 tooku_1 0.152496 0 1
     ("遠く" 0 1)))
   (42 ni-narg 0.478407 1 2
    ("に" 1 2)))
  (562 head_subj_rule 1.512 2 6
   (559 hf-complement-rule -0.378462 2 4
    (558 quantify-n-rule 0.159015 2 3
     (55 juusei_1 0 2 3
      ("銃声" 2 3)))
    (56 ga 0.462257 3 4
     ("が" 3 4)))
   (561 vstem-vend-rule 1.34202 4 6
    (560 i-lexeme-v-stem-infl-rule 0.365568 4 5
     (65 kikoeru-stem 0 4 5
      ("聞こえ" 4 5)))
    (81 ta-end 0.0227589 5 6
     ("た" 5 6)))))))
```  

Derivation trees have 3 types of nodes:
* root nodes, with only an entity name and a single child
* normal nodes, with 5 fields (below) and a list of children
  - *id* (an integer id given by the processor that produced the derivation)
  - *entity* (e.g. rule or type name)
  - *score* (a (MaxEnt) score for the subtree rooted at the current node)
  - *start* (the character index of the left-most side of the tree)
  - *end* (the character index of the right-most side of the tree)
* terminal/left/lexical nodes, which contain the input tokens processed
  by that subtree  

This module has a class UdfNode for capturing root and normal nodes.
Root nodes are expressed as a UdfNode whose *id* is `None`. For root
nodes, all fields except entity and the list of daughters are expected
to be `None`. Leaf nodes are simply an iterable of token information.  

The Derivation class---itself a UdfNode---, has some tree-level
operations defined, in particular the `from_string()` method, which is
used to read the serialized derivation into a Python object.  




# Classes and Functions

## UdfToken

<a name="UdfToken-init" href="delphin.derivation#UdfToken-init">#</a>
delphin.derivation.**UdfToken**(_id, tfs_)
  
Token data are not formally nodes, but do have an *id*. Most
[UdfTerminal] nodes will only have one [UdfToken], but multiword
entities (e.g. "ad hoc") will have more than one.  




## UdfTerminal

<a name="UdfTerminal-init" href="delphin.derivation#UdfTerminal-init">#</a>
delphin.derivation.**UdfTerminal**(_form, tokens=None, parent=None_)
  
Terminal nodes in the Unified Derivation Format. The *form*
field is always set, but *tokens* may be `None`.
See: http://moin.delph-in.net/ItsdbDerivations  




**Methods**

<a name="UdfTerminal-is_root" href="delphin.derivation#UdfTerminal-is_root">#</a>
UdfTerminal.**is_root**()
  
Return True if the node is a root node. Note that this is a
specific type of node, and not just the top node. By convention,
a node is root if its *id* is `None`.  




--

<a name="UdfTerminal-to_udf" href="delphin.derivation#UdfTerminal-to_udf">#</a>
UdfTerminal.**to_udf**(_indent=1_)
  
Encode the node and its descendants in the UDF format.  




--

<a name="UdfTerminal-to_udx" href="delphin.derivation#UdfTerminal-to_udx">#</a>
UdfTerminal.**to_udx**(_indent=1_)
  
Encode the node and its descendants in the UDF export format.  




--

<a name="UdfTerminal-to_dict" href="delphin.derivation#UdfTerminal-to_dict">#</a>
UdfTerminal.**to_dict**(_fields=('entity', 'head', 'id', 'start', 'daughters', 'form', 'end', 'tokens', 'type', 'score'), labels=None_)
  
Encode the node as a dictionary suitable for JSON serialization.  


**Args**

* `fields` - if given, this is a whitelist of fields to include
  on nodes (`daughters` and `form` are always shown)  
* `labels` - optional label annotations to embed in the
  derivation dict; the value is a list of lists matching
  the structure of the derivation (e.g., 
  `["S" ["NP" ["NNS" ["Dogs"]]] ["VP" ["VBZ" ["bark"]]]]`)  



--


## UdfNode

<a name="UdfNode-init" href="delphin.derivation#UdfNode-init">#</a>
delphin.derivation.**UdfNode**(_id, entity, score=None, start=None, end=None, daughters=None, head=None, type=None, parent=None_)
  
Normal (non-leaf) nodes in the Unified Derivation Format. Root nodes
are just UdfNodes whose *id*, by convention, is `None`. The
*daughters* list can composed of either UdfNodes or other objects
(generally it should be uniformly one or the other). In the latter
case, the UdfNode is a preterminal, and the daughters are terminal
nodes.
See: http://moin.delph-in.net/ItsdbDerivations  




**Methods**

<a name="UdfNode-is_root" href="delphin.derivation#UdfNode-is_root">#</a>
UdfNode.**is_root**()
  
Return True if the node is a root node. Note that this is a
specific type of node, and not just the top node. By convention,
a node is root if its *id* is `None`.  




--

<a name="UdfNode-to_udf" href="delphin.derivation#UdfNode-to_udf">#</a>
UdfNode.**to_udf**(_indent=1_)
  
Encode the node and its descendants in the UDF format.  




--

<a name="UdfNode-to_udx" href="delphin.derivation#UdfNode-to_udx">#</a>
UdfNode.**to_udx**(_indent=1_)
  
Encode the node and its descendants in the UDF export format.  




--

<a name="UdfNode-to_dict" href="delphin.derivation#UdfNode-to_dict">#</a>
UdfNode.**to_dict**(_fields=('entity', 'head', 'id', 'start', 'daughters', 'form', 'end', 'tokens', 'type', 'score'), labels=None_)
  
Encode the node as a dictionary suitable for JSON serialization.  


**Args**

* `fields` - if given, this is a whitelist of fields to include
  on nodes (`daughters` and `form` are always shown)  
* `labels` - optional label annotations to embed in the
  derivation dict; the value is a list of lists matching
  the structure of the derivation (e.g., 
  `["S" ["NP" ["NNS" ["Dogs"]]] ["VP" ["VBZ" ["bark"]]]]`)  



--

<a name="UdfNode-is_head" href="delphin.derivation#UdfNode-is_head">#</a>
UdfNode.**is_head**()
  
Return `True` if the node is a head (is marked as a head in
the UDX format or has no siblings), `False` if the node is
known to not be a head (has a sibling that is a head), or
otherwise return `None`.  




--

<a name="UdfNode-basic_entity" href="delphin.derivation#UdfNode-basic_entity">#</a>
UdfNode.**basic_entity**()
  
Return the entity without the lexical type information. In the
export (UDX) format, lexical types follow entities of
preterminal nodes, joined by an at-sign (`@`). In regular UDF or
non-preterminal nodes, this will just return the entity string.  




--

<a name="UdfNode-lexical_type" href="delphin.derivation#UdfNode-lexical_type">#</a>
UdfNode.**lexical_type**()
  
Return the lexical type of a preterminal node. In export (UDX)
format, lexical types follow entities of preterminal nodes,
joined by an at-sign (`@`). In regular UDF or non-preterminal
nodes, this will return None.  




--


## Derivation

<a name="Derivation-init" href="delphin.derivation#Derivation-init">#</a>
delphin.derivation.**Derivation**(_id, entity, score=None, start=None, end=None, daughters=None, head=None, type=None, parent=None_)
  
A class for reading, writing, and storing derivation trees. Objects
of this class are UDF nodes.  




**Methods**

<a name="Derivation-is_root" href="delphin.derivation#Derivation-is_root">#</a>
Derivation.**is_root**()
  
Return True if the node is a root node. Note that this is a
specific type of node, and not just the top node. By convention,
a node is root if its *id* is `None`.  




--

<a name="Derivation-to_udf" href="delphin.derivation#Derivation-to_udf">#</a>
Derivation.**to_udf**(_indent=1_)
  
Encode the node and its descendants in the UDF format.  




--

<a name="Derivation-to_udx" href="delphin.derivation#Derivation-to_udx">#</a>
Derivation.**to_udx**(_indent=1_)
  
Encode the node and its descendants in the UDF export format.  




--

<a name="Derivation-to_dict" href="delphin.derivation#Derivation-to_dict">#</a>
Derivation.**to_dict**(_fields=('entity', 'head', 'id', 'start', 'daughters', 'form', 'end', 'tokens', 'type', 'score'), labels=None_)
  
Encode the node as a dictionary suitable for JSON serialization.  


**Args**

* `fields` - if given, this is a whitelist of fields to include
  on nodes (`daughters` and `form` are always shown)  
* `labels` - optional label annotations to embed in the
  derivation dict; the value is a list of lists matching
  the structure of the derivation (e.g., 
  `["S" ["NP" ["NNS" ["Dogs"]]] ["VP" ["VBZ" ["bark"]]]]`)  



--

<a name="Derivation-is_head" href="delphin.derivation#Derivation-is_head">#</a>
Derivation.**is_head**()
  
Return `True` if the node is a head (is marked as a head in
the UDX format or has no siblings), `False` if the node is
known to not be a head (has a sibling that is a head), or
otherwise return `None`.  




--

<a name="Derivation-basic_entity" href="delphin.derivation#Derivation-basic_entity">#</a>
Derivation.**basic_entity**()
  
Return the entity without the lexical type information. In the
export (UDX) format, lexical types follow entities of
preterminal nodes, joined by an at-sign (`@`). In regular UDF or
non-preterminal nodes, this will just return the entity string.  




--

<a name="Derivation-lexical_type" href="delphin.derivation#Derivation-lexical_type">#</a>
Derivation.**lexical_type**()
  
Return the lexical type of a preterminal node. In export (UDX)
format, lexical types follow entities of preterminal nodes,
joined by an at-sign (`@`). In regular UDF or non-preterminal
nodes, this will return None.  




--

<a name="Derivation-from_string" href="delphin.derivation#Derivation-from_string">#</a>
Derivation.**from_string**()
  
Instantiate a Derivation from a standard string representation.
See here for details: http://moin.delph-in.net/ItsdbDerivations  

This method accommodates both the normal UDF format and the
UDX export format.  




--

<a name="Derivation-from_dict" href="delphin.derivation#Derivation-from_dict">#</a>
Derivation.**from_dict**()
  
Decode from a dictionary as from UdfNode.to_dict().  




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

