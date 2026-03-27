{
  description = "nRF Sniffer BLE for Wireshark";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
          overlays = [ (import ./overlays/wireshark-nrf.nix) ];
        };
      in {
        packages = {
          # the standalone extcap package
          nrf-sniffer-ble = pkgs.callPackage ./packages/nrf-sniffer-ble.nix { };

          # wireshark with the sniffer baked in via the overlay
          wireshark = pkgs.wireshark;

          default = pkgs.wireshark;
        };
      }
    );
}