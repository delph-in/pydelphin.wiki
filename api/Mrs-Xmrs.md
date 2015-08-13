
> [[Home]] ▸ [[API Reference]] ▸ [[Mrs]] ▸ **Xmrs**

`delphin.mrs.xmrs`


## Classes

### Xmrs

xmrs.**Xmrs**(_top=None_, _index=None_, _xarg=None_,
              _eps=None_, _hcons=None_, _icons=None_, _vars=None_,
              _lnk=None_, _surface=None_, _identifier=None_)

Instantiate a new [Xmrs](#xmrs). While this class can be instantiated
directly, it is mostly for internal use and users should construct Xmrs
objects by [deserialization](Mrs-Serialization) or one of the helper
functions ([Mrs()](#Mrs) or [Dmrs()](#Dmrs). Xmrs
objects do not need to be well-formed \*MRSs, but this condition can
be tested with [Xmrs.is_well_formed()](#Xmrs_is_well_formed).

The _top_, _index_, and _xarg_ arguments are variables and are directly
assigned to [Xmrs.top](#Xmrs_top), [Xmrs.index](#Xmrs_index), and
[Xmrs.xarg](#Xmrs_xarg), respectively. The _lnk_ argument is a [Lnk][]
object, and is directly assigned to the [Xmrs.Lnk](#Xmrs_lnk) member.
The _surface_ and _identifier_ arguments are assigned to
[Xmrs.surface](#Xmrs_surface) and [Xmrs.identifier](#Xmrs_identifier),
respectively.

The _eps_ argument is a list of predications. Each predication is a
tuple of 4 or more fields. The minimum tuple is `(nodeid, pred, label,
args)`, where `nodeid` is a unique identifying integer for each
predication, `pred` is its predicate (a [Pred][] object), label is a
variable, and args is a dictionary mapping role-argument names to
argument values (variables or constants). An example of a predication
is:

```python
(10000, Pred.stringpred('_dog_n_1_rel'), 'h3', {'ARG0': 'x4'})
```

A full predication tuple (equivalent to an [ElementaryPredication][]
object) has 7 fields: `(nodeid, pred, label, args, lnk, surface,
base)`, but the final 3 are optional for Xmrs.

The _hcons_ and _icons_ arguments are similar. Both are a list of
triples of the form `(left, relation, right)`. Both `left` and
`right` are variables, while `relation` is the constraint between
the variables. For _hcons_, the variables (typically called `hi`
and `lo`, repsectively) are handles (e.g. `'h1'`), and the relation
is most  likely `'qeq'`. For _icons_, the variables are individuals
(e.g. `'x4'` or `'e2'`).

The _vars_ argument is a dictionary mapping a variable to a
dictionary of properties. For example:

```python
{'x4': {'PERS': '3', 'NUM': 'sg', ...},
 'e2': {'SF': 'prop-or-ques', ...},
 ...}
```



> NOTE: Except for the _lnk_ argument and the `pred` and `lnk` fields
> of the _eps_ list, Xmrs only requires basic datatypes for
> instantiation, as long as they meet some requirements (described
> above), but generally the classes in
> [delphin.mrs.components](Mrs-Components)
> are compatible. However, Xmrs objects are not guaranteed to return
> these component classes when querying the structure, but the return
> values of Xmrs can be easily converted to the component classes.
> See [below](#interacting-with-component-classes) for more
> information.


##### Members and Properties

<a name="Xmrs_top" href="Mrs-Xmrs#Xmrs_top">#</a>
xmrs.Xmrs.**top**

The top handle for the Xmrs.

<a name="Xmrs_ltop" href="Mrs-Xmrs#Xmrs_ltop">#</a>
xmrs.Xmrs.**ltop**

Currently, Xmrs.ltop is just bound to Xmrs.top for convenience.

<a name="Xmrs_index" href="Mrs-Xmrs#Xmrs_index">#</a>
xmrs.Xmrs.**index**

The semantic index variable.

<a name="Xmrs_xarg" href="Mrs-Xmrs#Xmrs_xarg">#</a>
xmrs.Xmrs.**xarg**

The external argument variable.

<a name="Xmrs_lnk" href="Mrs-Xmrs#Xmrs_lnk">#</a>
xmrs.Xmrs.**lnk**

The [Lnk][] object that ties a predication or Xmrs to a surface string
or parse structure. This is sometimes called the "characterization" of
a predication, as it is most often used to encode character offsets
into the source string.

<a name="Xmrs_surface" href="Mrs-Xmrs#Xmrs_surface">#</a>
xmrs.Xmrs.**surface**

The surface string. (only occasionally used)

<a name="Xmrs_identifier" href="Mrs-Xmrs#Xmrs_identifier">#</a>
xmrs.Xmrs.**identifier**

A discourse-utterance identifier. (rarely used)

##### Behavior

* Comparisons
* Hashing
* String representations

##### Methods

<a name="Xmrs_add_eps" href="Mrs-Xmrs#Xmrs_add_eps">#</a>
xmrs.Xmrs.**add_eps**(_eps_)

Incorporate predications from the iterable _eps_ into the Xmrs.

<a name="Xmrs_add_hcons" href="Mrs-Xmrs#Xmrs_add_hcons">#</a>
xmrs.Xmrs.**add_hcons**(_hcons_)

Incorporate handle constraints from the iterable _hcons_ into the Xmrs.

<a name="Xmrs_add_icons" href="Mrs-Xmrs#Xmrs_add_icons">#</a>
xmrs.Xmrs.**add_icons**(_icons_)

Incorporate individual constraints from the iterable _icons_ into the
Xmrs.

<a name="Xmrs_ep" href="Mrs-Xmrs#Xmrs_ep">#</a>
xmrs.Xmrs.**ep**(_nodeid_)

Return the EP tuple with the given _nodeid_.

```python
>>> ep = (10000, Pred.stringpred('_rain_v_1_rel'), 'h1', {'ARG0': 'e2'})
>>> x = Xmrs(eps=[ep])
>>> x.ep(10000)
(10000, Pred.stringpred('_rain_v_1_rel'), 'h1', {'ARG0': 'e2'})
```


<a name="Xmrs_eps" href="Mrs-Xmrs#Xmrs_eps">#</a>
xmrs.Xmrs.**eps**(_nodeids=None_)

Return the list of EP tuples with the given _nodeids_. If _nodeids_ is
`None`, return all.

```python
>>> ep1 = (10000, Pred.stringpred('_udef_q_rel'), 'h3', {'ARG0': 'x4': 'RSTR': 'h5', 'BODY': 'h7'})
>>> ep2 = (10001, Pred.stringpred('_rain_n_1_rel'), 'h6', {'ARG0': 'x4'})
>>> ep3 = (10002, Pred.stringpred('_fall_v_1_rel'), 'h1', {'ARG0': 'e2', 'ARG1': 'x4'})
>>> x = Xmrs(eps=[ep1, ep2, ep3], hcons=[('h5', 'qeq', 'h6')])
>>> x.eps()
[(10000, Pred.stringpred('_udef_q_rel'), 'h3', {'ARG0': 'x4': 'RSTR': 'h5', 'BODY': 'h7'}),
 (10001, Pred.stringpred('_rain_n_1_rel'), 'h6', {'ARG0': 'x4'}),
 (10002, Pred.stringpred('_fall_v_1_rel'), 'h1', {'ARG0': 'e2', 'ARG1': 'x4'})]
```


<a name="Xmrs_hcon" href="Mrs-Xmrs#Xmrs_hcon">#</a>
xmrs.Xmrs.**hcon**(_hi_)

Return the single HCONS triple given by its _hi_ variable.


<a name="Xmrs_hcons" href="Mrs-Xmrs#Xmrs_hcons">#</a>
xmrs.Xmrs.**hcons**()

Return the list of HCONS triples.


<a name="Xmrs_icons" href="Mrs-Xmrs#Xmrs_icons">#</a>
xmrs.Xmrs.**icons**(_left=None_)

Return the list of ICONS triples with the given _left_ variable.
If _left_ is `None`, return all ICONS triples.


<a name="Xmrs_variables" href="Mrs-Xmrs#Xmrs_variables">#</a>
xmrs.Xmrs.**variables**()

Return the list of variables in the Xmrs.


-----

<a name="Xmrs_properties" href="Mrs-Xmrs#Xmrs_properties">#</a>
xmrs.Xmrs.**properties**(_var_or_nodeid_)

Return the variable property dictionary for _var_or_nodeid_. If
_var_or_nodeid_ is a variable, return that variable's property
dictionary. If _var_or_nodeid_ is a nodeid, return the property
dictionary for the intrinsic variable of the EP with the nodeid.

```python
>>> ep = (10000, Pred.stringpred('_rain_v_1_rel'), 'h1', {'ARG0': 'e2'})
>>> x = Xmrs(eps=[ep], vars={'e2': {'SF': 'prop-or-ques', 'TENSE': 'past'}})
>>> x.properties('e2')
{'SF': 'prop-or-ques', 'TENSE': 'past'}
>>> x.properties(10000)
{'SF': 'prop-or-ques', 'TENSE': 'past'}
```


<a name="Xmrs_pred" href="Mrs-Xmrs#Xmrs_pred">#</a>
xmrs.Xmrs.**pred**(_nodeid_)

Return the [Pred][] for the EP with the given _nodeid_.


<a name="Xmrs_preds" href="Mrs-Xmrs#Xmrs_preds">#</a>
xmrs.Xmrs.**preds**(_nodeids=None_)

Return the list of [Pred][]s for EPs with the given _nodeids_. If
_nodeids_ is `None`, return all [Pred][]s.


<a name="Xmrs_label" href="Mrs-Xmrs#Xmrs_label">#</a>
xmrs.Xmrs.**label**(_nodeid_)

Return the label variable of the EP with the given _nodeid_.


<a name="Xmrs_labels" href="Mrs-Xmrs#Xmrs_labels">#</a>
xmrs.Xmrs.**labels**(_nodeids=None_)

Return the list of label variables for the EPs with the given
_nodeids_. If _nodeids_ is `None`, return all label variables.


<a name="Xmrs_args" href="Mrs-Xmrs#Xmrs_args">#</a>
xmrs.Xmrs.**args**(_nodeid_)

Return the argument dictionary for the EP with the given _nodeid_.

```python
>>> ep = (10000, Pred.stringpred('_rain_v_1_rel'), 'h1', {'ARG0': 'e2'})
>>> x = Xmrs(eps=[ep])
>>> x.args(10000)['ARG0']
'e2'
```


<a name="Xmrs_outgoing_args" href="Mrs-Xmrs#Xmrs_outgoing_args">#</a>
xmrs.Xmrs.**outgoing_args**(_nodeid_)


<a name="Xmrs_incoming_args" href="Mrs-Xmrs#Xmrs_incoming_args">#</a>
xmrs.Xmrs.**incoming_args**(_nodeid_)


<a name="Xmrs_labelset" href="Mrs-Xmrs#Xmrs_labelset">#</a>
xmrs.Xmrs.**labelset**(_label_)


<a name="Xmrs_labelset_heads" href="Mrs-Xmrs#Xmrs_labelset_heads">#</a>
xmrs.Xmrs.**labelset_heads**(_label_)


<a name="Xmrs_is_connected" href="Mrs-Xmrs#Xmrs_is_connected">#</a>
xmrs.Xmrs.**is_connected**()


<a name="Xmrs_is_well_formed" href="Mrs-Xmrs#Xmrs_is_well_formed">#</a>
xmrs.Xmrs.**is_well_formed**()


<a name="Xmrs_subgraph" href="Mrs-Xmrs#Xmrs_subgraph">#</a>
xmrs.Xmrs.**subgraph**(_nodeids_)



#### Interacting with component classes

For performance reasons, the data structures inside Xmrs objects are
mostly vanilla Python objects, but these are not the most
user-friendly. However, they can easily be converted to their
equivalent [component classes](Mrs-Components) according to this
table:

Xmrs member | Corresponding Component Class
----------- | -----------------------------
Xmrs.ep()   | [ElementaryPredication][]
Xmrs.hcon() | [HandleConstraint][]
Xmrs.icon() | [IndividualConstraint][]

Python can unpack iterables into argument lists with a star (`*`)
operator (see here:
<https://docs.python.org/3/tutorial/controlflow.html#tut-unpacking-arguments>).
This is very useful for converting Xmrs structures. For example, we can
convert individual members like this:

```python
from delphin.mrs.xmrs import Xmrs
from delphin.mrs.components import (
    ElementaryPredication, HandleConstraint, IndividualConstraint
)
x = Xmrs(...)  # create an Xmrs object somehow
ep = ElementaryPredication(*x.ep(10000))
hc = HandleConstraint(*x.hcon('h0'))
# icons are many-to-many, so we can't just select one by its left variable
ic = IndividualConstraint(x.icons('x4')[0])
```

Using Python's
[itertools.starmap()](https://docs.python.org/3/library/itertools.html#itertools.starmap)
function, we can do the same thing for the lists of structures:

```python
from itertools import starmap
eplist = list(starmap(ElementaryPredication, x.eps()))
hclist = list(starmap(HandleConstraint, x.hcons()))
iclist = list(starmap(IndividualConstraint, x.icons()))
```

## Functions

<a name="Mrs" href="Mrs-Xmrs#Mrs">#</a>
xmrs.**Mrs**(_top=None_, _index=None_, _xarg=None_,
             _rels=None_, _hcons=None_, _icons=None_,
             _lnk=None_, _surface=None_, _identifier=None_)


<a name="Dmrs" href="Mrs-Xmrs#Dmrs">#</a>
xmrs.**Dmrs**(_nodes=None_, _links=None_,
              _lnk=None_, _surface=None_, _identifier=None_)


[Pred]: Mrs-Components#Pred
[ElementaryPredication]: Mrs-Components#ElementaryPredication
[HandleConstraint]: Mrs-Components#HandleConstraint
[IndividualConstraint]: Mrs-Components#IndividualConstraint
[Lnk]: Mrs-Components#Lnk
