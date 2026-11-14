let
  builtinModules = {
    pkgs = ./_pkgs.nix;
  };

  default = {
    imports = builtins.attrValues builtinModules;
  };

  flakeModules = {
    inherit default;
  }
  // builtinModules;
in
{
  imports = [ default ];

  flake = {
    inherit flakeModules;
    modules.flake = flakeModules;
  };
}
