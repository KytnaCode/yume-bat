# yume-bat

An implementation of my personal *yume* theme (Japanese for *dream*) for [bat](https://github.com/sharkdp/bat).

## Installation.

### Nix Flake

```nix
# flake.nix
{
    description = "My nix flake";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        
        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };
       
        yume-bat.url = "github:kytnacode/yume-bat"; 
    };

    outputs = {yume-bat, home-manager, nixpkgs, ...} @ inputs: let 
        system = "x86_64-linux";
        pkgs = nixpkgs.legacyPackages.${system};
    in {
        # As a standalone home manager configuration.
        homeConfigurations.diana-cavendish = home-manager.lib.homeManagerConfiguration {
            inherit pkgs system;

            modules = [
                ./home.nix
            ];

            extraSpecialArgs = {
                inherit inputs;
            };
        };

        # As a NixOS module.
        nixosConfigurations.my-system = nixpkgs.lib.nixosSystem {
            inherit system;

            modules = [
                home-manager.nixosModules.home-manager
                ./home.nix
            ];

            specialArgs = {
                inherit inputs;
            };
        };
    };
}
```

#### With Home Manager Module 

```nix
# home.nix
{inputs, ...}: {
    programs.bat = {
        enable = true;
        themes = [
            inputs.yume-bat.batThemes.default
        ];
        config = {
            theme = "yume";
        };
    };
}
```

#### Without Home Manager Module

```nix
# home.nix
{inputs, ...}: {
    xdg.configFile."bat/themes/yume.tmTheme".source = inputs.batThemeFiles.default;
}
```

### Manually

Clone the repository.

```sh
git clone https://github.com/kytnacode/yume-bat
```

Copy `.tmTheme` file into bat themes directory.

```sh
cp ./yume-bat/themes/yume.tmTheme "$(bat --config-dir)/themes/yume.tmTheme"
```

## Usage

Don't forget to rebuild bat's cache.

```sh
bat cache --build
```

Set theme to `yume` from command line:

```sh
bat --theme yume <file>
```

Or set it in your configuration file.

```sh
# ~/.config/bat/config
--theme=yume
```

## Development.

Bat uses sublime's old verbose XML theme syntax and I didn't feel like writing it by hand, so I created 
[sublime-theme-yml](https://github.com/KytnaCode/sublime-theme-yml) for generating `.tmTheme` files from YAML.

The theme's source resides in [bat-yume.yml](bat-yume.yml), `themes/yume.tmTheme` is automatically generated
by the `gen` recipe (or running `sublime-theme-yml.py -i bat-yume.yml -o themes/yume.tmTheme`) and
shouldn't be manually edited.

## License.

See [LICENSE.txt](LICENSE.txt).
