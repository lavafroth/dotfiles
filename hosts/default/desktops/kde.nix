{ pkgs, ... }:
{
  home-manager.users.h = import ../home/kde.nix;
  # https://wiki.nixos.org/wiki/KDE#Unlock_KDE_Wallet_with_LUKS_password
  services = {
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;
  };

  environment.plasma6.excludePackages = with pkgs; [
    flatpak
    kdePackages.oxygen
    kdePackages.oxygen-icons
    kdePackages.kate
    kdePackages.plasma-workspace-wallpapers
    kdePackages.elisa
    kdePackages.kaccounts-integration
    kdePackages.kwrited
    kdePackages.konsole
    kdePackages.discover
  ];

  # environment.variables.QT_LOGGING_RULES = "kwin_*.debug=true";
  programs.kdeconnect.enable = true;

  systemd.services.plasmalogin.serviceConfig.KeyringMode = "inherit";
  security.pam.services.plasmalogin-autologin.rules.auth = {
    systemd_loadkey = {
      order = 0;
      control = "optional";
      modulePath = "${pkgs.systemd}/lib/security/pam_systemd_loadkey.so";
    };
    plasmalogin = {
      order = 1;
      control = "include";
      modulePath = "plasmalogin";
    };
  };
}
