{ config, pkgs, lib, ... }:
let
  epson-l3310-driver = pkgs.stdenv.mkDerivation {
    pname = "epson-inkjet-printer-202401w";
    version = "1.0.0";
    src = ./epson-inkjet-printer-202401w_1.0.3-1_amd64.deb;

    nativeBuildInputs = [
      pkgs.dpkg
      pkgs.autoPatchelfHook
      pkgs.makeWrapper
    ];

    buildInputs = [
      pkgs.cups
      pkgs.ghostscript
      pkgs.stdenv.cc.cc.lib
    ];

    unpackPhase = ''
      dpkg-deb -x $src .
    '';

    installPhase = ''
      mkdir -p $out/opt $out/share/cups/model
      cp -r opt/epson-inkjet-printer-202401w $out/opt/

      # Ensure the filter finds Epson's dlopen'd libraries and ghostscript
      wrapProgram $out/opt/epson-inkjet-printer-202401w/cups/lib/filter/epson_inkjet_printer_filter \
        --prefix LD_LIBRARY_PATH : "$out/opt/epson-inkjet-printer-202401w/lib64:${pkgs.lib.makeLibraryPath [ pkgs.cups pkgs.stdenv.cc.cc.lib ]}" \
        --prefix PATH : "${pkgs.lib.makeBinPath [ pkgs.ghostscript ]}"

      # Link PPDs so CUPS discovers them and rewrite /opt paths to $out/opt
      for ppd in $out/opt/epson-inkjet-printer-202401w/ppds/Epson/*.ppd.gz; do
        gunzip -c "$ppd" | sed "s|/opt/epson-inkjet-printer-202401w|$out/opt/epson-inkjet-printer-202401w|g" \
          > "$out/share/cups/model/$(basename "$ppd" .gz)"
      done
    '';
  };
in
{
  systemd.tmpfiles.rules = [
    "L+ /opt/epson-inkjet-printer-202401w - - - - ${epson-l3310-driver}/opt/epson-inkjet-printer-202401w"
  ];

  services.printing = {
    enable = true;
    drivers = [ epson-l3310-driver ];
  };
}
