{
  description = "Japanese law encoded in Lean 4, with the IR contract, the reference interpreter and the encoding agents";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    crane.url = "github:ipetkov/crane";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, flake-utils, crane, rust-overlay }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ rust-overlay.overlays.default ];
        };
        toolchain = pkgs.rust-bin.stable.latest.minimal.override {
          extensions = [ "clippy" "rustfmt" ];
        };
        craneLib = (crane.mkLib pkgs).overrideToolchain toolchain;

        # The Lean build: compiles the library and every encoding, runs the
        # tests (`decide` cases, theorems, linters, axiom checks) and writes
        # corpus.json, the export everything downstream reads.
        corpus = pkgs.stdenv.mkDerivation {
          name = "hourei-corpus";
          # Without a local build's .lake: this repository is SHA-256, which
          # nix's git fetcher cannot read, so the flake is used as `path:.`,
          # and that copies untracked files too.
          src = pkgs.lib.cleanSourceWith {
            src = ./lean;
            filter = path: _: baseNameOf path != ".lake";
          };
          nativeBuildInputs = [ pkgs.lean4 ];
          buildPhase = ''
            export HOME=$TMPDIR
            lake build
          '';
          installPhase = ''
            mkdir -p $out
            cp .lake/build/corpus.json $out/
            # The made-up statute with a history that the view tests run on.
            cp .lake/build/fixture.json $out/
          '';
        };

        src = craneLib.cleanCargoSource ./.;
        args = {
          inherit src;
          strictDeps = true;
          pname = "hourei";
          version = "0.1.0";
        };
        deps = craneLib.buildDepsOnly args;
        agents = craneLib.buildPackage (args // {
          pname = "horei-agents";
          cargoArtifacts = deps;
          cargoExtraArgs = "-p horei-agents";
          # The differential tests need the corpus; they run in checks.rust.
          doCheck = false;
        });
      in {
        packages = {
          inherit corpus;
          default = corpus;
          horei-agents = agents;
        };

        checks = {
          lean = corpus;
          # The interpreter agrees with Lean on every #vector, and every rule
          # has a form.
          rust = craneLib.cargoTest (args // {
            cargoArtifacts = deps;
            HOREI_CORPUS = "${corpus}/corpus.json";
          });
          clippy = craneLib.cargoClippy (args // {
            cargoArtifacts = deps;
            cargoClippyExtraArgs = "--all-targets -- --deny warnings";
          });
          fmt = craneLib.cargoFmt args;
        };

        devShells.default = pkgs.mkShell {
          packages = [ pkgs.lean4 toolchain pkgs.python3 pkgs.curl pkgs.jq ];
          shellHook = ''
            echo "lean: $(lean --version 2>/dev/null || echo unavailable)"
            echo "Lean project: ./lean (lake build)   Rust: cargo test   All: nix flake check"
          '';
        };
      });
}
