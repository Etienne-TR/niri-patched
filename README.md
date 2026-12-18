# niri-patched

niri (nixpkgs) avec un patch : un clic milieu sur une fenêtre dans l'overview la ferme.
Non supporté upstream (voir niri-wm/niri discussions #3611 et #1534).

- `nix build .#default` construit le paquet.
- Un workflow GitHub construit niri et l'envoie dans un cache Cachix, pour que la machine qui
  l'utilise ne le recompile pas. Le `flake.lock` de ce dépôt est mis à jour chaque lundi soir.
