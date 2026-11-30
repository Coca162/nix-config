{
  types,
  promise,
  # assertions,
  ...
}: {
  inputs = {
    mkWrapper.from = {parent}: parent.mkWrapper;
    nixpkgs.from = {parent}: parent.nixpkgs;
  };

  options = {
    settings = {
      type = types.attrs;
      description = ''
        Settings to be injected into the wrapped package's `config.toml`.

        See the [documentation](https://github.com/InputUsername/rescrobbled#configuration) for valid options.

        Disjoint with the `configFile` option.
      '';
    };
    configFile = {
      type = types.pathLike;
      description = ''
        `config.toml` file to be injected into the wrapped package.

        See the [documentation](https://github.com/InputUsername/rescrobbled#configuration) for syntax and valid options.

        Disjoint with the `settings` option.
      '';
    };

    package = {
      type = types.derivation;
      default = promise ({inputs}: inputs.nixpkgs.pkgs.rescrobbled);
      description = "The rescrobbled package to be wrapped.";
    };
  };

  # assertions = [
  #   (assertions.disjoint "settings" "configFile")
  # ];

  inputs.mkWrapper.options = promise (
    {
      options,
      inputs,
    }: let
      inherit (inputs.nixpkgs.pkgs) formats;
      generator = formats.toml {};
    in {
      inherit (options) package;
      symlinks = {
        "$out/rescrobbled/config.toml" =
          if options ? configFile
          then options.configFile
          else if options ? settings
          then generator.generate "rescrobbled-config.toml" options.settings
          else null;
      };
      environment = {
        RESCROBBLED_CONFIG = "$out/rescrobbled/config.toml";
      };
    }
  );

  result = promise ({results}: results.mkWrapper);

  meta = {
    maintainers = ["coca"];
  };
}
