# Graphics drivers: pkg42 shows `drivers.<system>` at /run/opengl-driver and
# `drivers32.<system>` at /run/opengl-driver-32, for programs that use OpenGL,
# Vulkan or OpenCL. pkg42's default takes Mesa from the flake's `nixpkgs` input,
# and this flake has none (tack pins it), so they are declared here.
{ lib, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      options.drivers = lib.mkOption {
        type = with lib.types; listOf package;
        default = [ ];
        description = "Drivers for 64-bit programs, in /run/opengl-driver.";
      };
      options.drivers32 = lib.mkOption {
        type = with lib.types; listOf package;
        default = [ ];
        description = "Drivers for 32-bit programs (Steam), in /run/opengl-driver-32.";
      };

      config = {
        # mesa.opencl: rusticl on the GPU, for blender's OpenCL.
        drivers = [ pkgs.mesa pkgs.mesa.opencl ];
        drivers32 = lib.optional (pkgs.stdenv.hostPlatform.system == "x86_64-linux") pkgs.pkgsi686Linux.mesa;
      };
    };

  transposition.drivers = { };
  transposition.drivers32 = { };
}
