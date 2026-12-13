# yume-bat

An implementation of my personal *yume* theme (Japanese for *dream*) for [bat](https://github.com/sharkdp/bat).

## Installation.

Copy `.tmTheme` file in bat themes directory.

```sh
cp ./themes/yume.tmTheme "$(bat --config-dir)/themes/yume.tmTheme"
```

Don't forget to rebuild bat's cache.

```sh
bat cache --build
```

Set theme to `yume` in your configuration file or use it with:

```sh
bat --theme yume <file>
```

## Development.

I didn't feel like writing the verbose plist XML syntax, so I created [sublime-theme-yml](https://github.com/KytnaCode/sublime-theme-yml) for writing sublime `.tmTheme` files in YAML.

The theme's source resides in [bat-yume.yml](bat-yume.yml), `themes/yume.tmTheme` is automatically generated
by the `gen` recipe (or running `sublime-theme-yml.py -i bat-yume.yml -o themes/yume.tmTheme`) and
shouldn't be manually edited.

## License.

See [LICENSE.txt](LICENSE.txt).
