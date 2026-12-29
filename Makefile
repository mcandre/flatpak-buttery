APP_ID     = com.github.mcandre.buttery
BUILD_DIR  = .flatpak-builder
REPO_DIR   = repo
EXPORT_DIR = build

.PHONY: all build install run clean lint validate

all: build

build:
	flatpak-builder --force-clean --ccache --repo=$(REPO_DIR) $(BUILD_DIR) $(APP_ID).yaml

install: build
	flatpak-builder --user --install --force-clean $(BUILD_DIR) $(APP_ID).yaml

run:
	flatpak run $(APP_ID)

validate:
	flatpak-builder --show-manifest $(APP_ID).yaml
	appstream-util validate $(APP_ID).metainfo.xml

clean:
	rm -rf $(BUILD_DIR) $(REPO_DIR) $(EXPORT_DIR) .flatpak-builder
