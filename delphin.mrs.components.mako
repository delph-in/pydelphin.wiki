<%page args="name, index" />\
<%namespace file="ghw-base.md" import="*" />\
<%
data = index[name]
if data['__done__']:
    return STOP_RENDERING
index[name]['__done__'] = True

package, delim, module = data['fullname'].rpartition('.')
package += delim  # add . if there was one
%>\
${ breadcrumb(['Home', 'API Reference'], module=name) }
${ docstring(data) }
## Predicates, Predications, and Arguments

${ doc.render('ghw-class.md', name='delphin.mrs.components.Pred', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.split_pred_string', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.is_valid_pred_string', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.normalize_pred_string', index=index) }
-----
${ doc.render('ghw-class.md', name='delphin.mrs.components.ElementaryPredication', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.elementarypredications', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.elementarypredication', index=index) }
-----
${ doc.render('ghw-class.md', name='delphin.mrs.components.Node', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.nodes', index=index) }
${ doc.render('ghw-class.md', name='delphin.mrs.components.Link', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.links', index=index) }

## Variables and Constraints

${ doc.render('ghw-function.md', name='delphin.mrs.components.sort_vid_split', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.var_sort', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.var_id', index=index) }
${ doc.render('ghw-class.md', name='delphin.mrs.components.HandleConstraint', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.hcons', index=index) }
${ doc.render('ghw-class.md', name='delphin.mrs.components.IndividualConstraint', index=index) }
${ doc.render('ghw-function.md', name='delphin.mrs.components.icons', index=index) }

## Characterization

${ doc.render('ghw-class.md', name='delphin.mrs.components.Lnk', index=index) }

<% localdefs = data.get('classes', []) + data.get('functions', []) %>\
% if localdefs:
% with doc.section():
${ doc.header('Other Classes and Functions') }

% for objdata in map(index.__getitem__, localdefs):
<% content = doc.render('ghw-{}.md'.format(objdata['type']), name=objdata['fullname'], index=index) %>\
% if content.strip():
${ content }
% endif
% endfor
% endwith
% endif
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
