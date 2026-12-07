{ pkgs, ... }:
{
  services.pcscd.enable = true;

  services.udev.packages = [
    pkgs.yubikey-personalization
    pkgs.libu2f-host
  ];

  environment.systemPackages = with pkgs; [
    yubikey-manager
    yubioath-flutter
  ];
  security.pam.services = {
    login.u2fAuth = false;
    sudo.u2fAuth = false;
  };
}

