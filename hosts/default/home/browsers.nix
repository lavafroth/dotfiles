{ pkgs, ... }:
{
  home.packages = with pkgs; [
    arti
    librewolf-bin
    ungoogled-chromium
  ];
}
