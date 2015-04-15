
> [[Home]] ▸ [[API Reference]] ▸ [[Mrs]] ▸ **Xmrs**

`delphin.mrs.xmrs`


## Classes

### Xmrs

xmrs.**Xmrs**(_graph=None_, _hook=None_, _lnk=None_, _surface=None_, _idenfitier=None_)

Instantiate a new [Xmrs](#xmrs) object for the [XmrsDiGraph](#xmrsdigraph)
_graph_. Its [Hook](Mrs-Xmrs#Xmrs_hook) is set to _hook_, its
[Lnk](Mrs-Xmrs#Xmrs_lnk) to _lnk_, its [surface](Mrs-Xmrs#Xmrs_surface) to
_surface, and [identifier](Mrs-Xmrs#Xmrs_identifier) to _identifier_.

##### Members and Properties

<a name="Xmrs_hook" href="Mrs-Xmrs#Xmrs_hook">#</a>
xmrs.Xmrs.**hook**

<a name="Xmrs_lnk" href="Mrs-Xmrs#Xmrs_lnk">#</a>
xmrs.Xmrs.**lnk**

<a name="Xmrs_surface" href="Mrs-Xmrs#Xmrs_surface">#</a>
xmrs.Xmrs.**surface**

<a name="Xmrs_identifier" href="Mrs-Xmrs#Xmrs_identifier">#</a>
xmrs.Xmrs.**identifier**

<a name="Xmrs_nodeids" href="Mrs-Xmrs#Xmrs_nodeids">#</a>
xmrs.Xmrs.**nodeids**

<a name="Xmrs_variables" href="Mrs-Xmrs#Xmrs_variables">#</a>
xmrs.Xmrs.**variables**

<a name="Xmrs_top" href="Mrs-Xmrs#Xmrs_top">#</a>
xmrs.Xmrs.**top**

...

##### Behavior

* Comparisons
* Hashing
* String representations

##### Methods

<a name="Xmrs_get_nodeid" href="Mrs-Xmrs#Xmrs_get_nodeid">#</a>
xmrs.Xmrs.**get_nodeid**(_iv_, _quantifier=False_)

<a name="Xmrs_get_pred" href="Mrs-Xmrs#Xmrs_get_pred">#</a>
xmrs.Xmrs.**get_pred**(_nodeid_)

<a name="Xmrs_get_ep" href="Mrs-Xmrs#Xmrs_get_ep">#</a>
xmrs.Xmrs.**get_ep**(_nodeid_)

<a name="Xmrs_get_node" href="Mrs-Xmrs#Xmrs_get_node">#</a>
xmrs.Xmrs.**get_node**(_nodeid_)

<a name="Xmrs_get_arg" href="Mrs-Xmrs#Xmrs_get_arg">#</a>
xmrs.Xmrs.**get_arg**(_nodeid_, _rargname_)

<a name="Xmrs_labelset" href="Mrs-Xmrs#Xmrs_labelset">#</a>
xmrs.Xmrs.**labelset**(_label_)

<a name="Xmrs_in_labelset" href="Mrs-Xmrs#Xmrs_in_labelset">#</a>
xmrs.Xmrs.**in_labelset**(_nodeids_, _label=None_)

<a name="Xmrs_labelset_head" href="Mrs-Xmrs#Xmrs_labelset_head">#</a>
xmrs.Xmrs.**labelset_head**(_label_, _single=True_)

...


### XmrsDiGraph

xmrs.**XmrsDiGraph**(_data=None_, _name=''_, _\*\*attr_)

##### Members and Properties
##### Methods

## Functions

<a name="Mrs" href="Mrs-Xmrs#Mrs">#</a>
xmrs.**Mrs**(_hook=None_, _rels=None_, _hcons=None_, _icons=None_, _lnk=None_, _surface=None_, _identifier=None_)

<a name="Rmrs" href="Mrs-Xmrs#Rmrs">#</a>
xmrs.**Rmrs**(_hook=None_, _eps=None_, _args=None_, _hcons=None_, _icons=None_, _lnk=None_, _surface=None_, _identifier=None_)

<a name="Dmrs" href="Mrs-Xmrs#Dmrs">#</a>
xmrs.**Dmrs**(_nodes=None_, _links=None_, _lnk=None_, _surface=None_, _identifier=None_)

<a name="build_graph" href="Mrs-Xmrs#build_graph">#</a>
xmrs.**build_graph**(_hook_, _eps_, _hcons_, _icons_)
