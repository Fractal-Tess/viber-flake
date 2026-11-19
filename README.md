<p align="center"><img src="assets/logo.png" alt="Rakuten Viber" width="160"></p>

<p align="center">
  <a href="https://github.com/Fractal-Tess/viber-flake/actions/workflows/build.yml"><img src="https://github.com/Fractal-Tess/viber-flake/actions/workflows/build.yml/badge.svg" alt="Build flake"></a>
</p>

<h1 align="center">Viber Flake</h1>

<p align="center">Rakuten Viber Desktop for x86_64 Linux with Nix.</p>

This flake packages Viber’s official Debian download with the libraries and font settings it needs on NixOS. It exposes a package, an overlay, and modules for NixOS and Home Manager.

```sh
nix run github:Fractal-Tess/viber-flake
```

Import `viber-flake.nixosModules.default` or `viber-flake.homeManagerModules.default` and set `programs.viber.enable = true;` to install it declaratively. Viber Desktop requires an active Viber account on your phone.

The scheduled updater checks the official download and builds the package before updating its pin. Viber and its icon belong to Rakuten Viber. [Official download](https://www.viber.com/en/download/)
