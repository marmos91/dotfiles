{ lib, pkgs, ... }:
{
  # Rex (terminal emulator and multiplexer) keybindings, migrated from tmux and Ghostty.
  xdg.configFile."rex/init.lua".source = ./rex/init.lua;

  # Theme and font live in macOS defaults, not init.lua. Match Ghostty:
  # velvet-dusk is the built-in theme closest to Catppuccin Mocha.
  targets.darwin.defaults."com.superlogical.rex" = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    "Workspace.darkThemeID" = "velvet-dusk";
    "Workspace.terminalFontName" = "MesloLGS Nerd Font Mono";
    "Workspace.terminalFontPointSize" = 13.0;
    "Workspace.listSearchVimMotions" = true;
    "Workspace.terminalOptionKeyBehavior" = "actsAsAlt"; # like Ghostty macos-option-as-alt; alt+ binds need it
  };
}
