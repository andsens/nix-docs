# Current values for the fixture options, in the shape buildModuleDocsDir takes
{
  "fixture.alpha.enable" = {
    value = true;
    changed = true;
  };
  "fixture.alpha.name" = {
    value = "alpha";
  };
  "fixture.alpha.settings" = {
    value = {
      first = 1;
      second = 5;
    };
    changed = true;
  };
  "fixture.alpha.path" = {
    value = [ "/var/lib/a-rather-long-directory-name/without-any-whitespace/in-it" ];
  };
  "fixture.alpha.files" = {
    value = [
      ./module.nix
      ./.
    ];
    changed = true;
  };
  "fixture.beta.enable" = {
    value = false;
  };
}
