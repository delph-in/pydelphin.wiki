> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ **mrs**
  
This module contains classes and methods related to Minimal Recursion
Semantics (Copestake et al. 2005). In addition to MRS, there are the
related formalisms Robust Minimal Recursion Semantics (RMRS;
Copestake, 2003), Elementary Dependency Structures (Oepen and Lønning,
2006), and Dependency Minimal Recursion Semantics (DMRS; Copestake,
2009). In pyDelphin, the greater MRS formalism is referred to as \*MRS
(so "MRS" then refers to the original formalism), and the [Xmrs] class
is implemented to handle all of them (note: RMRS support is postponed
until a need is established).  

Users will interact mostly with [Xmrs] objects, but will not often
instantiate them directly. Instead, they are created by serializing
one of the various formats (such as delphin.mrs.simplemrs,
delphin.mrs.mrx, or delphin.mrs.dmrx). No matter
what serialization format (or formalism) is used to load a \*MRS
structure, it will be stored the same way in memory, so any queries or
actions taken on these structures will use the same methods.  

Internally, an [Xmrs] object may be built up of various component
classes, such as [ElementaryPredication], [Node], or
[HandleConstraint].  



# Modules

* [delphin.mrs.compare](delphin.mrs.compare)
* [delphin.mrs.components](delphin.mrs.components)
* [delphin.mrs.config](delphin.mrs.config)
* [delphin.mrs.dmrx](delphin.mrs.dmrx)
* [delphin.mrs.eds](delphin.mrs.eds)
* [delphin.mrs.mrx](delphin.mrs.mrx)
* [delphin.mrs.path](delphin.mrs.path)
* [delphin.mrs.query](delphin.mrs.query)
* [delphin.mrs.simpledmrs](delphin.mrs.simpledmrs)
* [delphin.mrs.simplemrs](delphin.mrs.simplemrs)
* [delphin.mrs.xmrs](delphin.mrs.xmrs)


# Classes and Functions

<a name="convert" href="delphin.mrs#convert">#</a>
delphin.mrs.**convert**(_txt, src_fmt, tgt_fmt, single=True, kwargs_)
  
Convert a textual representation of \*MRS from one the src_fmt
representation to the tgt_fmt representation. By default, only
read and convert a single \*MRS object (e.g. for `mrx` this
starts at <mrs> and not <mrs-list>), but changing the `mode`
argument to `corpus` (alternatively: `list`) reads and converts
multiple \*MRSs.  


**Args**

* `txt` - A string of semantic data.  
* `src_fmt` - The original representation format of txt.  
* `tgt_fmt` - The representation format to convert to.  
* `single` - If True, assume txt represents a single \*MRS, otherwise
  read it as a corpus (or list) of \*MRSs.  
* `kwargs` - Any other keyword arguments to pass to the serializer
  of the target format. See Notes.  

**Returns**

A string in the target format.  


**Notes**

src_fmt and tgt_fmt may be one of the following:  

| format    | description                  |
| --------- | ---------------------------- |
| simplemrs | The popular SimpleMRS format |
| mrx       | The XML format of MRS        |
| dmrx      | The XML format of DMRS       |  

Additional keyword arguments for the serializer may include:  

| option       | description                         |
| ------------ | ----------------------------------- |
| pretty_print | print with newlines and indentation |
| color        | print with syntax highlighting      |  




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

