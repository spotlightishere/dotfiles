{ pkgs }:
let
  # stdenvNoCC allows us to determine the targeted platform.
  system = pkgs.stdenvNoCC.hostPlatform.system;
  wheelMetadata = {
    x86_64-linux = {
      hash = "sha256-/39U19j7bbxU5dMvUM4S8ejLWRozL3UWf7eSWQbU+2w=";
      platform = "manylinux1_x86_64";
    };
    aarch64-linux = {
      hash = "sha256-iuzAAT2BX4Q199A9b80XePA18se83SDw09FETjEmBRE=";
      platform = "manylinux2014_aarch64";
    };
    aarch64-darwin = {
      hash = "sha256-jADr9DIkCrM2xhQghNuJpbptGGGRvw9t+c0uvQgutwo=";
      platform = "macosx_11_0_arm64";
    };
  }.${system} or (throw "Unsupported system: ${system}");

  # Our actual frida-python package, the "frida" package.
in
pkgs.python3Packages.frida-python.overrideAttrs (old: rec {
  version = "17.30.2";

  src = old.src.override {
    inherit version;

    hash = wheelMetadata.hash;
    platform = wheelMetadata.platform;
  };
})
