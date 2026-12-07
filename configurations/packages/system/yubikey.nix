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
  security.pam.u2f = {
    enable = true;
    control = "sufficient";
    settings.cue = true;
  };

  security.pam.services = {
    login.u2fAuth = true;
    sudo.u2fAuth = true;
};
}

