{
  config,
  lib,
  ...
}: {
  options.olek.darwin.fonts.enable = lib.mkEnableOption "Input Mono";

  config = lib.mkIf config.olek.darwin.fonts.enable {
    fonts.packages = [./InputMono-Regular.ttf];
  };
}
