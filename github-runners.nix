{ config, lib, pkgs, ... }:

{
  services.github-runners = {
    runner1 = {
      enable = true;
      name = "leaf-elixir-runner1";
      tokenFile = "/run/secrets/github-runner/nixos.token";
      url = "https://github.com/leaf-insurance/leaf-elixir";
    };
  };
}
