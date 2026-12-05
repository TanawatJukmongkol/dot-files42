# libtree, ldd as a tree with an option to bundle dependencies.
{
  perSystem =
    { pkgs, ... }:
    {
      homeless.packages.libtree = pkgs.libtree;
    };
}
