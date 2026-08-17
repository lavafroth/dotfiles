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
  ];
}
