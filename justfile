fmt:
    yamlfmt

gen:
    sublime-theme-yml.py -i ./bat-yume.yml -o ./themes/yume.tmTheme

test: gen
    cp -f ./themes/yume.tmTheme "$(bat --config-dir)/themes/yume.tmTheme"
    bat cache --build
