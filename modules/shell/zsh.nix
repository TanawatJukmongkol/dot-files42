# zsh, with oh-my-zsh from nixpkgs instead of a checkout in ~/.oh-my-zsh.
#
# zsh is the host's (/usr/bin/zsh). homeless mounts this file over ~/.zshrc in
# pkg42's view (read-only; edit dots/zsh/zshrc and `pkg sync`).
#
# Outside the view (a host terminal) zsh reads the real ~/.zshrc: a one-line
# stub, dots/zsh/outside.zshrc, whose `pkg env` moves the shell into the view.
# It uses pkg's full path, so it works before PATH is set; everything else,
# PATH included, is in dots/zsh/zshrc. `pkg sync` does not write the stub:
# copy it by hand, from outside the view.
{
  perSystem =
    { config, lib, pkgs, ... }:
    {
      # writeText, not { text = ...; }: builtins.toFile cannot refer to a package.
      homeless.files.".zshrc" = pkgs.writeText "zshrc" (
        ''
        # Generated from ~/.config/pkg42 (modules/shell/zsh.nix, dots/zsh/zshrc).
        export ZSH=${pkgs.oh-my-zsh}/share/oh-my-zsh
        # oh-my-zsh lives in the store: it cannot update itself, and what it
        # writes goes to the cache, not to home.
        export ZSH_CACHE_DIR="$HOME/.cache/oh-my-zsh"
        export ZSH_COMPDUMP="$ZSH_CACHE_DIR/zcompdump-''${HOST%%.*}-$ZSH_VERSION"
        mkdir -p "$ZSH_CACHE_DIR"
        zstyle ':omz:update' mode disabled

      ''
        + builtins.readFile ../../dots/zsh/zshrc
        # direnv's hook goes last, after PATH is set (modules/tools/direnv.nix).
        + lib.optionalString config.direnv.enable ''

          eval "$(${lib.getExe config.direnv.package} hook zsh)"
        ''
      );
    };
}
