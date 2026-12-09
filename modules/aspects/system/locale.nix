let
  timeZone = "Europe/Copenhagen";
  locale = "en_US.UTF-8";
  extraLocale = "da_DK.UTF-8";
  layout = "dk";
in
{
  den.aspects.locale = {
    nixos = {
      location.provider = "geoclue2";

      time.timeZone = timeZone;
      environment.variables.TZ = timeZone;
      environment.variables.GTK_IM_MODULE = "ibus";
      time.hardwareClockInLocalTime = false;
      services.timesyncd.enable = true;
      networking.timeServers = [ "time.dfm.dk" ];

      console.keyMap = layout;
      services.xserver.xkb.layout = layout;

      i18n = {
        defaultLocale = locale;
        extraLocaleSettings = {
          LC_ADDRESS = locale;
          LC_COLLATE = locale;
          LC_IDENTIFICATION = locale;
          LC_NAME = locale;
          LC_NUMERIC = locale;
          LC_MEASUREMENT = extraLocale;
          LC_MONETARY = extraLocale;
          LC_PAPER = extraLocale;
          LC_TELEPHONE = extraLocale;
          LC_TIME = extraLocale;
        };
        supportedLocales = [
          "${locale}/UTF-8"
          "${extraLocale}/UTF-8"
        ];
        inputMethod = {
          enable = true;
          type = "ibus";
        };
      };
    };
  };
}
