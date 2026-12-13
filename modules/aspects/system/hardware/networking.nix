{
  den.aspects.networking = {
    nixos = {
      networking = {
        networkmanager.enable = true;
        firewall = {
          enable = true;
          checkReversePath = "loose";
        };
      };

      services.avahi = {
        enable = true;
        nssmdns4 = true;
        settings.publish = {
          disable-publishing = false;
          disable-user-service-publishing = false;
          publish-addresses = true;
        };
      };
    };

    provides.to-users.user.extraGroups = [ "networkmanager" ];
  };
}
