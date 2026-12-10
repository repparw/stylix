{ lib, ... }: {
  name = "Miniflux";
  homepage = "https://miniflux.app";
  maintainers = [ lib.maintainers.repparw ];

  description = ''
    Themes Miniflux via the instance-wide stylesheet configured with
    `services.miniflux.config.CUSTOM_CSS_FILE`, applied in addition to the
    bundled theme and any per-user custom CSS. This requires Miniflux
    support for the `CUSTOM_CSS_FILE` configuration option
    ([miniflux/v2#4772](https://github.com/miniflux/v2/issues/4772)); on
    versions without it, the option is ignored by Miniflux's configuration
    parser. For the stock layout underneath, select the bundled theme
    matching Stylix's polarity (Dark or Light, Sans Serif).
  '';
}
