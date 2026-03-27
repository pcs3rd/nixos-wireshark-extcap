{
    final: prev: {
    wireshark = let
        nrf-sniffer-ble = final.callPackage ../packages/nrf-sniffer-ble.nix { };
    in prev.symlinkJoin {
        name = "wireshark-with-nrf-sniffer";
        paths = [ prev.wireshark ];
        postBuild = ''
        mkdir -p $out/lib/wireshark/extcap
        ln -s ${nrf-sniffer-ble}/lib/nrf-sniffer-ble/extcap/nrf_sniffer_ble.py \
            $out/lib/wireshark/extcap/nrf_sniffer_ble.py
        '';
    };
    }
}