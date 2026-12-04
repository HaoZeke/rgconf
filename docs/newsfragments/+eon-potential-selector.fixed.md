The eOn INI reader resolves `[Potential] potential` to the potential union
arm, mapping `morse_pt` to `morse` and `ext_pot` to `external`. The mapping
applies to that key only, so other enums still reject eOn potential names.
