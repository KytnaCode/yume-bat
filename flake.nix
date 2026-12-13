{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    sublime-theme-yml = {
      url = "github:kytnacode/sublime-theme-yml";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    sublime-theme-yml,
    ...
  }: let
    systems = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
    eachSystem = f: nixpkgs.lib.genAttrs systems (system: f (import nixpkgs {inherit system;}));
  in {
    devShells = eachSystem (pkgs: {
      default = pkgs.mkShellNoCC {
        buildInputs = with pkgs; [
          sublime-theme-yml.packages.${pkgs.stdenv.hostPlatform.system}.default
          yamlfmt
          bat
          just
        ];
      };
    });

    # Home Manager module compatible.
    batThemes = rec {
      default = yume-bat;

      yume-bat = {
        src = self;
        file = "themes/yume.tmTheme";
      };
    };

    # Direct file.
    batThemeFiles = rec {
      default = yume-bat;

      yume-bat = self + "/themes/yume.tmTheme";
    };
  };
}
