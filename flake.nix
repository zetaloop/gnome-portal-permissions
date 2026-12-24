{
  description = "Screen sharing and remote control permissions for GNOME";

  outputs = _: {
    overlays.default = final: prev: {
      xdg-desktop-portal-gnome = prev.xdg-desktop-portal-gnome.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [ ./xdg-desktop-portal-gnome.patch ];
      });

      gnome-control-center = prev.gnome-control-center.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [ ./gnome-control-center.patch ];
        buildInputs = old.buildInputs ++ [ final.xdg-desktop-portal-gnome ];
      });
    };
  };
}
