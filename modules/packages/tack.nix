# tack, which pins this profile's inputs. Built from its pinned source with our
# nixpkgs: tack's own flake has a `file:` input that pkg42 cannot fetch.
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      packages.tack = pkgs.callPackage "${inputs.tack}/nix/package.nix" { };
    };
}
