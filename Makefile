.PHONY: build bundle run clean

APP_NAME = SuperVibe
APP_BUNDLE = .bundle/$(APP_NAME).app

build:
	swift build -c release

bundle: build
	@BIN_PATH=$$(swift build -c release --show-bin-path) && \
	rm -rf $(APP_BUNDLE) && \
	mkdir -p $(APP_BUNDLE)/Contents/MacOS && \
	mkdir -p $(APP_BUNDLE)/Contents/Resources && \
	cp "$$BIN_PATH/$(APP_NAME)" $(APP_BUNDLE)/Contents/MacOS/ && \
	cp Info.plist $(APP_BUNDLE)/Contents/ && \
	if [ -d "$$BIN_PATH/SuperVibe_SuperVibe.bundle" ]; then \
		cp -R "$$BIN_PATH/SuperVibe_SuperVibe.bundle" $(APP_BUNDLE)/Contents/Resources/; \
	fi && \
	echo "APPL????" > $(APP_BUNDLE)/Contents/PkgInfo && \
	xattr -cr $(APP_BUNDLE) 2>/dev/null || true && \
	codesign --force --sign - $(APP_BUNDLE) && \
	echo "Built & signed $(APP_BUNDLE)"

run: build
	@BIN_PATH=$$(swift build -c release --show-bin-path) && \
	"$$BIN_PATH/$(APP_NAME)"

debug:
	swift build
	@BIN_PATH=$$(swift build --show-bin-path) && \
	"$$BIN_PATH/$(APP_NAME)"

clean:
	swift package clean
	rm -rf .bundle
