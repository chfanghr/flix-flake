# Flix Flake

This flake provides a development shell with the Flix compiler available as `flix`.

```sh
nix develop
```

Set `flixVersion` and `flixJar.hash` in `flake.nix` to use a different compiler JAR.

The default compiler JAR is Flix `0.72.0` from the upstream GitHub release.

NOTE: `0.73.0`'s formatter doesn't work
