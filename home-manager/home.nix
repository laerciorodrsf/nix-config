{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [
    ./gui/vscode.nix
    ./gui/flatpak.nix
    ./gui/core.nix
    ./tui/dev-tools.nix
    ./tui/git.nix
    ./tui/ssh.nix
    ./tui/core.nix
  ];

  nixpkgs.config.allowUnfree = true;

  home = {
    username = "laercio";
    homeDirectory = "/home/laercio";
    stateVersion = "26.11";

    packages = with pkgs; [
      antigravity-hub
      antigravity-cli
    ];
  };

  programs.bash.enable = true;
  programs.home-manager.enable = true;
}
