{ lib, pkgs, ... }:
# Vorssaint (cask in system/homebrew.nix) reads this file at each launch and
# lets it override the in-app choices. Only the features that overlap tools
# already installed are turned off; everything else keeps the app's defaults.
# The system monitor stays on: it is on trial as an iStat Menus replacement.
# Key names: AppFeature in Sources/Vorssaint/Core/FeatureCatalog.swift
# (github:vorssaint/vorssaint-utils), stored as "featureAvailable.<id>".
let
  off = [
    # AeroSpace
    "windowLayout"
    "windowMaximizer"
    "focusFollowsMouse"
    "spacesOrder"
    # BetterTouchTool
    "mouseNavigation"
    "mouseButtonShortcuts"
    "middleClick"
    # Raycast
    "clipboardHistory"
    "textSnippets"
    "commandBar"
    "quickLauncher"
    # BetterDisplay
    "brightness"
    "extraBrightness"
    # CleanMyMac
    "cleaner"
    "uninstaller"
    # nix-darwin owns Homebrew; GUI installs and updates would drift from it
    "homebrew"
    "appUpdates"
  ];
in
lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
  xdg.configFile."vorssaint/settings.plist".text = lib.generators.toPlist { escape = true; } {
    vorssaintBackupVersion = 1;
    settings = lib.genAttrs (map (id: "featureAvailable.${id}") off) (_: false);
  };
}
