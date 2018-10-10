''' Present an interactive function explorer with slider widgets.
Scrub the sliders to change the properties of the ``sin`` curve, or
type into the title text box to update the title of the plot.
Use the ``bokeh serve`` command to run the example by executing:
    bokeh serve sliders.py
at your command prompt. Then navigate to the URL
    http://localhost:5006/functions
in your browser.
'''
import numpy as np

from bokeh.io import curdoc
from bokeh.layouts import row, widgetbox
from bokeh.models import ColumnDataSource
from bokeh.models.widgets import Slider, TextInput
from bokeh.plotting import figure

# Set up data
N = 200
x = np.linspace(.001, 10, N)
y = y = np.exp((1 - np.log(x)))
source = ColumnDataSource(data=dict(x=x, y=y))


# Set up plot
plot = figure(plot_height=400, plot_width=400, title="Cobb-Douglas",
              tools="crosshair,pan,reset,save,wheel_zoom",
              x_range=[0, 5], y_range=[0, 5])

plot.line('x', 'y', source=source, line_width=3, line_alpha=0.6)


# Set up widgets
aexp = Slider(title="a", value=1.0, start=0.0, end=5.0, step=0.1)
bexp = Slider(title="b", value=1.0, start=0.0, end=5.0, step=0.1)
util = Slider(title="utility", value=1.0, start=0.1, end=5.0, step=0.1)
# phase = Slider(title="phase", value=0.0, start=0.0, end=2*np.pi)
# freq = Slider(title="frequency", value=1.0, start=0.1, end=5.1, step=0.1)


# Set up callbacks
# def update_title(attrname, old, new):
#     plot.title.text = text.value

# text.on_change('value', update_title)

def update_data(attrname, old, new):

    # Get the current slider values
    a = aexp.value
    b = bexp.value
    u = util.value

    # Generate the new curve
    x = np.linspace(.001, 10, N)
    y = np.exp((u - a*np.log(x))/b)

    source.data = dict(x=x, y=y)

for w in [aexp, bexp, util]:
    w.on_change('value', update_data)


# Set up layouts and add to document
inputs = widgetbox(aexp, bexp, util)

curdoc().add_root(row(inputs, plot, width=800))
curdoc().title = "Sliders"
