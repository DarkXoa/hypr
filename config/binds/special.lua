-- Special workspaces
hl.bind("SUPER + TAB",            hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + ALT + TAB",      hl.dsp.window.move({ workspace = "special:magic" }))
