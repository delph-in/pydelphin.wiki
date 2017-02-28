> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [mrs](delphin.mrs) ▸ **xmrs**


Classes and functions for general *MRS processing.



# Classes and Functions

## Xmrs

<a name="Xmrs" href="#Xmrs">`#`</a>
delphin.mrs.xmrs.**Xmrs**(_top=None, index=None, xarg=None, eps=None, hcons=None, icons=None, vars=None, lnk=None, surface=None, identifier=None_)


Xmrs is a common class for Mrs, Rmrs, and Dmrs objects.

Args:
* top - the TOP (or maybe LTOP) variable
* index - the INDEX variable
* xarg - the XARG variable
* eps - an iterable of EPs (see above)
* hcons - an iterable of HCONS (see above)
* icons - an iterable of ICONS (see above)
* vars - a mapping of variable to a list of property-value pairs
* lnk - the Lnk object associating the Xmrs to the surface form
* surface - the surface string
* identifier - a discourse-utterance id

Xmrs can be instantiated directly, but it may be more
convenient to use the `Mrs()`, `Rmrs()`, or `Dmrs()`
constructor functions.

Variables are simply strings, but must be of the proper form
in order to be recognized as variables and not constants. The
form is basically a sequence of non-integers followed by a
sequence of integers, but see `delphin.mrs.components.var_re`
for the regular expression used to determine a match.

The *eps* argument is an iterable of tuples representing
ElementaryPredications. These can be objects of the
ElementaryPredication class itself, or an equivalent tuple.
The same goes for *hcons* and *icons* with the
HandleConstraint and IndividualConstraint classes,
respectively.

Attributes:
* top - the top (i.e. LTOP) handle
* index - the semantic index
* xarg - the external argument
* lnk - [Lnk] object associating the [Xmrs] to the surface form
* surface - the surface string
* identifier - a discourse-utterance ID (often unset)


Methods:

* <a name="Xmrs-from_xmrs" href="#Xmrs-from_xmrs">`#`</a>
  Xmrs.**from_xmrs**()
  
  Facilitate conversion among subclasses.
  
  
* <a name="Xmrs-add_eps" href="#Xmrs-add_eps">`#`</a>
  Xmrs.**add_eps**(_eps_)
  
  Incorporate the list of [EPs] given by *eps*.
  
  
* <a name="Xmrs-add_hcons" href="#Xmrs-add_hcons">`#`</a>
  Xmrs.**add_hcons**(_hcons_)
  
  Incorporate the list of [HandleConstraints] given by *hcons*.
  
  
* <a name="Xmrs-add_icons" href="#Xmrs-add_icons">`#`</a>
  Xmrs.**add_icons**(_icons_)
  
  Incorporate the [IndividualConstraints] given by *icons*.
  
  
* <a name="Xmrs-nodeid" href="#Xmrs-nodeid">`#`</a>
  Xmrs.**nodeid**(_iv, quantifier=False_)
  
  Return the nodeid of the predication selected by *iv*.
  
  Args:
  * iv - the intrinsic variable of the predication to select
  * quantifier - if `True`, treat *iv* as a bound variable and
    find its quantifier; otherwise the non-quantifier will
    be returned
  
  
* <a name="Xmrs-nodeids" href="#Xmrs-nodeids">`#`</a>
  Xmrs.**nodeids**(_ivs=None, quantifier=None_)
  
  Return the list of nodeids given by *ivs*, or all nodeids.
  
  Args:
  * ivs - the intrinsic variables of the predications to select;
    if `None`, return all nodeids (but see *quantifier*)
  * quantifier - if `True`, only return nodeids of quantifiers;
    if `False`, only return non-quantifiers; if `None` (the
    default), return both
  
  
* <a name="Xmrs-ep" href="#Xmrs-ep">`#`</a>
  Xmrs.**ep**(_nodeid_)
  
  Return the [ElementaryPredication] with the given *nodeid*.
  
  
* <a name="Xmrs-eps" href="#Xmrs-eps">`#`</a>
  Xmrs.**eps**(_nodeids=None_)
  
  Return the [EPs] with the given *nodeid*, or all [EPs].
  
  Args:
  * nodeids - an iterable of nodeids of [EPs] to return; if
    `None`, return all [EPs]
  
  
* <a name="Xmrs-hcon" href="#Xmrs-hcon">`#`</a>
  Xmrs.**hcon**(_hi_)
  
  Return the [HandleConstraint] with high variable *hi*.
  
  
* <a name="Xmrs-hcons" href="#Xmrs-hcons">`#`</a>
  Xmrs.**hcons**()
  
  Return the [ICONS] with left variable *left*, or all [ICONS].
  
  Args:
  * left - the left variable of the [ICONS] to return; if `None`,
    return all [ICONS]
  
  
* <a name="Xmrs-icons" href="#Xmrs-icons">`#`</a>
  Xmrs.**icons**(_left=None_)
  
  Return the list of all variables.
  
  
* <a name="Xmrs-variables" href="#Xmrs-variables">`#`</a>
  Xmrs.**variables**()
  
  Return a dictionary of variable properties for *var_or_nodeid*.
  
  Args:
  * var_or_nodeid - if a variable, return the properties
    associated with the variable; if a nodeid, return the
    properties associated with the intrinsic variable of the
    predication given by the nodeid
  
  
* <a name="Xmrs-properties" href="#Xmrs-properties">`#`</a>
  Xmrs.**properties**(_var_or_nodeid, as_list=False_)
  
  Return the [Pred] object for the predications given by *nodeid*.
  
  
* <a name="Xmrs-pred" href="#Xmrs-pred">`#`</a>
  Xmrs.**pred**(_nodeid_)
  
  Return the [Pred] objects for *nodeids*, or all [Preds].
  
  Args:
  * nodeids - an iterable of nodeids of predications to return
    [Preds] from; if `None`, return all [Preds]
  
  
* <a name="Xmrs-preds" href="#Xmrs-preds">`#`</a>
  Xmrs.**preds**(_nodeids=None_)
  
  Return the [Pred] objects for *nodeids*, or all [Preds].
  
  Args:
  * nodeids - an iterable of nodeids of predications to return
    [Preds] from; if `None`, return all [Preds]
  
  
* <a name="Xmrs-label" href="#Xmrs-label">`#`</a>
  Xmrs.**label**(_nodeid_)
  
  Return the label of the predication given by *nodeid*
  
  
* <a name="Xmrs-labels" href="#Xmrs-labels">`#`</a>
  Xmrs.**labels**(_nodeids=None_)
  
  Return the list of labels for *nodeids*, or all labels.
  
  Args:
  * nodeids - an iterable of nodeids for predications to get
    labels from; if `None`, return labels for all
    predications
  
  Note:
  
  This returns the label of each predication, even if it's
  shared by another predication. Thus,
  `zip(nodeids, xmrs.labels(nodeids))` will pair nodeids with
  their labels.
  
  Returns:
  
  A list of labels
  
  
* <a name="Xmrs-args" href="#Xmrs-args">`#`</a>
  Xmrs.**args**(_nodeid_)
  
  Return the arguments for the predication given by *nodeid*.
  
  All arguments (including intrinsic and constant arguments) are
  included. DMRS-style undirected links are not considered
  arguments. If only arguments that target other predications are
  desired, see [Xmrs.outgoing_args].
  
  Args:
  * nodeid - the nodeid of the EP that is the arguments' source
  
  Returns:
  
  A dictionary mapping {nodeid: {rargname: value}}
  
  
* <a name="Xmrs-outgoing_args" href="#Xmrs-outgoing_args">`#`</a>
  Xmrs.**outgoing_args**(_nodeid_)
  
  Return the arguments going from *nodeid* to other predications.
  
  Valid arguments include regular variable arguments and scopal
  (label-selecting or HCONS) arguments. DMRS-style undirected
  links, intrinsic arguments, and constant arguments are not
  included.
  
  Args:
  * nodeid - the nodeid of the EP that is the arguments' source
  
  Returns:
  
  A dictionary mapping {nodeid: {rargname: value}}
  
  
* <a name="Xmrs-incoming_args" href="#Xmrs-incoming_args">`#`</a>
  Xmrs.**incoming_args**(_nodeid_)
  
  Return the arguments that target *nodeid*.
  
  Valid arguments include regular variable arguments and scopal
  (label-selecting or HCONS) arguments. DMRS-style undirected
  links and intrinsic arguments are not included.
  
  Args:
  * nodeid - the nodeid of the EP that is the arguments' target
  
  Returns:
  
  A dictionary mapping {source_nodeid: {rargname: value}}
  
  
* <a name="Xmrs-labelset" href="#Xmrs-labelset">`#`</a>
  Xmrs.**labelset**(_label_)
  
  Return the set of nodeids for predications that share *label*.
  
  Args:
  * label - the label that returned nodeids share.
  
  Returns:
  
  A set of nodeids, which may be an empty set.
  
  
* <a name="Xmrs-labelset_heads" href="#Xmrs-labelset_heads">`#`</a>
  Xmrs.**labelset_heads**(_label_)
  
  Return the heads of the labelset selected by *label*.
  
  Args:
  * label - the label from which to find head nodes/EPs.
  
  Returns:
  
  An iterable of nodeids.
  
  
* <a name="Xmrs-subgraph" href="#Xmrs-subgraph">`#`</a>
  Xmrs.**subgraph**(_nodeids_)
  
  Return an [Xmrs] object with only the specified *nodeids*.
  
  Necessary variables and arguments are also included in order to
  connect any nodes that are connected in the original Xmrs.
  
  Args:
  * nodeids - the nodeids of the nodes/EPs to include in the
    subgraph.
  
  Returns:
  
  An [Xmrs] object.
  
  
* <a name="Xmrs-is_connected" href="#Xmrs-is_connected">`#`</a>
  Xmrs.**is_connected**()
  
  Return `True` if the [Xmrs] represents a connected graph.
  
  Subgraphs can be connected through things like arguments,
  QEQs, and label equalities.
  
  
* <a name="Xmrs-is_well_formed" href="#Xmrs-is_well_formed">`#`</a>
  Xmrs.**is_well_formed**()
  
  Return `True` if the [Xmrs] is well-formed, `False` otherwise.
  
  See [Xmrs.validate]
  
  
* <a name="Xmrs-validate" href="#Xmrs-validate">`#`</a>
  Xmrs.**validate**()
  
  Check that the Xmrs is well-formed.
  
  The [Xmrs] is analyzed and a list of problems is compiled. If
  any problems exist, an [XmrsError] is raised with the list
  joined as the error message. A well-formed [Xmrs] has the
  following properties:
  
  * All predications have an intrinsic variable
  * Every intrinsic variable belongs one predication and maybe
    one quantifier
  * Every predication has no more than one quantifier
  * All predications have a label
  * The graph of predications form a net (i.e. are connected).
    Connectivity can be established with variable arguments,
    QEQs, or label-equality.
  * The lo-handle for each QEQ must exist as the label of a
    predication
  
  

## Mrs

<a name="Mrs" href="#Mrs">`#`</a>
delphin.mrs.xmrs.**Mrs**(_top=None, index=None, xarg=None, rels=None, hcons=None, icons=None, lnk=None, surface=None, identifier=None, vars=None_)


Construct an [Xmrs] using MRS components.

Formally, Minimal Recursion Semantics (MRS) have a top handle, a
bag of Elementary Predications, and a bag of Handle Constraints.
All arguments, including intrinsic arguments and constant
arguments, are expected to be contained by the EPs.

Args:
* top - the TOP (or LTOP) variable
* index - the INDEX variable
* xarg - the XARG variable
* rels - an iterable of [ElementaryPredications]
* hcons - an iterable of [HandleConstraints]
* icons - an iterable of [IndividualConstraints]
* lnk - the Lnk object associating the MRS to the surface form
* surface - the surface string
* identifier - a discourse-utterance id
* vars - a mapping of variables to a list of (property, value) pairs

Returns:

An Xmrs object

Example:

```python
>>> m = Mrs(
>>>     top='h0',
>>>     index='e2',
>>>     rels=[ElementaryPredication(
>>>         Pred.stringpred('_rain_v_1_rel'),
>>>         label='h1',
>>>         args={'ARG0': 'e2'},
>>>         vars={'e2': {'SF': 'prop-or-ques', 'TENSE': 'present'}}
>>>     )],
>>>     hcons=[HandleConstraint('h0', 'qeq', 'h1')]
>>> )
```


Methods:

* <a name="Mrs-from_xmrs" href="#Mrs-from_xmrs">`#`</a>
  Mrs.**from_xmrs**()
  
  Facilitate conversion among subclasses.
  
  
* <a name="Mrs-add_eps" href="#Mrs-add_eps">`#`</a>
  Mrs.**add_eps**(_eps_)
  
  Incorporate the list of [EPs] given by *eps*.
  
  
* <a name="Mrs-add_hcons" href="#Mrs-add_hcons">`#`</a>
  Mrs.**add_hcons**(_hcons_)
  
  Incorporate the list of [HandleConstraints] given by *hcons*.
  
  
* <a name="Mrs-add_icons" href="#Mrs-add_icons">`#`</a>
  Mrs.**add_icons**(_icons_)
  
  Incorporate the [IndividualConstraints] given by *icons*.
  
  
* <a name="Mrs-nodeid" href="#Mrs-nodeid">`#`</a>
  Mrs.**nodeid**(_iv, quantifier=False_)
  
  Return the nodeid of the predication selected by *iv*.
  
  Args:
  * iv - the intrinsic variable of the predication to select
  * quantifier - if `True`, treat *iv* as a bound variable and
    find its quantifier; otherwise the non-quantifier will
    be returned
  
  
* <a name="Mrs-nodeids" href="#Mrs-nodeids">`#`</a>
  Mrs.**nodeids**(_ivs=None, quantifier=None_)
  
  Return the list of nodeids given by *ivs*, or all nodeids.
  
  Args:
  * ivs - the intrinsic variables of the predications to select;
    if `None`, return all nodeids (but see *quantifier*)
  * quantifier - if `True`, only return nodeids of quantifiers;
    if `False`, only return non-quantifiers; if `None` (the
    default), return both
  
  
* <a name="Mrs-ep" href="#Mrs-ep">`#`</a>
  Mrs.**ep**(_nodeid_)
  
  Return the [ElementaryPredication] with the given *nodeid*.
  
  
* <a name="Mrs-eps" href="#Mrs-eps">`#`</a>
  Mrs.**eps**(_nodeids=None_)
  
  Return the [EPs] with the given *nodeid*, or all [EPs].
  
  Args:
  * nodeids - an iterable of nodeids of [EPs] to return; if
    `None`, return all [EPs]
  
  
* <a name="Mrs-hcon" href="#Mrs-hcon">`#`</a>
  Mrs.**hcon**(_hi_)
  
  Return the [HandleConstraint] with high variable *hi*.
  
  
* <a name="Mrs-hcons" href="#Mrs-hcons">`#`</a>
  Mrs.**hcons**()
  
  Return the [ICONS] with left variable *left*, or all [ICONS].
  
  Args:
  * left - the left variable of the [ICONS] to return; if `None`,
    return all [ICONS]
  
  
* <a name="Mrs-icons" href="#Mrs-icons">`#`</a>
  Mrs.**icons**(_left=None_)
  
  Return the list of all variables.
  
  
* <a name="Mrs-variables" href="#Mrs-variables">`#`</a>
  Mrs.**variables**()
  
  Return a dictionary of variable properties for *var_or_nodeid*.
  
  Args:
  * var_or_nodeid - if a variable, return the properties
    associated with the variable; if a nodeid, return the
    properties associated with the intrinsic variable of the
    predication given by the nodeid
  
  
* <a name="Mrs-properties" href="#Mrs-properties">`#`</a>
  Mrs.**properties**(_var_or_nodeid, as_list=False_)
  
  Return the [Pred] object for the predications given by *nodeid*.
  
  
* <a name="Mrs-pred" href="#Mrs-pred">`#`</a>
  Mrs.**pred**(_nodeid_)
  
  Return the [Pred] objects for *nodeids*, or all [Preds].
  
  Args:
  * nodeids - an iterable of nodeids of predications to return
    [Preds] from; if `None`, return all [Preds]
  
  
* <a name="Mrs-preds" href="#Mrs-preds">`#`</a>
  Mrs.**preds**(_nodeids=None_)
  
  Return the [Pred] objects for *nodeids*, or all [Preds].
  
  Args:
  * nodeids - an iterable of nodeids of predications to return
    [Preds] from; if `None`, return all [Preds]
  
  
* <a name="Mrs-label" href="#Mrs-label">`#`</a>
  Mrs.**label**(_nodeid_)
  
  Return the label of the predication given by *nodeid*
  
  
* <a name="Mrs-labels" href="#Mrs-labels">`#`</a>
  Mrs.**labels**(_nodeids=None_)
  
  Return the list of labels for *nodeids*, or all labels.
  
  Args:
  * nodeids - an iterable of nodeids for predications to get
    labels from; if `None`, return labels for all
    predications
  
  Note:
  
  This returns the label of each predication, even if it's
  shared by another predication. Thus,
  `zip(nodeids, xmrs.labels(nodeids))` will pair nodeids with
  their labels.
  
  Returns:
  
  A list of labels
  
  
* <a name="Mrs-args" href="#Mrs-args">`#`</a>
  Mrs.**args**(_nodeid_)
  
  Return the arguments for the predication given by *nodeid*.
  
  All arguments (including intrinsic and constant arguments) are
  included. DMRS-style undirected links are not considered
  arguments. If only arguments that target other predications are
  desired, see [Xmrs.outgoing_args].
  
  Args:
  * nodeid - the nodeid of the EP that is the arguments' source
  
  Returns:
  
  A dictionary mapping {nodeid: {rargname: value}}
  
  
* <a name="Mrs-outgoing_args" href="#Mrs-outgoing_args">`#`</a>
  Mrs.**outgoing_args**(_nodeid_)
  
  Return the arguments going from *nodeid* to other predications.
  
  Valid arguments include regular variable arguments and scopal
  (label-selecting or HCONS) arguments. DMRS-style undirected
  links, intrinsic arguments, and constant arguments are not
  included.
  
  Args:
  * nodeid - the nodeid of the EP that is the arguments' source
  
  Returns:
  
  A dictionary mapping {nodeid: {rargname: value}}
  
  
* <a name="Mrs-incoming_args" href="#Mrs-incoming_args">`#`</a>
  Mrs.**incoming_args**(_nodeid_)
  
  Return the arguments that target *nodeid*.
  
  Valid arguments include regular variable arguments and scopal
  (label-selecting or HCONS) arguments. DMRS-style undirected
  links and intrinsic arguments are not included.
  
  Args:
  * nodeid - the nodeid of the EP that is the arguments' target
  
  Returns:
  
  A dictionary mapping {source_nodeid: {rargname: value}}
  
  
* <a name="Mrs-labelset" href="#Mrs-labelset">`#`</a>
  Mrs.**labelset**(_label_)
  
  Return the set of nodeids for predications that share *label*.
  
  Args:
  * label - the label that returned nodeids share.
  
  Returns:
  
  A set of nodeids, which may be an empty set.
  
  
* <a name="Mrs-labelset_heads" href="#Mrs-labelset_heads">`#`</a>
  Mrs.**labelset_heads**(_label_)
  
  Return the heads of the labelset selected by *label*.
  
  Args:
  * label - the label from which to find head nodes/EPs.
  
  Returns:
  
  An iterable of nodeids.
  
  
* <a name="Mrs-subgraph" href="#Mrs-subgraph">`#`</a>
  Mrs.**subgraph**(_nodeids_)
  
  Return an [Xmrs] object with only the specified *nodeids*.
  
  Necessary variables and arguments are also included in order to
  connect any nodes that are connected in the original Xmrs.
  
  Args:
  * nodeids - the nodeids of the nodes/EPs to include in the
    subgraph.
  
  Returns:
  
  An [Xmrs] object.
  
  
* <a name="Mrs-is_connected" href="#Mrs-is_connected">`#`</a>
  Mrs.**is_connected**()
  
  Return `True` if the [Xmrs] represents a connected graph.
  
  Subgraphs can be connected through things like arguments,
  QEQs, and label equalities.
  
  
* <a name="Mrs-is_well_formed" href="#Mrs-is_well_formed">`#`</a>
  Mrs.**is_well_formed**()
  
  Return `True` if the [Xmrs] is well-formed, `False` otherwise.
  
  See [Xmrs.validate]
  
  
* <a name="Mrs-validate" href="#Mrs-validate">`#`</a>
  Mrs.**validate**()
  
  Check that the Xmrs is well-formed.
  
  The [Xmrs] is analyzed and a list of problems is compiled. If
  any problems exist, an [XmrsError] is raised with the list
  joined as the error message. A well-formed [Xmrs] has the
  following properties:
  
  * All predications have an intrinsic variable
  * Every intrinsic variable belongs one predication and maybe
    one quantifier
  * Every predication has no more than one quantifier
  * All predications have a label
  * The graph of predications form a net (i.e. are connected).
    Connectivity can be established with variable arguments,
    QEQs, or label-equality.
  * The lo-handle for each QEQ must exist as the label of a
    predication
  
  
* <a name="Mrs-to_dict" href="#Mrs-to_dict">`#`</a>
  Mrs.**to_dict**(_short_pred=True, properties=True_)
  
  Encode the Mrs as a dictionary suitable for JSON serialization.
  
  
* <a name="Mrs-from_dict" href="#Mrs-from_dict">`#`</a>
  Mrs.**from_dict**()
  
  Decode a dictionary, as from Mrs.to_dict(), into a Mrs object.
  
  

## Dmrs

<a name="Dmrs" href="#Dmrs">`#`</a>
delphin.mrs.xmrs.**Dmrs**(_nodes=None, links=None, lnk=None, surface=None, identifier=None, kwargs_)


Construct an [Xmrs] using DMRS components.

Dependency Minimal Recursion Semantics (DMRS) have a list of [Node]
objects and a list of [Link] objects. There are no variables or
handles, so these will need to be created in order to make an [Xmrs]
object. A [Link] from the nodeid 0 (which does not have its own
[Node]) links from [TOP].

Args:
* nodes - an iterable of [Node] objects
* links - an iterable of [Link] objects
* lnk - the Lnk object associating the MRS to the surface form
* surface - the surface string
* identifier - a discourse-utterance id

Returns:

An [Xmrs] object

Example:

```python
>>> rain = Node(10000, Pred.stringpred('_rain_v_1_rel'),
>>>             sortinfo={'cvarsort': 'e'})
>>> ltop_link = Link(0, 10000, post='H')
>>> d = Dmrs([rain], [ltop_link])
```


Methods:

* <a name="Dmrs-from_xmrs" href="#Dmrs-from_xmrs">`#`</a>
  Dmrs.**from_xmrs**()
  
  Facilitate conversion among subclasses.
  
  
* <a name="Dmrs-add_eps" href="#Dmrs-add_eps">`#`</a>
  Dmrs.**add_eps**(_eps_)
  
  Incorporate the list of [EPs] given by *eps*.
  
  
* <a name="Dmrs-add_hcons" href="#Dmrs-add_hcons">`#`</a>
  Dmrs.**add_hcons**(_hcons_)
  
  Incorporate the list of [HandleConstraints] given by *hcons*.
  
  
* <a name="Dmrs-add_icons" href="#Dmrs-add_icons">`#`</a>
  Dmrs.**add_icons**(_icons_)
  
  Incorporate the [IndividualConstraints] given by *icons*.
  
  
* <a name="Dmrs-nodeid" href="#Dmrs-nodeid">`#`</a>
  Dmrs.**nodeid**(_iv, quantifier=False_)
  
  Return the nodeid of the predication selected by *iv*.
  
  Args:
  * iv - the intrinsic variable of the predication to select
  * quantifier - if `True`, treat *iv* as a bound variable and
    find its quantifier; otherwise the non-quantifier will
    be returned
  
  
* <a name="Dmrs-nodeids" href="#Dmrs-nodeids">`#`</a>
  Dmrs.**nodeids**(_ivs=None, quantifier=None_)
  
  Return the list of nodeids given by *ivs*, or all nodeids.
  
  Args:
  * ivs - the intrinsic variables of the predications to select;
    if `None`, return all nodeids (but see *quantifier*)
  * quantifier - if `True`, only return nodeids of quantifiers;
    if `False`, only return non-quantifiers; if `None` (the
    default), return both
  
  
* <a name="Dmrs-ep" href="#Dmrs-ep">`#`</a>
  Dmrs.**ep**(_nodeid_)
  
  Return the [ElementaryPredication] with the given *nodeid*.
  
  
* <a name="Dmrs-eps" href="#Dmrs-eps">`#`</a>
  Dmrs.**eps**(_nodeids=None_)
  
  Return the [EPs] with the given *nodeid*, or all [EPs].
  
  Args:
  * nodeids - an iterable of nodeids of [EPs] to return; if
    `None`, return all [EPs]
  
  
* <a name="Dmrs-hcon" href="#Dmrs-hcon">`#`</a>
  Dmrs.**hcon**(_hi_)
  
  Return the [HandleConstraint] with high variable *hi*.
  
  
* <a name="Dmrs-hcons" href="#Dmrs-hcons">`#`</a>
  Dmrs.**hcons**()
  
  Return the [ICONS] with left variable *left*, or all [ICONS].
  
  Args:
  * left - the left variable of the [ICONS] to return; if `None`,
    return all [ICONS]
  
  
* <a name="Dmrs-icons" href="#Dmrs-icons">`#`</a>
  Dmrs.**icons**(_left=None_)
  
  Return the list of all variables.
  
  
* <a name="Dmrs-variables" href="#Dmrs-variables">`#`</a>
  Dmrs.**variables**()
  
  Return a dictionary of variable properties for *var_or_nodeid*.
  
  Args:
  * var_or_nodeid - if a variable, return the properties
    associated with the variable; if a nodeid, return the
    properties associated with the intrinsic variable of the
    predication given by the nodeid
  
  
* <a name="Dmrs-properties" href="#Dmrs-properties">`#`</a>
  Dmrs.**properties**(_var_or_nodeid, as_list=False_)
  
  Return the [Pred] object for the predications given by *nodeid*.
  
  
* <a name="Dmrs-pred" href="#Dmrs-pred">`#`</a>
  Dmrs.**pred**(_nodeid_)
  
  Return the [Pred] objects for *nodeids*, or all [Preds].
  
  Args:
  * nodeids - an iterable of nodeids of predications to return
    [Preds] from; if `None`, return all [Preds]
  
  
* <a name="Dmrs-preds" href="#Dmrs-preds">`#`</a>
  Dmrs.**preds**(_nodeids=None_)
  
  Return the [Pred] objects for *nodeids*, or all [Preds].
  
  Args:
  * nodeids - an iterable of nodeids of predications to return
    [Preds] from; if `None`, return all [Preds]
  
  
* <a name="Dmrs-label" href="#Dmrs-label">`#`</a>
  Dmrs.**label**(_nodeid_)
  
  Return the label of the predication given by *nodeid*
  
  
* <a name="Dmrs-labels" href="#Dmrs-labels">`#`</a>
  Dmrs.**labels**(_nodeids=None_)
  
  Return the list of labels for *nodeids*, or all labels.
  
  Args:
  * nodeids - an iterable of nodeids for predications to get
    labels from; if `None`, return labels for all
    predications
  
  Note:
  
  This returns the label of each predication, even if it's
  shared by another predication. Thus,
  `zip(nodeids, xmrs.labels(nodeids))` will pair nodeids with
  their labels.
  
  Returns:
  
  A list of labels
  
  
* <a name="Dmrs-args" href="#Dmrs-args">`#`</a>
  Dmrs.**args**(_nodeid_)
  
  Return the arguments for the predication given by *nodeid*.
  
  All arguments (including intrinsic and constant arguments) are
  included. DMRS-style undirected links are not considered
  arguments. If only arguments that target other predications are
  desired, see [Xmrs.outgoing_args].
  
  Args:
  * nodeid - the nodeid of the EP that is the arguments' source
  
  Returns:
  
  A dictionary mapping {nodeid: {rargname: value}}
  
  
* <a name="Dmrs-outgoing_args" href="#Dmrs-outgoing_args">`#`</a>
  Dmrs.**outgoing_args**(_nodeid_)
  
  Return the arguments going from *nodeid* to other predications.
  
  Valid arguments include regular variable arguments and scopal
  (label-selecting or HCONS) arguments. DMRS-style undirected
  links, intrinsic arguments, and constant arguments are not
  included.
  
  Args:
  * nodeid - the nodeid of the EP that is the arguments' source
  
  Returns:
  
  A dictionary mapping {nodeid: {rargname: value}}
  
  
* <a name="Dmrs-incoming_args" href="#Dmrs-incoming_args">`#`</a>
  Dmrs.**incoming_args**(_nodeid_)
  
  Return the arguments that target *nodeid*.
  
  Valid arguments include regular variable arguments and scopal
  (label-selecting or HCONS) arguments. DMRS-style undirected
  links and intrinsic arguments are not included.
  
  Args:
  * nodeid - the nodeid of the EP that is the arguments' target
  
  Returns:
  
  A dictionary mapping {source_nodeid: {rargname: value}}
  
  
* <a name="Dmrs-labelset" href="#Dmrs-labelset">`#`</a>
  Dmrs.**labelset**(_label_)
  
  Return the set of nodeids for predications that share *label*.
  
  Args:
  * label - the label that returned nodeids share.
  
  Returns:
  
  A set of nodeids, which may be an empty set.
  
  
* <a name="Dmrs-labelset_heads" href="#Dmrs-labelset_heads">`#`</a>
  Dmrs.**labelset_heads**(_label_)
  
  Return the heads of the labelset selected by *label*.
  
  Args:
  * label - the label from which to find head nodes/EPs.
  
  Returns:
  
  An iterable of nodeids.
  
  
* <a name="Dmrs-subgraph" href="#Dmrs-subgraph">`#`</a>
  Dmrs.**subgraph**(_nodeids_)
  
  Return an [Xmrs] object with only the specified *nodeids*.
  
  Necessary variables and arguments are also included in order to
  connect any nodes that are connected in the original Xmrs.
  
  Args:
  * nodeids - the nodeids of the nodes/EPs to include in the
    subgraph.
  
  Returns:
  
  An [Xmrs] object.
  
  
* <a name="Dmrs-is_connected" href="#Dmrs-is_connected">`#`</a>
  Dmrs.**is_connected**()
  
  Return `True` if the [Xmrs] represents a connected graph.
  
  Subgraphs can be connected through things like arguments,
  QEQs, and label equalities.
  
  
* <a name="Dmrs-is_well_formed" href="#Dmrs-is_well_formed">`#`</a>
  Dmrs.**is_well_formed**()
  
  Return `True` if the [Xmrs] is well-formed, `False` otherwise.
  
  See [Xmrs.validate]
  
  
* <a name="Dmrs-validate" href="#Dmrs-validate">`#`</a>
  Dmrs.**validate**()
  
  Check that the Xmrs is well-formed.
  
  The [Xmrs] is analyzed and a list of problems is compiled. If
  any problems exist, an [XmrsError] is raised with the list
  joined as the error message. A well-formed [Xmrs] has the
  following properties:
  
  * All predications have an intrinsic variable
  * Every intrinsic variable belongs one predication and maybe
    one quantifier
  * Every predication has no more than one quantifier
  * All predications have a label
  * The graph of predications form a net (i.e. are connected).
    Connectivity can be established with variable arguments,
    QEQs, or label-equality.
  * The lo-handle for each QEQ must exist as the label of a
    predication
  
  
* <a name="Dmrs-to_dict" href="#Dmrs-to_dict">`#`</a>
  Dmrs.**to_dict**(_short_pred=True, properties=True_)
  
  Encode the Dmrs as a dictionary suitable for JSON serialization.
  
  
* <a name="Dmrs-from_dict" href="#Dmrs-from_dict">`#`</a>
  Dmrs.**from_dict**()
  
  Decode a dictionary, as from Dmrs.to_dict(), into a Dmrs object.
  
  
* <a name="Dmrs-to_triples" href="#Dmrs-to_triples">`#`</a>
  Dmrs.**to_triples**(_short_pred=True, properties=True_)
  
  Encode the Dmrs as triples suitable for PENMAN serialization.
  
  
* <a name="Dmrs-from_triples" href="#Dmrs-from_triples">`#`</a>
  Dmrs.**from_triples**()
  
  Decode triples, as from Dmrs.to_triples(), into a Dmrs object.
  
  

<a name="Rmrs" href="#Rmrs">`#`</a>
delphin.mrs.xmrs.**Rmrs**(_top=None, index=None, xarg=None, eps=None, args=None, hcons=None, icons=None, lnk=None, surface=None, identifier=None, vars=None_)


Construct an [Xmrs] from RMRS components.

Robust Minimal Recursion Semantics (RMRS) are like MRS, but all
predications have a nodeid ("anchor"), and arguments are not
contained by the source predications, but instead reference the
nodeid of their predication.

Args:
* top - the TOP (or maybe LTOP) variable
* index - the INDEX variable
* xarg - the XARG variable
* eps - an iterable of [EPs]
* args - a nested mapping of {nodeid: {rargname: value}}
* hcons - an iterable of [HandleConstraint] objects
* icons - an iterable of [IndividualConstraint] objects
* lnk - the [Lnk] object associating the MRS to the surface form
* surface - the surface string
* identifier - a discourse-utterance id
* vars - a mapping of variables to a list of (property, value) pairs

Returns:

An [Xmrs] object

Example:

```python
>>> m = Rmrs(
>>>     top='h0',
>>>     index='e2',
>>>     eps=[ElementaryPredication(
>>>         10000,
>>>         Pred.stringpred('_rain_v_1_rel'),
>>>         'h1'
>>>     )],
>>>     args={10000: {'ARG0': 'e2'}},
>>>     hcons=[HandleConstraint('h0', 'qeq', 'h1'),
>>>     vars={'e2': {'SF': 'prop-or-ques', 'TENSE': 'present'}}
>>> )
```



