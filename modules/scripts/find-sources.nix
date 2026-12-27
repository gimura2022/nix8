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
    const
    optional
    optionals
    types
    ;
in
{
  options.flake.lib.scripts.find-sources = mkOption {
    type = types.raw;

    description = ''
      Find all sources for all nix8 dependencies and provide list of it.
    '';
  };

  config.flake.lib.scripts.find-sources =
    system:
    let
      uniqueFilesOf =
        expr:
        map (x: x.file) (genericClosure {
          startSet = map (file: {
            key = with file; (if type == null then "" else type + "+") + hash;
            inherit file;
          }) (filesOf expr);
          operator = const [ ];
        });

      filesOf =
        expr:
        map (drv: {
          urls = drv.urls or [ drv.url ];
          hash = drv.outputHash;
          isPatch = (drv ? postFetch && drv.postFetch != "");
          type = drv.outputHashAlgo;
          name = drv.name;
        }) (fetcherDependenciesOf expr);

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
    uniqueFilesOf (mapAttrs (n: v: v.packages.${system} or { }) inputs);
}
