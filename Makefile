# Mak, release. Tauri apps.
#
# ── macOS App Store ────────────────────────────────────────────────────────
# make asmacos         — full pipeline: build → sign → upload
# make asmacos-build   — tauri build only (universal, App Store config)
# make asmacos-sign    — sign the .app into a .pkg
# make asmacos-upload  — upload the .pkg to App Store Connect
#
# ── Android Play Store ─────────────────────────────────────────────────────
# make android          — full pipeline: clean → init → icons → override → keystore → build
# make android-clean    — rm -rf src-tauri/gen/android
# make android-init     — cargo tauri android init
# make android-icons    — pnpm gim
# make android-override — copy gen-override/android into gen/android
# make android-keystore — patch storeFile path in keystore.properties
# make android-build    — cargo tauri android build --aab
#
# ── iOS App Store ──────────────────────────────────────────────────────────
# make asios              — full pipeline: clean → init → icons → override → build → upload
# make asios-clean        — rm -rf src-tauri/gen/apple
# make asios-init         — cargo tauri ios init
# make asios-icons        — pnpm gim
# make asios-override     — copy gen-override/apple into gen/apple
# make asios-build        — cargo tauri ios build
# make asios-upload       — xcrun altool upload
#
# ── Development ────────────────────────────────────────────────────────────
# make dev              — start the Tauri dev server
# make build            — standard debug build
# make fmt              — cargo fmt
# make lint             — clippy + tsc
# make ts               — regenerate generated.ts from Rust models
# make clean            — remove build artefacts

.PHONY: dev build \
        asmacos asmacos-build asmacos-sign asmacos-upload \
        asios asios-clean asios-init asios-icons asios-override asios-build asios-upload \
        android android-clean android-init android-icons android-override android-keystore android-build \
        fmt lint ts clean

# ── macOS App Store ────────────────────────────────────────────────────────

asmacos:
	./scripts/build-appstore.sh all

asmacos-build:
	./scripts/build-appstore.sh build

asmacos-sign:
	./scripts/build-appstore.sh sign

asmacos-upload:
	./scripts/build-appstore.sh upload

# ── Android Play Store ─────────────────────────────────────────────────────

android:
	./scripts/build-android.sh all

android-clean:
	./scripts/build-android.sh clean

android-init:
	./scripts/build-android.sh init

android-icons:
	./scripts/build-android.sh icons

android-override:
	./scripts/build-android.sh override

android-keystore:
	./scripts/build-android.sh keystore

android-build:
	./scripts/build-android.sh build

# ── iOS App Store ──────────────────────────────────────────────────────────

asios:
	./scripts/build-ios.sh all


asios-clean:
	./scripts/build-ios.sh clean

asios-init:
	./scripts/build-ios.sh init

asios-icons:
	./scripts/build-ios.sh icons

asios-override:
	./scripts/build-ios.sh override

asios-build:
	./scripts/build-ios.sh build

asios-upload:
	./scripts/build-ios.sh upload

# ── Development ────────────────────────────────────────────────────────────

dev:
	pnpm tauri dev

build:
	pnpm tauri build

fmt:
	cargo fmt --manifest-path src-tauri/Cargo.toml --all

lint:
	cargo clippy --manifest-path src-tauri/Cargo.toml --all-targets -- -D warnings
	pnpm tsc --noEmit

ts:
	pnpm ts

clean:
	cargo clean --manifest-path src-tauri/Cargo.toml
