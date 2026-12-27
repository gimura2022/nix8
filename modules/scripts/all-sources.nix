{ inputs, lib, ... }:
let
  inherit (lib)
    mkOption
    isDerivation
    isList
    isAttrs
    filter
    genericClosure
    attrNames
    concatLists
    mapAttrs
    mapAttrsToList
    addErrorContext
    optional
    optionals
    types
    ;
in
{
  options.flake.lib.scripts.all-sources = mkOption {
    type = types.raw;

    description = ''
      Script that downloads all sources from all input flakes.
    '';
  };

  config.flake.lib.scripts.all-sources =
    system:
    let
      fetcherDependenciesOf = expr: filter isFixedOutputDrv (dependenciesOf expr);

      isFixedOutputDrv = drv: (drv.outputHash or "") != "";

      dependenciesOf =
        expr:
        map (x: x.value) (genericClosure {
          startSet = map keyDrv (derivationsIn' expr);
          operator = { value, ... }: map keyDrv (immediateDependenciesOf value);
        });

      derivationsIn' =
        x:
        if !canEval x then
          [ ]
        else if isDerivation x then
          optional (canEval x.drvPath) x
        else if isList x then
          concatLists (map derivationsIn' x)
        else if isAttrs x then
          concatLists (
            mapAttrsToList (n: v: addErrorContext "while finding fetchers in '${n}':" (derivationsIn' v)) x
          )
        else
          [ ];

      immediateDependenciesOf =
        drv:
        concatLists (
          mapAttrsToList (n: v: derivationsIn v) (
            removeAttrs drv (
              [
                "meta"
                "passthru"
              ]
              ++ optionals (drv ? passthru) (attrNames drv.passthru)
            )
          )
        );

      derivationsIn =
        x:
        if !canEval x then
          [ ]
        else if isDerivation x then
          optional (canEval x.drvPath) x
        else if isList x then
          concatLists (map derivationsIn x)
        else
          [ ];

      keyDrv =
        drv:
        if canEval drv.drvPath then
          {
            key = drv.drvPath;
            value = drv;
          }
        else
          { };

      canEval = val: (builtins.tryEval val).success;
    in
    derivation {
      inherit system;

      name = "all-sources";
      builder = "/bin/sh";
      args = [
        "-c"
        "true"
      ];

      deps = fetcherDependenciesOf (
        mapAttrs (n: v: v.packages.${system} or { }) (removeAttrs inputs [ "self" ])
      );
    };
}
