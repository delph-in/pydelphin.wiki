> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ [interfaces](delphin.interfaces#1) ▸ **ace**
  
An interface for the ACE parser/generator.  

Classes exist for managing interactive communication with an open ACE
process, such as AceParser for parsing sentences, and AceGenerator for
realizing sentences from Xmrs objects. In addition, there are
functions that can be used for one-off jobs, where the ACE process is
killed after the data are processed. The parse() and
parse_from_iterable() functions open and close an AceParser instance,
while generate() and generate_from_iterable() open and close an
AceGenerator instance.  

Requires: ACE (http://sweaglesw.org/linguistics/ace/)  




# Classes and Functions

## AceProcess

<a name="AceProcess-init" href="delphin.interfaces.ace#AceProcess-init">#</a>
delphin.interfaces.ace.**AceProcess**(_grm, cmdargs=None, executable=None, env=None, tsdbinfo=True, kwargs_)
  
The base class for interfacing ACE.  

This manages most subprocess communication with ACE, but does not
interpret the response returned via AceProcess.receive().
Subclasses override receive() to interpret the task-specific
response formats.  




**Methods**

<a name="AceProcess-send" href="delphin.interfaces.ace#AceProcess-send">#</a>
AceProcess.**send**(_datum_)
  
Send *datum* (e.g. a sentence or MRS) to ACE.  




--

<a name="AceProcess-receive" href="delphin.interfaces.ace#AceProcess-receive">#</a>
AceProcess.**receive**()
  
Return the stdout response from ACE.  


**Warning**

Reading beyond the last line of stdout from ACE can cause
the process to hang while it waits for the next line.  




--

<a name="AceProcess-interact" href="delphin.interfaces.ace#AceProcess-interact">#</a>
AceProcess.**interact**(_datum_)
  
Send *datum* to ACE and return the response.  




--

<a name="AceProcess-close" href="delphin.interfaces.ace#AceProcess-close">#</a>
AceProcess.**close**()
  
Close the ACE process.  




--


## AceParser

<a name="AceParser-init" href="delphin.interfaces.ace#AceParser-init">#</a>
delphin.interfaces.ace.**AceParser**(_grm, cmdargs=None, executable=None, env=None, tsdbinfo=True, kwargs_)
  
A class for managing parse requests with ACE.  




**Methods**

<a name="AceParser-send" href="delphin.interfaces.ace#AceParser-send">#</a>
AceParser.**send**(_datum_)
  
Send *datum* (e.g. a sentence or MRS) to ACE.  




--

<a name="AceParser-interact" href="delphin.interfaces.ace#AceParser-interact">#</a>
AceParser.**interact**(_datum_)
  
Send *datum* to ACE and return the response.  




--

<a name="AceParser-close" href="delphin.interfaces.ace#AceParser-close">#</a>
AceParser.**close**()
  
Close the ACE process.  




--

<a name="AceParser-receive" href="delphin.interfaces.ace#AceParser-receive">#</a>
AceParser.**receive**()
  
Return the stdout response from ACE.  


**Warning**

Reading beyond the last line of stdout from ACE can cause
the process to hang while it waits for the next line.  




--


## AceGenerator

<a name="AceGenerator-init" href="delphin.interfaces.ace#AceGenerator-init">#</a>
delphin.interfaces.ace.**AceGenerator**(_grm, cmdargs=None, executable=None, env=None, tsdbinfo=True, kwargs_)
  
A class for managing realization requests with ACE.  




**Methods**

<a name="AceGenerator-send" href="delphin.interfaces.ace#AceGenerator-send">#</a>
AceGenerator.**send**(_datum_)
  
Send *datum* (e.g. a sentence or MRS) to ACE.  




--

<a name="AceGenerator-interact" href="delphin.interfaces.ace#AceGenerator-interact">#</a>
AceGenerator.**interact**(_datum_)
  
Send *datum* to ACE and return the response.  




--

<a name="AceGenerator-close" href="delphin.interfaces.ace#AceGenerator-close">#</a>
AceGenerator.**close**()
  
Close the ACE process.  




--

<a name="AceGenerator-receive" href="delphin.interfaces.ace#AceGenerator-receive">#</a>
AceGenerator.**receive**()
  
Return the stdout response from ACE.  


**Warning**

Reading beyond the last line of stdout from ACE can cause
the process to hang while it waits for the next line.  




--


<a name="compile" href="delphin.interfaces.ace#compile">#</a>
delphin.interfaces.ace.**compile**(_cfg_path, out_path, log=None_)
  
Use ACE to compile a grammar.  


**Args**

* `cfg_path` - the path to the ACE config file  
* `out_path` - the path where the compiled grammar will be written  
* `log` - if given, the path where ACE's stdout and stderr compile
  messages will be written  


<a name="parse_from_iterable" href="delphin.interfaces.ace#parse_from_iterable">#</a>
delphin.interfaces.ace.**parse_from_iterable**(_grm, data, kwargs_)
  
Parse each sentence in *data* with ACE using *grm*.  


**Args**

* `grm` - the path to the grammar image  
* `data` (iterable) - the sentences to parse  
* `kwargs` - additional keyword arguments to pass to the AceParser  


<a name="parse" href="delphin.interfaces.ace#parse">#</a>
delphin.interfaces.ace.**parse**(_grm, datum, kwargs_)
  
Parse *datum* with ACE using *grm*.  


**Args**

* `grm` - the path to the grammar image  
* `datum` - the sentence to parse  
* `kwargs` - additional keyword arguments to pass to the AceParser  


<a name="generate_from_iterable" href="delphin.interfaces.ace#generate_from_iterable">#</a>
delphin.interfaces.ace.**generate_from_iterable**(_grm, data, kwargs_)
  
Generate from each Xmrs in *data* with ACE using *grm*.  


**Args**

* `grm` - the path to the grammar image  
* `data` (iterable) - the Xmrs objects to generate from  
* `kwargs` - additional keyword arguments to pass to the
  AceGenerator  


<a name="generate" href="delphin.interfaces.ace#generate">#</a>
delphin.interfaces.ace.**generate**(_grm, datum, kwargs_)
  
Generate from the Xmrs *datum* with ACE using *grm*.  


**Args**

* `grm` - the path to the grammar image  
* `datum` - the Xmrs object to generate from  
* `kwargs` - additional keyword arguments to pass to the
  AceGenerator  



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

