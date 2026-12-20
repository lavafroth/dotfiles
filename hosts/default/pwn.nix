{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    ffuf
    gau
    ghidra
    gitleaks
    hashcat
    hcxtools
    hcxdumptool
    nuclei
    nmap
    patchelf
    # pwntools
    feroxbuster
    rustscan
    sqlmap
    s3scanner
    wifite2
    (writeShellScriptBin "monitor" ''
      INTERFACE="$1"
      MODE="managed"

      if test $(id --user) != 0; then
        echo "must run as root"
        exit 1
      fi

      if iw dev "$INTERFACE" info | grep --quiet "type managed"; then
        MODE="monitor"
      fi

      ip link set "$INTERFACE" down
      iw dev "$INTERFACE" set type "$MODE"
      ip link set "$INTERFACE" up

      iw dev "$INTERFACE" info
    '')
  ];
}
