mkdir -p "$HOME/Pictures/Wallpapers"
ln -sf "$out/shell/assets/images"/* "$HOME/Pictures"/Wallpapers

mkdir -p "$HOME/.local/share/icons/illogical-impulse/"
ln -sf "$out/shell/assets/icons"/* "$HOME/.local/share/icons/illogical-impulse/"

exec quickshell -p "$out/shell/shell.qml"
