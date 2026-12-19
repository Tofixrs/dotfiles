{pkgs, ...}: {
  services.openssh = {
    enable = true;
    openFirewall = true;
  };
  users.users.server.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMknerVTG+wdL0nC7kncyOilyP3N/ByLglI/oHri2CSq 73693639+Tofixrs@users.noreply.github.com"
  ];
}
