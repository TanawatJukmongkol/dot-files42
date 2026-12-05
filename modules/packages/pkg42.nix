# pkg42 itself; `tack update pkg42 && pkg sync` upgrades it.
{ inputs, ... }:
{
  perSystem =
    { system, ... }:
    {
      packages.pkg42 = inputs.pkg42.packages.${system}.pkg42;
    };
}
