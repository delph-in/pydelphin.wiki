<%
import datetime

from delphin.__about__ import __version__ as ver

today = str(datetime.date.today())
%>\
This documentation corresponds to PyDelphin
[v${ver}](https://github.com/delph-in/pydelphin/releases/tag/v${ver}).

Documentation auto-generated on ${today} with
[CartogrAPI](https://github.com/goodmami/cartograpi) and
[RenderDown](https://github.com/goodmami/renderdown).
