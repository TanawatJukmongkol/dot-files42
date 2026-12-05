# Only the client config: keys and known_hosts stay real and writable in ~/.ssh.
{
  perSystem.homeless.files.".ssh/config" = ../../dots/ssh/config;
}
