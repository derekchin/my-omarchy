-- omacast replaces the Omarchy launcher. Safe to edit; `omacast setup hyprland`
-- keeps this file once it exists.
-- The Meta/Super thumb key is keyd's cmd layer, so Super+/ arrives as Ctrl+/.
-- That chord was the Omarchy menu. Alt+Space stays dictation.

-- o.rebind drops whatever already owns the chord (the menu, or monitor scaling on Super+/).
o.rebind("CTRL + SLASH", "omacast launcher", hl.dsp.global("omacast:toggle"), { submap_universal = true })
o.rebind("SUPER + SLASH", "omacast launcher", hl.dsp.global("omacast:toggle"), { submap_universal = true })
o.rebind("SUPER + SPACE", "omacast launcher", hl.dsp.global("omacast:toggle"), { submap_universal = true })

-- Ctrl+Alt+Shift is the Super stand-in when keyd does not rewrite the chord.
o.rebind("CTRL + ALT + SHIFT + SLASH", "omacast launcher", hl.dsp.global("omacast:toggle"), { submap_universal = true })
o.rebind("CTRL + ALT + SHIFT + SPACE", "omacast launcher", hl.dsp.global("omacast:toggle"), { submap_universal = true })

-- While the launcher is open, the plugin puts Hyprland in this submap so
-- Super+J/K reach omacast. omacast's own hotkeys are submap_universal.
hl.define_submap("omacast", function()
	hl.bind("SUPER + F24", hl.dsp.no_op())
end)

-- Blur behind the launcher. It shows when the card is see-through (Glassy windows).
hl.layer_rule({ match = { namespace = "^omacast$" }, blur = true, ignore_alpha = 0.3 })
