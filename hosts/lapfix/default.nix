_: {
  imports = [
    ./hardware-config.nix
    ./system.nix
  ];
  security.pki.certificateFiles = [./NASK.crt];
}
