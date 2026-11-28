{ pkgs }:
let
  # stdenvNoCC allows us to determine the targeted platform.
  system = pkgs.stdenvNoCC.hostPlatform.system;
  wheelMetadata = {
    x86_64-linux = {
      hash = "sha256-exAJobaaTat0pH8R9Iya0Y8HXzxtsZwlAwp5/hD//UA=";
      platform = "manylinux1_x86_64";
    };
    aarch64-linux = {
      hash = "sha256-+0S57zz/e/967+lXokY3XmOGsIA/9YWofTM2nj+KBCM=";
      platform = "manylinux2014_aarch64";
    };
    aarch64-darwin = {
      hash = "sha256-Aj9MJOxVBrHRcP6bTo8ZcH8QuTQ8aE6f4llsB4X4hmY=";
      platform = "macosx_11_0_arm64";
    };
  }.${system} or (throw "Unsupported system: ${system}");

  # Our actual frida-python package, the "frida" package.
in
pkgs.python3Packages.frida-python.overrideAttrs (old: rec {
  version = "17.28.1";

  src = old.src.override {
    inherit version;

    hash = wheelMetadata.hash;
    platform = wheelMetadata.platform;
  };
})
