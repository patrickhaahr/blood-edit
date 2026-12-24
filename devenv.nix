{ pkgs, lib, ... }:

let
  blood = pkgs.stdenv.mkDerivation rec {
    pname = "blood";
    version = "0.0.21";
    src = pkgs.fetchurl {
      url = "https://github.com/anomalyco/blood/releases/download/v${version}/blood-${version}-linux-x86_64.tar.gz";
      sha256 = "d04da5052614a835d88a8b8f8e6a49d1a0351bdb8d20b0428f71d397247ab53c";
    };
    sourceRoot = ".";
    dontFixup = true;
    installPhase = ''
      mkdir -p $out/bin
      cp -r . $out/bin/
      rm -f $out/bin/env-vars
    '';
  };
  cc = pkgs.writeShellScript "blood-cc" ''
    exec ${lib.getExe pkgs.clang} \
      -B${pkgs.glibc}/lib -B${pkgs.stdenv.cc.cc}/lib/gcc/${pkgs.stdenv.hostPlatform.config}/${pkgs.stdenv.cc.cc.version} \
      -L${pkgs.glibc}/lib -L${pkgs.stdenv.cc.cc}/lib/gcc/${pkgs.stdenv.hostPlatform.config}/${pkgs.stdenv.cc.cc.version} \
      -L${pkgs.stdenv.cc.cc.lib}/lib -Wno-unused-command-line-argument \
      -Wl,-rpath,${pkgs.glibc}/lib -Wl,-dynamic-linker,${pkgs.glibc}/lib/ld-linux-x86-64.so.2 "$@"
  '';
in
{
  packages = [
    blood
    pkgs.clang
    pkgs.ffmpeg
    pkgs.git
    pkgs.just
  ];

  env.BLOOD_TOOLCHAIN = "local";
  env.BLOOD_CC = "${cc}";

  git-hooks.hooks = {
    git-file-size-guard = {
      enable = true;
      name = "git-file-size-guard";
      entry = "bash tools/git-file-size-guard";
      pass_filenames = false;
      always_run = true;
    };
    check = {
      enable = true;
      name = "just check";
      entry = "${lib.getExe pkgs.just} check";
      pass_filenames = false;
      always_run = true;
    };
  };
}
