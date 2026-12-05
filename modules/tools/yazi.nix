# yazi, the terminal file manager.
{
  perSystem =
    { pkgs, ... }:
    {
      homeless.packages.yazi = pkgs.yazi;
    };
}
