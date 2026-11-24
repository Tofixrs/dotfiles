{
  config,
  pkgs,
  ...
}: {
  programs.git = {
    package = pkgs.git.override {withLibsecret = true;};
    enable = true;
    settings.user = {
      name = "Tofixrs";
      email = "73693639+Tofixrs@users.noreply.github.com";
    };
    includes = [
      {
        condition = "hasconfig:remote.*.url:https://github.com/**";
        contents = {
          user = {
            name = "Tofixrs";
            email = "73693639+Tofixrs@users.noreply.github.com";
          };
        };
      }
      {
        condition = "hasconfig:remote.*.url:https://git.nothing-mod.dev/**";
        contents = {
          user = {
            name = "to.fix";
            email = "tofix.rs@proton.me";
          };
        };
      }
    ];
    settings.credential.helper = "libsecret";
    signing = {
      key = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
      format = "ssh";
      signByDefault = true;
    };
  };
}
