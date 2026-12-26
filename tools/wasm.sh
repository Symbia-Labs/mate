#!/bin/sh
# Builds the engine for the browser with the toolchain rust-toolchain.toml names, which has the wasm32 target, even where
# another rust (Homebrew's) shadows it on PATH and the rustup proxies are not installed. Through `rustup run`
# the toolchain's own rust-lld finds its libLLVM; started directly, it does not.
set -e
cd "$(dirname "$0")/.."
rustup toolchain install
rust="$(sed -n 's/^channel = "\(.*\)"/\1/p' rust-toolchain.toml)"
sysroot="$(rustup run "$rust" rustc --print sysroot)"
RUSTC="$sysroot/bin/rustc" rustup run "$rust" cargo build --locked --profile wasm --target wasm32-unknown-unknown --lib
ls -l target/wasm32-unknown-unknown/wasm/chess.wasm
