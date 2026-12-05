# uv, the Python package/project manager.
{
  perSystem =
    { pkgs, ... }:
    {
      homeless.packages.uv = pkgs.uv;
    };
}
