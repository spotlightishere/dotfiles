{ pkgs }:
let
  # stdenvNoCC allows us to determine the targeted platform.
  system = pkgs.stdenvNoCC.hostPlatform.system;
  wheelMetadata = {
    x86_64-linux = {
      hash = "sha256-5ln7/hy08irkvrXgFZNfOkeF/WWG3jYaI8X7RImSsfA=";
      platform = "manylinux1_x86_64";
    };
    aarch64-linux = {
      hash = "sha256-d07jwX/7F+3Yw6Z3JxR0roCvcRoEua/ayy6hvRL7ZYM=";
      platform = "manylinux2014_aarch64";
    };
    aarch64-darwin = {
      hash = "sha256-se70mq/PK2y8U3zKac5qDL+irZMiLxqj162ZFhKOG3I=";
      platform = "macosx_11_0_arm64";
    };
  }.${system} or (throw "Unsupported system: ${system}");

  # Our actual frida-python package, the "frida" package.
in
pkgs.python3Packages.frida-python.overrideAttrs (old: rec {
  version = "17.31.0";

  src = old.src.override {
    inherit version;

    hash = wheelMetadata.hash;
    platform = wheelMetadata.platform;
  };
})
