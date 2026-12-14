{ lib, ... }: {
  virtualisation.vmVariant = {
    virtualisation = {
      cores = 2;
      memorySize = 4 * 1024;
    };
    users.users."kuflierl" = {
      hashedPasswordFile = lib.mkForce null;
      password = "password";
    };
  };
}
