# The builds, as plain Nix (no flake: this repository uses SHA-256 object
# IDs, which flakes' git fetcher cannot read, so everything here takes its
# source from the working tree).
#
#   nix-build -A corpus          the Lean build and its export
#   nix-build -A lean4           the Lean toolchain it uses
#   nix-build -A site-data       the explorer's data (fails on a citation with no element)
#   nix-build -A checks          every check (-A checks.views for one)
#   nix-build -A horei-site      / horei-agents: the programs
#   nix-build -A lint            formatting and lint (nix/lint.sh), also the
#                                pre-commit hook (.githooks) and a CI job
#
# To move a pin, change its revision and set its hash from
# `nix-prefetch-url --unpack <url>` (or build once with an empty hash and
# take the one the error reports).
{
  system ? builtins.currentSystem,
  # A directory holding corpus.json and fixture.json from a `lake build` run
  # outside Nix, used instead of building the corpus here. CI passes one: it
  # keeps Lake's build directory between runs, so only changed modules (and
  # what imports them) are rebuilt, where this derivation rebuilds everything
  # whenever anything under lean/ changes.
  prebuiltCorpus ? null,
}:
let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/c555305170f8bdcc9d420912c04cdf3d6d61d08c.tar.gz";
    sha256 = "sha256-P2MPChVGraSc3Lt8RCUpTwu07reSinLxqmVV/rzq2io=";
  };
  crane = builtins.fetchTarball {
    url = "https://github.com/ipetkov/crane/archive/5b11710bb76ad7a97764dc630775a89d34d8c019.tar.gz";
    sha256 = "sha256-YWX0RjFUUEPLpV0YAtHc9YNWkcR8Y7RDJ97E5Dmo5gE=";
  };
  pkgs = import nixpkgs { inherit system; };
  lib = pkgs.lib;
  # nixpkgs' Rust toolchain.
  craneLib = import crane { inherit pkgs; };

  # The Lean build: compiles the library and every encoding, runs the tests
  # (`decide` cases, theorems, linters, axiom checks) and writes corpus.json,
  # the export everything downstream reads.
  corpus =
    if prebuiltCorpus != null then
      pkgs.runCommand "hourei-corpus" { } ''
        mkdir $out
        cp ${prebuiltCorpus}/corpus.json ${prebuiltCorpus}/fixture.json $out/
      ''
    else
      builtCorpus;
  builtCorpus = pkgs.stdenv.mkDerivation {
    name = "hourei-corpus";
    # Without a local build's .lake or nosync/.
    src = lib.cleanSourceWith {
      src = ./lean;
      filter = path: _: baseNameOf path != ".lake" && baseNameOf path != "nosync";
    };
    nativeBuildInputs = [ pkgs.lean4 ];
    buildPhase = ''
      export HOME=$TMPDIR
      lake build
    '';
    installPhase = ''
      mkdir -p $out
      cp nosync/build/corpus.json $out/
      # The made-up statute with a history that the view tests run on.
      cp nosync/build/fixture.json $out/
    '';
  };

  # Only what Cargo reads: a directory elsewhere in the checkout (even one
  # whose files the Cargo filter drops, such as CI's Lake build directory)
  # would otherwise change the source and so every Rust derivation.
  src = craneLib.cleanCargoSource (
    lib.fileset.toSource {
      root = ./.;
      fileset = lib.fileset.unions [
        ./Cargo.toml
        ./Cargo.lock
        ./crates
      ];
    }
  );
  args = {
    inherit src;
    strictDeps = true;
    pname = "hourei";
    version = "0.1.0";
  };
  deps = craneLib.buildDepsOnly args;
  agents = craneLib.buildPackage (
    args
    // {
      pname = "horei-agents";
      cargoArtifacts = deps;
      cargoExtraArgs = "-p horei-agents";
      # The differential tests need the corpus; they run in checks.rust.
      doCheck = false;
    }
  );
  site = craneLib.buildPackage (
    args
    // {
      pname = "horei-site";
      cargoArtifacts = deps;
      cargoExtraArgs = "-p horei-site-cli";
      doCheck = false;
    }
  );
  # The explorer's data for the corpus: what CI publishes. Generating it fails
  # when a citation matches no element of its snapshot.
  siteData = pkgs.runCommand "hourei-site-data" { nativeBuildInputs = [ site ]; } ''
    horei-site generate --corpus ${corpus}/corpus.json --snapshots ${./snapshots} --out $out
  '';

  lint = import ./nix/lint.nix { inherit pkgs; };

  checks = {
    lean = corpus;
    site = siteData;
    # Amendments and bills, on the made-up statute: every view gets its own
    # data (search index and declaration pages included), and every citation
    # resolves in the text of the revision the view names.
    views = pkgs.runCommand "hourei-views-check" { nativeBuildInputs = [ site ]; } ''
      horei-site generate --corpus ${corpus}/fixture.json \
        --snapshots ${./lean/Fixture/snapshots} --out $out
      test -f "$out/view/令和六年改正/index.json"
      test -f "$out/view/令和六年改正/search/root.json"
      test -f "$out/view/令和六年改正/decls/root.json"
      test ! -e "$out/corpus.json"
    '';
    # The interpreter agrees with Lean on every #vector, every rule has a
    # form, and the fixture's citations name elements of its snapshots.
    rust = craneLib.cargoTest (
      args
      // {
        cargoArtifacts = deps;
        HOREI_CORPUS = "${corpus}/corpus.json";
        HOREI_FIXTURE_SNAPSHOTS = "${./lean/Fixture/snapshots}";
      }
    );
    clippy = craneLib.cargoClippy (
      args
      // {
        cargoArtifacts = deps;
        cargoClippyExtraArgs = "--all-targets -- --deny warnings";
      }
    );
  };
in
{
  inherit corpus lint;
  # The Lean toolchain the corpus is built with, for CI's `lake build`.
  inherit (pkgs) lean4;
  site-data = siteData;
  horei-agents = agents;
  horei-site = site;
  # Every check, as one thing to build; each is also an attribute of it.
  checks = lib.extendDerivation true checks (
    pkgs.linkFarm "hourei-checks" (lib.mapAttrsToList (name: path: { inherit name path; }) checks)
  );
  shell = pkgs.mkShell {
    packages = [
      pkgs.lean4
      pkgs.cargo
      pkgs.rustc
      pkgs.clippy
      pkgs.python3
      pkgs.curl
      pkgs.jq
      lint
    ];
    shellHook = ''
      # Format and lint on commit (.githooks/pre-commit).
      if git rev-parse --git-dir >/dev/null 2>&1; then
        git config core.hooksPath .githooks
      fi
      echo "lean: $(lean --version 2>/dev/null || echo unavailable)"
      echo "Lean project: ./lean (lake build)   Rust: cargo test   All: nix-build -A checks"
    '';
  };
}
