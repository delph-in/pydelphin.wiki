Minimal Recursion Semantics of all flavors are stored internally as a common `Xmrs` object. Constructors such as `Mrs()` and `Dmrs()` are used to create an `Xmrs` object from structures common to the respective representation.

module function | purpose
--------------- | -------
[`Mrs()`](#mrs) | Create an `Xmrs` object using MRS structures
[`Dmrs()`](#dmrs) | Create an `Xmrs` object using DMRS structures

class | purpose
----- | -------
[`Xmrs`](#xmrs) | The unified *MRS representation for MRS, RMRS, and DMRS
[`Node`](#node) |
[`ElementaryPredication`](#elementarypredication) |
[`Argument`](#argument) |
[`Link`](#link) |
[`Pred`](#pred) |
[`HandleConstraint`](#handleconstraint) |
[`MrsVariable`](#mrsvariable) |
[`Lnk`](#lnk) | Align semantic structures to surface form or parse structures

# Module Functions

## <a name="mrs"/> `Mrs(ltop, index, rels, hcons, icons, lnk, surface, identifier)`

Create an `Xmrs` object using MRS structures.

All parameters are optional. Giving no parameters results in an empty `Xmrs` object that can be programmatically populated.

parameter | type | expected
--------- | ---- | --------
ltop | [`MrsVariable`](#mrsvariable) | top handle (label of head EP)
index | [`MrsVariable`](#mrsvariable) | semantic index (characteristic variable of head EP)
rels | [ [`ElementaryPredication`](#elementarypredication) ] | list of EPs
hcons | [ [`HandleConstraint`](#handleconstraint) ] | list of handle constraints
icons | n/a | currently not used (planned feature)
lnk | [`Lnk`](#lnk) | [`Lnk`](#lnk) object for the whole sentence
surface | `string` | surface string
identifier | `string` | discourse-utterance id

## <a name="dmrs"/> `Dmrs(nodes, links, lnk, surface, identifier)`

Create an `Xmrs` object using DMRS structures.

All parameters are optional. Giving no parameters results in an empty `Xmrs` object that can be programmatically populated.

parameter | type | expected
--------- | ---- | --------
nodes | [ [`Node`](#node) ] | list of nodes
links | [ [`Link`](#link) ] | list of links
lnk | [`Lnk`](#lnk) | [`Lnk`](#lnk) object for the whole sentence
surface | `string` | surface string
identifier | `string` | discourse-utterance id

# Classes

## <a name="xmrs"/> `Xmrs`

properties | purpose
---------- | -------
`nodeids` | the list of nodeids
`anchors` | the list of anchors (just nodeids as a `MrsVariable`(#mrsvariable))
`variables` | the list of variables used
`cvs` | the list of characteristic variables
`labels` | the list of labels
`lnk` | the `Lnk`(#lnk) object for the whole sentence
`hook` | the `Hook`(#hook) object that contains the `ltop` and `index`
`ltop` | the global top handle
`index` | the characteristic variable of the semantic head
`nodes` | the list of nodes
`eps` | the list of EPs
`rels` | the list of EPs (just a synonym for `eps`)
`args` | the list of arguments
`links` | the list of links
`hcons` | the list of handle constraints

methods | purpose
------- | -------
`get_node(nodeid)` | return the node given by `nodeid`
`get_ep(nodeid)` | return the EP given by `nodeid`
`get_pred(nodeid)` | return the predicate given by `nodeid`
`get_args(nodeid)` | return the list of arguments given by their `nodeid`
`get_argmap(nodeid)` | return a mapping of argname to arguments with the given `nodeid`
`get_link(nodeid)` | return the list of links starting from the given `nodeid`
`get_cv(nodeid)` | return the characteristic variable of the node given by `nodeid`
`get_label(nodeid)` | return the label of the node given by `nodeid`
`get_hcons(var)` | return the handle constraints where `var` is the `hi` handle

## <a name="node"/> `Node`

properties | purpose
---------- | -------
`nodeid` |
`pred` |
`sortinfo` |
`lnk` |
`surface` |
`base` |
`carg` |

methods | purpose
------- | -------
`get_property(propname)` |

## <a name="elementarypredication"/> `ElementaryPredication`

properties | purpose
---------- | -------
`anchor` |
`pred` |
`lnk` |
`label` |
`cv` |
`properties` |
`args` |
`surface` |
`base` |

methods | purpose
------- | -------
`get_property(propname)` |
`get_arg(argname)` |

## <a name="argument"/> `Argument`

properties | purpose
---------- | -------
`anchor` |
`argname` |
`value` |

## <a name="link"/> `Link`

properties | purpose
---------- | -------
`start` |
`end` |
`argname` |
`post` |

## <a name="pred"/> `Pred`

properties | purpose
---------- | -------
`type` |
`lemma` |
`pos` |
`sense` |
`string` |

## <a name="handleconstraint"/> `HandleConstraint`

properties | purpose
---------- | -------
`hi` |
`relation` |
`lo` |

## <a name="mrsvariable"/> `MrsVariable`

properties | purpose
---------- | -------
`vid` |
`sort` |

## <a name="lnk"/> `Lnk`

properties | purpose
---------- | -------
`type` |
`data` |