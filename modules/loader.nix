{
  perSystem =
    { pkgs, lib, ... }:
    {
      loader = map lib.getLib (
        with pkgs;
        [ glibc stdenv.cc.cc zlib zstd bzip2 xz openssl curl libxml2 expat ]
        ++ [ attr acl util-linux libsodium libssh libffi ncurses ]
      );
    };
}
