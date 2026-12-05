{
  description = "pkg42 profile";

  # Inputs are pinned by tack in ./.tack (pins.toml, pins.lock.json), not here.
  #   tack update [PIN...]   relock, then `pkg sync`
  # This flake has no inputs of its own, so `pkg update` has nothing to do.

  # Dendritic layout: every .nix file under ./modules is a flake-parts module,
  # loaded by import-tree (paths with a `/_` are skipped). Plain files that
  # modules refer to live in ./dots.
  outputs =
    { self, ... }:
    let
      inputs = (import ./.tack) { } // { inherit self; };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
