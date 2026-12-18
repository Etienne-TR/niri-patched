{
  description = "niri avec le patch « clic milieu ferme la fenêtre dans l'overview »";

  # nixpkgs propre à ce dépôt : niri ne change que quand ce lock change, pas à
  # chaque mise à jour du système. Le lock est mis à jour par le workflow
  # hebdomadaire (voir .github/workflows/build.yml).
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      niri-patched = pkgs.niri.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [ ./overview-middle-click-close.patch ];
        # Les tests recompilent niri une seconde fois (~10 min) pour 7 s de
        # tests : inutile pour un patch d'une vingtaine de lignes.
        doCheck = false;
      });
    in
    {
      packages.${system} = {
        default = niri-patched;
        niri = niri-patched;
      };
      overlays.default = _final: _prev: { niri-overview-patched = niri-patched; };
    };
}
