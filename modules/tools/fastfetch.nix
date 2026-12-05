# fastfetch, a neofetch-like system info tool.
{
  perSystem =
    { pkgs, ... }:
    {
      homeless.packages.fastfetch = pkgs.fastfetch;
    };
}
