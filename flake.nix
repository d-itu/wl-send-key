{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
          };
        in
        {
          default = pkgs.mkShell {
            WAYLAND_XML = pkgs.fetchurl {
              url = "https://gitlab.freedesktop.org/wayland/wayland/-/raw/main/protocol/wayland.xml";
              hash = "sha256-zIYJh+VPjYXJQOl/oScMabbkrTH7z1p/ABB84RV/Xgc=";
            };
            EXT_TRANSIENT_SEAT_V1_XML = pkgs.fetchurl {
              url = "https://gitlab.freedesktop.org/wayland/wayland-protocols/-/raw/main/staging/ext-transient-seat/ext-transient-seat-v1.xml";
              hash = "sha256-19g2BHIYAwVYu9TnBuapt+kTOMSytjchW+al0m2ljYE=";
            };
            VIRTUAL_KEYBOARD_XML = pkgs.fetchurl {
              url = "https://gitlab.freedesktop.org/wlroots/wlroots/-/raw/5adf325333602d5b1e7ccdeb122633bbc8040ace/protocol/virtual-keyboard-unstable-v1.xml";
              hash = "sha256-eteHAAPs1ZLK5H3BnSd6YJt/GP17e+ASYjzzIlpylPU=";
            };
          };
        }
      );
      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
          };
        in
        {
          default = pkgs.callPackage ./nix/pkgs/wl-send-key.nix { };
        }
      );
    };
}
