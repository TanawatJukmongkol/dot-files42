{ inputs, ... }:
{
  perSystem =
    { system, ... }:
    {
      packages.zen-browser = inputs.zen-browser.packages.${system}.default;
    };
}
