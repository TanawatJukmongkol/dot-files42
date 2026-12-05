# Claude Code. It runs commands in the user's environment, so it keeps the
# real home (~/.claude, ~/.claude.json, and whatever its shells touch).
{
  perSystem =
    { pkgs, ... }:
    {
      homeless.packages.claude-code = pkgs.claude-code;
      homeless.except = [ "claude-code" ];
    };
}
