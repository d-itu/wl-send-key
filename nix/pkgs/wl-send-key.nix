{
  rustPlatform,
  wayland-scanner,
  wayland-protocols,
  wlroots,

  WAYLAND_XML ? "${wayland-scanner}/share/wayland/wayland.xml",
  EXT_TRANSIENT_SEAT_V1_XML ? "${wayland-protocols}/share/wayland-protocols/staging/ext-transient-seat/ext-transient-seat-v1.xml",
  VIRTUAL_KEYBOARD_XML ? "${wlroots.src}/protocol/virtual-keyboard-unstable-v1.xml",
}:
let
  src = ../..;
  cargoToml = fromTOML (builtins.readFile (src + /Cargo.toml));
  package = cargoToml.package;
in
rustPlatform.buildRustPackage {
  pname = package.name;
  inherit (package) version;
  inherit src;

  inherit WAYLAND_XML EXT_TRANSIENT_SEAT_V1_XML VIRTUAL_KEYBOARD_XML;

  cargoLock.lockFile = src + /Cargo.lock;

  meta.mainProgram = package.name;
}
