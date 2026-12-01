{ pkgs }:
let
  # stdenvNoCC allows us to determine the targeted platform.
  system = pkgs.stdenvNoCC.hostPlatform.system;
  wheelMetadata = {
    x86_64-linux = {
      hash = "sha256-L3adehbX14mtEHK7l4S+c/4ON0Btvn90G8L1VEjXbkc=";
      platform = "manylinux1_x86_64";
    };
    aarch64-linux = {
      hash = "sha256-SxFJpJl6O36ThT+AGD1HnkllbxnGYCQnokxtUX4QUKI=";
      platform = "manylinux2014_aarch64";
    };
    aarch64-darwin = {
      hash = "sha256-xHbTd5aj8Qdk5bo8N8buRg06uY/3CwvXz/Q3Fxbxd04=";
      platform = "macosx_11_0_arm64";
    };
  }.${system} or (throw "Unsupported system: ${system}");

  # Our actual frida-python package, the "frida" package.
in
pkgs.python3Packages.frida-python.overrideAttrs (old: rec {
  version = "17.30.0";

  src = old.src.override {
    inherit version;

    hash = wheelMetadata.hash;
    platform = wheelMetadata.platform;
  };
})
