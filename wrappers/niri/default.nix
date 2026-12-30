{ promise, ... }: {
  options.configFiles.default = [ (builtins.toString ./config.kdl) ];
}
