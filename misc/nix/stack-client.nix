{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, extra-cmake-modules
, sqlite, libsecret, libre-graph-api-cpp-qt-client
, kdsingleapplication, kdePackages, ninja }:

with lib;

stdenv.mkDerivation (finalAttrs: {
  pname = "stack-client";
  version = "v6.0.2";

  src = ../../.;

  cmakeFlags = [ "-G Ninja" ];

  nativeBuildInputs = [
    pkg-config
    cmake
    kdePackages.extra-cmake-modules
    kdePackages.qttools
    kdePackages.wrapQtAppsHook
    ninja
  ];
  buildInputs = [
    sqlite
    libsecret
    kdePackages.qtbase
    kdePackages.qtkeychain
    libre-graph-api-cpp-qt-client
    kdsingleapplication
  ];
})
