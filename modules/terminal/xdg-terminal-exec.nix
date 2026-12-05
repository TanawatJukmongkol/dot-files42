# xdg-terminal-exec, and which terminal it opens.
{
  perSystem =
    { pkgs, ... }:
    {
      # Already in homeless.lib.launchers, so it keeps the real home.
      homeless.packages.xdg-terminal-exec = pkgs.xdg-terminal-exec;
      homeless.files.".config/xdg-terminals.list" = ../../dots/xdg-terminals.list;
    };
}
