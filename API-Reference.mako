<%
from cartograpi import Api, GoogleDocstring

import delphin
from delphin.__about__ import __version__ as ver

excludes = [
    'delphin.__about__',
    'delphin.main',
    'delphin._exceptions',
    'delphin.codecs',
    'delphin.lib',
    'delphin.util',
    'delphin.mrs.util',
    'delphin.mrs.semi',
    'delphin.mrs.config',
    'delphin.mrs.path',
]
index = Api.build_index(delphin, exclude=excludes)
doc.data['links'] = []

modules, classes, exceptions, functions = [], [], [], []
for fullname, data in sorted(index.items()):
    qn, mod = data['qualname'], data['module']
    doc.register_anchor(name=qn, page=mod)
    data['__done__'] = False  # this means we haven't rendered it yet
    if 'docstring' in data:
        data['doc'] = GoogleDocstring(data['docstring'])
    datatype = data['type']
    if datatype == 'module':
        modules.append((fullname, data))
    elif datatype == 'class':
        if data['classtype'] in ('exception', 'warning'):
            exceptions.append((fullname, data))
        else:
            classes.append((fullname, data))
        doc.data['links'].append((qn, doc.anchor(name=qn, page=mod)))
    elif datatype == 'function':
        functions.append((fullname, data))

doc.render("delphin.mrs.components.mako", page="delphin.mrs.components", name="delphin.mrs.components", index=index)

%>\
<%namespace file="ghw-base.md" import="*" />\
${ breadcrumb(['Home', 'API Reference']) }

This is the API documentation for pyDelphin
[v${ver}](https://github.com/delph-in/pydelphin/releases/tag/v${ver}).

# Index

% if modules:
* [Modules](#modules)
% endif
% if classes:
* [Classes](#classes)
% endif
% if functions:
* [Functions](#functions)
% endif
% if exceptions:
* [Exceptions](#exceptions)
% endif

<%def name="makelink(fullname, data)">\
* [${ fullname | md }](${ doc.anchor(name=data['qualname'], page=data['module']) })\
</%def>\
% if modules:
## Modules

% for fullname, data in modules:
${ doc.render('ghw-module.md', name=fullname, index=index, page=fullname) }\
${ makelink(fullname, data) }
% endfor

% endif
% if classes:
## Classes

% for fullname, data in classes:
${ makelink(fullname, data) }
% endfor

% endif
% if functions:
## Functions

% for fullname, data in functions:
${ makelink(fullname, data) }
% endfor

% endif
% if exceptions:
## Exceptions

% for fullname, data in exceptions:
${ makelink(fullname, data) }
% endfor

% endif
