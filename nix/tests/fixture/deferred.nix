# A module that reaches the evaluation through a deferredModule option, which gives its declarations the location
# `<this file>, via option fixture.features.extra`
{ lib, ... }:
{
  options.fixture.features = lib.mkOption {
    description = "Modules to evaluate with the rest.";
    type = lib.types.attrsOf lib.types.deferredModule;
    default = { };
  };
  config.fixture.features.extra =
    { lib, ... }:
    {
      options.fixture.deferred = lib.mkOption {
        description = "Declared through a deferred module.";
        type = lib.types.str;
        default = "x";
      };
    };
}
