{
    description = "Standalone SCOoOTER SoC and BlueJ debug demo";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/24.11";
        flake-utils.url = "github:numtide/flake-utils";
    };

    outputs = { self, flake-utils, nixpkgs }:
        flake-utils.lib.eachSystem ["x86_64-linux"] (system: let
            pkgs = import nixpkgs { inherit system; };
            # The latest release (0.12.0) has no RTT commands for RISC-V targets,
            # so build a pinned upstream commit instead.
            openocd = pkgs.openocd.overrideAttrs (old: {
                version = "0.12.0-unstable-2026-12-24";
                src = pkgs.fetchFromGitHub {
                    owner = "openocd-org";
                    repo = "openocd";
                    rev = "3afb6b9124348ddcf9937990b5468fbe36e496a6";
                    hash = "sha256-2cc/ZXhU6CoxI9rVBFrFtd5Thm/ZmQDdikr5HNtYkbM=";
                };
                nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.autoreconfHook ];
            });
        in {
            devShells.default = pkgs.mkShellNoCC {
                LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
                    pkgs.stdenv.cc.cc.lib
                ];
                packages = (with pkgs; [
                    gcc
                    # The wrapped compiler adds host hardening flags that are
                    # not supported when targeting bare-metal RISC-V.
                    llvmPackages.clang-unwrapped
                    llvmPackages.lld
                    llvmPackages.llvm
                    bluespec
                    gdb
                    iverilog
                    verilator
                    yosys
                ]) ++ [ openocd ];
            };
        });
}
