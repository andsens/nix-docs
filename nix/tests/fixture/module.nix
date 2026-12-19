# Options of every shape the renderer handles, for the checks
{ lib, ... }:
{
  # Declares a hidden option without a description, which has to stay out of the docs
  imports = [ (lib.mkRemovedOptionModule [ "fixture" "removed" ] "Gone.") ];
  options.fixture = {
    alpha = {
      enable = lib.mkEnableOption "alpha";
      name = lib.mkOption {
        description = ''
          Name of the alpha instance. A pipe | must not break the table.

          A second paragraph, only in the card:

          - a list item
          - `code` in a list
        '';
        type = lib.types.str;
        default = "alpha";
        example = "beta";
      };
      settings = lib.mkOption {
        description = "Settings with a long default spanning lines.";
        type = lib.types.attrsOf lib.types.int;
        default = {
          first = 1;
          second = 2;
          third = 3;
        };
      };
      path = lib.mkOption {
        description = "A long value without whitespace.";
        type = lib.types.str;
        default = "/var/lib/a-rather-long-directory-name/without-any-whitespace/in-it";
      };
      longText = lib.mkOption {
        description = "A long description that goes on past the cut, with `some code spanning the cut point` in it. And a second sentence.";
        type = lib.types.strMatching "[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+";
        default = "a default with spaces that is longer than forty characters";
      };
      files = lib.mkOption {
        description = "Paths into the repository.";
        type = lib.types.listOf lib.types.path;
        default = [ ];
      };
      computed = lib.mkOption {
        description = "A read-only option with a literal default.";
        type = lib.types.str;
        readOnly = true;
        default = "x";
        defaultText = lib.literalExpression "config.fixture.alpha.name + \"-computed\"";
      };
    };
    # An option named like its section
    gamma = lib.mkOption {
      description = "An option whose name is the prefix of its group.";
      type = lib.types.attrsOf lib.types.str;
      default = { };
    };
    beta = {
      enable = lib.mkEnableOption "beta";
      peers = lib.mkOption {
        description = "Peers, by name.";
        default = { };
        type = lib.types.attrsOf (
          lib.types.submodule {
            options.address = lib.mkOption {
              description = "Address of the <peer>.";
              type = lib.types.str;
            };
          }
        );
      };
    };
  };
}
