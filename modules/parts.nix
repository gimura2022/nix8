{ inputs, ... }:
{
  imports = with inputs.flake-parts.flakeModules; [
    modules
    flakeModules
  ];

  systems = [ "x86_64-linux" ];
}
