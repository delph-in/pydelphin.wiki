> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [mrs](delphin.mrs) ▸ **path**
  
Classes and functions for path exploration on semantic graphs.  




## Classes and Functions

#### XmrsPathError

<a name="XmrsPathError-init" href="#XmrsPathError-init">`#`</a>
delphin.mrs.path.**XmrsPathError**(_args, kwargs_)
  
Raised when there is an error processing *MRS objects.  




--
#### XmrsPathNode

<a name="XmrsPathNode-init" href="#XmrsPathNode-init">`#`</a>
delphin.mrs.path.**XmrsPathNode**(_nodeid, pred, context=None, links=None_)
  

**Methods**

* <a name="XmrsPathNode-update" href="#XmrsPathNode-update">`#`</a>
  XmrsPathNode.**update**(_other_)
    
* <a name="XmrsPathNode-depth" href="#XmrsPathNode-depth">`#`</a>
  XmrsPathNode.**depth**()
    
* <a name="XmrsPathNode-order" href="#XmrsPathNode-order">`#`</a>
  XmrsPathNode.**order**()
    

--
<a name="axis_sort" href="#axis_sort">`#`</a>
delphin.mrs.path.**axis_sort**(_axis_)
  
<a name="step_sort" href="#step_sort">`#`</a>
delphin.mrs.path.**step_sort**(_step_)
  
<a name="walk" href="#walk">`#`</a>
delphin.mrs.path.**walk**(_xmrs, start=0, method='headed', sort_key=step_sort_)
  
<a name="link_is_directed" href="#link_is_directed">`#`</a>
delphin.mrs.path.**link_is_directed**(_link_)
  
<a name="headed" href="#headed">`#`</a>
delphin.mrs.path.**headed**(_axis_)
  
<a name="get_nodeids" href="#get_nodeids">`#`</a>
delphin.mrs.path.**get_nodeids**(_node_)
  
<a name="get_preds" href="#get_preds">`#`</a>
delphin.mrs.path.**get_preds**(_node_)
  
<a name="copy" href="#copy">`#`</a>
delphin.mrs.path.**copy**(_node, depth=-1, flags=255_)
  
<a name="follow" href="#follow">`#`</a>
delphin.mrs.path.**follow**(_obj, axes_)
  
<a name="merge" href="#merge">`#`</a>
delphin.mrs.path.**merge**(_base, obj, location=None_)
  
merge is like XmrsPathNode.update() except it raises errors on
unequal non-None values.  



<a name="format" href="#format">`#`</a>
delphin.mrs.path.**format**(_node, sort_key=axis_sort, depth=-1, flags=190_)
  
<a name="find_paths" href="#find_paths">`#`</a>
delphin.mrs.path.**find_paths**(_xmrs, nodeids=None, method='top-down', flags=190, max_distance=-1, subpath_select=list_)
  
<a name="explore" href="#explore">`#`</a>
delphin.mrs.path.**explore**(_xmrs, nodeids=None, method='top-down', flags=190, max_distance=-1, subpath_select=list_)
  
<a name="read_path" href="#read_path">`#`</a>
delphin.mrs.path.**read_path**(_path_string_)
  
<a name="find_node" href="#find_node">`#`</a>
delphin.mrs.path.**find_node**(_base, node=None, nodeid=None, pred=None, context=None_)
  
<a name="match" href="#match">`#`</a>
delphin.mrs.path.**match**(_pattern, p, flags=190_)
  
<a name="subpaths" href="#subpaths">`#`</a>
delphin.mrs.path.**subpaths**(_p_)
  
<a name="reify_xmrs" href="#reify_xmrs">`#`</a>
delphin.mrs.path.**reify_xmrs**(_path_)
  

