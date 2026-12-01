{ pkgs }:
let
  # stdenvNoCC allows us to determine the targeted platform.
  system = pkgs.stdenvNoCC.hostPlatform.system;
  wheelMetadata = {
    x86_64-linux = {
      hash = "sha256-108ZgFE9bANgWpWIy1s2IRWe4A1RQ9fTyYy+tnd/sP0=";
      platform = "manylinux1_x86_64";
    };
    aarch64-linux = {
      hash = "sha256-IOG3QN1gHNMJi3hgRmdXWAlgN5h0CEQ6ieQLGJQw/G0=";
      platform = "manylinux2014_aarch64";
    };
    aarch64-darwin = {
      hash = "sha256-ccsGlIA18PBk3I84D2+ig4jMCB3enzUSdJ8Ap0JwWxo=";
      platform = "macosx_11_0_arm64";
    };
  }.${system} or (throw "Unsupported system: ${system}");

  # Our actual frida-python package, the "frida" package.
in
pkgs.python3Packages.frida-python.overrideAttrs (old: rec {
  version = "17.29.0";

  src = old.src.override {
    inherit version;

    hash = wheelMetadata.hash;
    platform = wheelMetadata.platform;
  };
})
