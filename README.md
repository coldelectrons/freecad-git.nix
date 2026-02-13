# FreeCAD flake of arbitrary instants or durations
*This ain't a nightly, it's TBD.*

## Credits
I'd like to thank the maintainer of the FreeCAD nixpkg, from which
I've made this flake with minimal effort.

## Notes

### Usage

This is a nix flake. Go read some documentation somewhere.

To update to more recent FreeCAD source or nixpkgs, just use `nix flake update`.

`nix build` probably does what you'd expect, yadda yadda yadda.

### Patches

The freecad nixpkg has only one persistent patch, #0001, to Nix-ify the PYTHONPATH.
Any others found in the current nixpkg will probably be to treat various bugs/updates,
due to when the maintainer chose to pin the package to a version.
