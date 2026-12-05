{ pkgs }:
let
  # stdenvNoCC allows us to determine the targeted platform.
  system = pkgs.stdenvNoCC.hostPlatform.system;
  wheelMetadata = {
    x86_64-linux = {
      hash = "sha256-kwRogJUKlLSnu5/MXsOjpYFuggP3LKK80dboii8FR9c=";
      platform = "manylinux1_x86_64";
    };
    aarch64-linux = {
      hash = "sha256-B5bu2TDfKGPTTKyrufGxNX8lXsK1Xb3s/mNvAqVZzrI=";
      platform = "manylinux2014_aarch64";
    };
    aarch64-darwin = {
      hash = "sha256-tLK3BVp+mUYvLI7JEGNqBLGqD203FB7emOHI/hZUjKY=";
      platform = "macosx_11_0_arm64";
    };
  }.${system} or (throw "Unsupported system: ${system}");

  # Our actual frida-python package, the "frida" package.
in
pkgs.python3Packages.frida-python.overrideAttrs (old: rec {
  version = "17.30.1";

  src = old.src.override {
    inherit version;

    hash = wheelMetadata.hash;
    platform = wheelMetadata.platform;
  };
})
