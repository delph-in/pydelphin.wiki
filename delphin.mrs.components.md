> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin#1) ▸ [mrs](delphin.mrs#1) ▸ **components**
  
Classes and functions for working with the components of *MRS objects.  



## Predicates, Predications, and Arguments

## Pred

<a name="Pred-init" href="delphin.mrs.components#Pred-init">#</a>
delphin.mrs.components.**Pred**(_type, lemma, pos, sense, string_)
  
A semantic predicate.  

**Abstract** predicates don't begin with an underscore, and they
generally are defined as types in a grammar. **Surface**
predicates always begin with an underscore (ignoring possible
quotes), and are often defined as strings in a lexicon.  

In pyDelphin, Preds are equivalent if they have the same lemma,
pos, and sense, and are both abstract or both surface preds.
Other factors are ignored for comparison, such as their being
string-, grammar-, or real-preds, whether they are quoted or not,
whether they end with `_rel` or not, or differences in
capitalization.  


**Args**

* `type` - the type of predicate; valid values are
  Pred.GRAMMARPRED, Pred.REALPRED, and Pred.STRINGPRED,
  although in practice Preds are instantiated via
  classmethods that select the type  
* `lemma` - the lemma of the predicate  
* `pos` - the part-of-speech; a single, lowercase character  
* `sense` - the (often omitted) sense of the predicate  

**Returns**

a Pred object  


**Example**

Preds are compared using their string representations.
Surrounding quotes (double or single) are ignored, and
capitalization doesn't matter. In addition, preds may be
compared directly to their string representations:  

```python
>>> p1 = Pred.stringpred('_dog_n_1_rel')
>>> p2 = Pred.realpred(lemma='dog', pos='n', sense='1')
>>> p3 = Pred.grammarpred('dog_n_1_rel')
>>> p1 == p2
True
>>> p1 == '_dog_n_1_rel'
True
>>> p1 == p3
False
```  




**Methods**

<a name="Pred-stringpred" href="delphin.mrs.components#Pred-stringpred">#</a>
Pred.**stringpred**()
  
Return a Pred from its quoted string representation.  




--

<a name="Pred-grammarpred" href="delphin.mrs.components#Pred-grammarpred">#</a>
Pred.**grammarpred**()
  
Return a Pred from its symbol string.  




--

<a name="Pred-string_or_grammar_pred" href="delphin.mrs.components#Pred-string_or_grammar_pred">#</a>
Pred.**string_or_grammar_pred**(_predstr_)
  
Return a Pred from either its string or grammar symbol.  




--

<a name="Pred-realpred" href="delphin.mrs.components#Pred-realpred">#</a>
Pred.**realpred**(_pos, sense=None_)
  
Return a Pred from its components.  




--

<a name="Pred-short_form" href="delphin.mrs.components#Pred-short_form">#</a>
Pred.**short_form**()
  
Return the pred string without quotes or a _rel suffix.  


**Example**

```python
>>> p = Pred.stringpred('"_cat_n_1_rel"')
>>> p.short_form()
'_cat_n_1'
```  




--

<a name="Pred-is_quantifier" href="delphin.mrs.components#Pred-is_quantifier">#</a>
Pred.**is_quantifier**()
  
Return `True` if the predicate has a quantifier part-of-speech.  




--


<a name="split_pred_string" href="delphin.mrs.components#split_pred_string">#</a>
delphin.mrs.components.**split_pred_string**(_predstr_)
  
Extract the components from a pred string and log errors for any
malformedness.  


**Args**

* `predstr` - a predicate string  

**Examples**

```python
>>> Pred.split_pred_string('_dog_n_1_rel')
('dog', 'n', '1', 'rel')
>>> Pred.split_pred_string('quant_rel')
('quant', None, None, 'rel')
```  



<a name="is_valid_pred_string" href="delphin.mrs.components#is_valid_pred_string">#</a>
delphin.mrs.components.**is_valid_pred_string**(_predstr_)
  
Return `True` if the given predicate string represents a valid
Pred, `False` otherwise.  



<a name="normalize_pred_string" href="delphin.mrs.components#normalize_pred_string">#</a>
delphin.mrs.components.**normalize_pred_string**(_predstr_)
  
Make pred strings more consistent by removing quotes and using
the _rel suffix.  



-----
## ElementaryPredication

<a name="ElementaryPredication-init" href="delphin.mrs.components#ElementaryPredication-init">#</a>
delphin.mrs.components.**ElementaryPredication**(_nodeid, pred, label, args=None, lnk=None, surface=None, base=None_)
  
An elementary predication (EP) combines a predicate with various
structural semantic properties.  

EPs must have the `nodeid`, `pred`, and `label`, arguments,
while the others are optional. MRS does not use nodeids, so it's
fine to use `None`. Whenever an EP is used in an Xmrs, it gets
assigned a nodeid. Generally EPs will have an ARG0 on their `args`
dictionary to indicate their intrinisic variable, but it is not
required.  


**Args**

* `nodeid` - an int nodeid  
* `pred` - The Pred of the EP  
* `label` - label handle  
* `args` - a mapping of role-argument names to values  
* `lnk` - Lnk object associated with the pred  
* `surface` - surface string  
* `base` - base form  



**Methods**

<a name="ElementaryPredication-is_quantifier" href="delphin.mrs.components#ElementaryPredication-is_quantifier">#</a>
ElementaryPredication.**is_quantifier**()
  
Return `True` if the EP is a quantifier predication.  




--


<a name="elementarypredications" href="delphin.mrs.components#elementarypredications">#</a>
delphin.mrs.components.**elementarypredications**(_xmrs_)
  
Return the list of [ElementaryPredication] objects in *xmrs*.  



<a name="elementarypredication" href="delphin.mrs.components#elementarypredication">#</a>
delphin.mrs.components.**elementarypredication**(_xmrs, nodeid_)
  
Retrieve the EP with the given nodeid, or raises KeyError if no
EP matches.  


**Args**

* `nodeid` - The nodeid of the EP to return.  

**Returns**

An ElementaryPredication.  



-----
## Node

<a name="Node-init" href="delphin.mrs.components#Node-init">#</a>
delphin.mrs.components.**Node**(_nodeid, pred, sortinfo=None, lnk=None, surface=None, base=None, carg=None_)
  
A very simple predication for DMRSs. Nodes don't have arguments
or labels like [ElementaryPredication] objects, but they do have
a property for CARGs and contain their variable sort and
properties in sortinfo.  


**Args**

* `nodeid` - node identifier  
* `pred` - node's Pred  
* `sortinfo` - node properties (with cvarsort)  
* `lnk` - Lnk object associated with the pred  
* `surface` - surface string  
* `base` - base form  
* `carg` - constant argument string  



**Methods**

<a name="Node-is_quantifier" href="delphin.mrs.components#Node-is_quantifier">#</a>
Node.**is_quantifier**()
  
Return `True` if the Node's [Pred] appears to be a quantifier.  




--


<a name="nodes" href="delphin.mrs.components#nodes">#</a>
delphin.mrs.components.**nodes**(_xmrs_)
  
Return the list of Nodes for *xmrs*.  



## Link

<a name="Link-init" href="delphin.mrs.components#Link-init">#</a>
delphin.mrs.components.**Link**(_start, end, rargname, post_)
  
DMRS-style dependency link.  

Links are a way of representing arguments without variables. A
Link encodes a start and end node, the argument name, and label
information (e.g. label equality, qeq, etc).  




<a name="links" href="delphin.mrs.components#links">#</a>
delphin.mrs.components.**links**(_xmrs_)
  
Return the list of [Links] for the *xmrs*.  




## Variables and Constraints

<a name="sort_vid_split" href="delphin.mrs.components#sort_vid_split">#</a>
delphin.mrs.components.**sort_vid_split**(_vs_)
  
Split a valid variable string into the variable sort and id.  



<a name="var_sort" href="delphin.mrs.components#var_sort">#</a>
delphin.mrs.components.**var_sort**(_v_)
  
Return the sort of a valid variable string.  



<a name="var_id" href="delphin.mrs.components#var_id">#</a>
delphin.mrs.components.**var_id**(_v_)
  
Return the integer id of a valid variable string.  



## HandleConstraint

<a name="HandleConstraint-init" href="delphin.mrs.components#HandleConstraint-init">#</a>
delphin.mrs.components.**HandleConstraint**(_hi, relation, lo_)
  
A relation between two handles.  




**Methods**

<a name="HandleConstraint-qeq" href="delphin.mrs.components#HandleConstraint-qeq">#</a>
HandleConstraint.**qeq**(_lo_)
  

--


<a name="hcons" href="delphin.mrs.components#hcons">#</a>
delphin.mrs.components.**hcons**(_xmrs_)
  
Return the list of all [HandleConstraints] in *xmrs*.  



## IndividualConstraint

<a name="IndividualConstraint-init" href="delphin.mrs.components#IndividualConstraint-init">#</a>
delphin.mrs.components.**IndividualConstraint**(_left, relation, right_)
  
IndividualConstraint(left, relation, right)  




<a name="icons" href="delphin.mrs.components#icons">#</a>
delphin.mrs.components.**icons**(_xmrs_)
  
Return the list of all [IndividualConstraints] in *xmrs*.  




## Characterization

## Lnk

<a name="Lnk-init" href="delphin.mrs.components#Lnk-init">#</a>
delphin.mrs.components.**Lnk**(_type, data_)
  
Lnk objects link predicates to the surface form in one of several
ways, the most common of which being the character span of the
original string.  


**Args**

* `data` - the Lnk specifiers, whose quality depends on *type*  
* `type` - the way the Lnk relates the semantics to the surface form  

**Note**

Valid *types* and their associated *data* shown in the table
below.  

| type      | data                | example   |
| --------- | ------------------- | --------- |
| charspan  | surface string span | (0, 5)    |
| chartspan | chart vertex span   | (0, 5)    |
| tokens    | token identifiers   | (0, 1, 2) |
| edge      | edge identifier     | 1         |  


**Example**

Lnk objects should be created using the classmethods:  

```python
>>> Lnk.charspan(0,5)
'<0:5>'
>>> Lnk.chartspan(0,5)
'<0#5>'
>>> Lnk.tokens([0,1,2])
'<0 1 2>'
>>> Lnk.edge(1)
'<@1>'
```  




**Methods**

<a name="Lnk-charspan" href="delphin.mrs.components#Lnk-charspan">#</a>
Lnk.**charspan**(_end_)
  
Create a Lnk object for a character span.  


**Args**

* `start` - the initial character position (cfrom)  
* `end` - the final character position (cto)  



--

<a name="Lnk-chartspan" href="delphin.mrs.components#Lnk-chartspan">#</a>
Lnk.**chartspan**(_end_)
  
Create a Lnk object for a chart span.  


**Args**

* `start` - the initial chart vertex  
* `end` - the final chart vertex  



--

<a name="Lnk-tokens" href="delphin.mrs.components#Lnk-tokens">#</a>
Lnk.**tokens**()
  
Create a Lnk object for a token range.  


**Args**

* `tokens` - a list of token identifiers  



--

<a name="Lnk-edge" href="delphin.mrs.components#Lnk-edge">#</a>
Lnk.**edge**()
  
Create a Lnk object for an edge (used internally in generation).  


**Args**

* `edge` - an edge identifier  



--



## Other Classes and Functions

[Pred]: delphin.mrs.components#Pred
[ElementaryPredication]: delphin.mrs.components#ElementaryPredication
[EP]: delphin.mrs.components#ElementaryPredication
[EPs]: delphin.mrs.components#ElementaryPredication
[Node]: delphin.mrs.components#Node
[Link]: delphin.mrs.components#Link
[HandleConstraint]: delphin.mrs.components#HandleConstraint
[HCONS]: delphin.mrs.components#HandleConstraint
[IndividualConstraint]: delphin.mrs.components#IndividualConstraint
[ICONS]: delphin.mrs.components#HandleConstraint
[Lnk]: delphin.mrs.components#Lnk

