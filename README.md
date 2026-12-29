# flatpak-buttery: flatpak package for buttery

```sh
git clone --depth 1 https://github.com/mcandre/flatpak-buttery.git ~/src/github.com/mcandre/flatpak-buttery
cd ~/src/github.com/mcandre/flatpak-buttery
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install flathub \
    org.freedesktop.Sdk//26.08 \
    org.freedesktop.Platform//26.08 \
    org.freedesktop.Sdk.Extension.golang//26.08
make install
```
