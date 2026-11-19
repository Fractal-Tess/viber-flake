{ self, target }:
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.programs.viber;
in
{
  options.programs.viber = {
    enable = lib.mkEnableOption "Viber Desktop";
    package = lib.mkPackageOption self.packages.${pkgs.stdenv.hostPlatform.system} "viber" { };
  };
  config = lib.mkIf cfg.enable (
    lib.setAttrByPath (
      if target == "environment" then
        [
          "environment"
          "systemPackages"
        ]
      else
        [
          "home"
          "packages"
        ]
    ) [ cfg.package ]
  );
}
