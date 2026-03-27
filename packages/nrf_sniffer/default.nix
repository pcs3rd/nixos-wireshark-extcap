{ lib, stdenvNoCC, python3, makeWrapper, unzip }:

let
  python = python3.withPackages (ps: [ ps.pyserial ]);
in
stdenvNoCC.mkDerivation {
  pname = "nrf-sniffer-ble";
  version = "4.1.1";

  src = ./nrf_sniffer.zip;

  nativeBuildInputs = [ unzip makeWrapper ];
  sourceRoot = ".";

  installPhase = ''
    mkdir -p $out/lib/nrf-sniffer-ble
    cp -r extcap $out/lib/nrf-sniffer-ble/
    cp -r profile $out/lib/nrf-sniffer-ble/

    mkdir -p $out/bin
    makeWrapper ${python}/bin/python3 $out/bin/nrf-sniffer-ble \
      --add-flags "$out/lib/nrf-sniffer-ble/extcap/nrf_sniffer_ble.py"
  '';

  meta = with lib; {
    description = "nRF Sniffer for Bluetooth LE - Wireshark extcap plugin";
    homepage = "https://www.nordicsemi.com/Products/Development-tools/nRF-Sniffer-for-Bluetooth-LE";
    license = licenses.unfree;
    platforms = platforms.linux;
  };
}