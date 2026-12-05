_: {
  security = {
    # replace sudo with run0
    sudo.enable = false;
    run0 = {
      enable = true;
      sudo-shim.enable = true;
    };
  };
}
