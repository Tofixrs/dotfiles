{
  inputs',
  lib,
  ...
}: let
  globalptt = inputs'.GlobalPTT.packages.default;
in {
  home.packages = [globalptt];

  systemd.user.services.globalptt = {
    Unit = {
      Description = "GlobalPTT push-to-talk audio bridge";
      PartOf = ["graphical-session.target"];
      After = ["graphical-session.target"];
    };
    Service = {
      ExecStart = "${lib.getExe' globalptt "GlobalPTT"}";
      Restart = "on-failure";
    };
    Install.WantedBy = ["graphical-session.target"];
  };
}
