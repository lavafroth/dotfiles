{ pkgs, ... }:
{
  home-manager.users.h = import ../home/kde.nix;
  services = {
    desktopManager.plasma6.enable = true;

    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };
  };
  environment.systemPackages = with pkgs; [
    kdePackages.sddm-kcm
  ];

  environment.plasma6.excludePackages = with pkgs; [
    flatpak
    kdePackages.oxygen
    kdePackages.oxygen-icons
    kdePackages.kate
    kdePackages.plasma-workspace-wallpapers
    kdePackages.elisa
    kdePackages.kwallet
    kdePackages.kwallet-pam
    kdePackages.kaccounts-integration
    kdePackages.kwrited
    kdePackages.konsole
    kdePackages.plasma-systemmonitor
    kdePackages.discover
  ];

  # environment.variables.QT_LOGGING_RULES = "kwin_*.debug=true";
  programs.kdeconnect.enable = true;
}
