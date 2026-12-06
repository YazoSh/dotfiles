hl.bind("WIN + F", hl.dsp.window.fullscreen({ action = "toggle" }))

-----------------------
-- Global Keybinds pass
-----------------------

hl.bind("F7", hl.dsp.pass({ window = "class:^(discord)$" }))
