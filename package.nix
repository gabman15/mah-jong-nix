{
  stdenv,
  perl,
  pkg-config,
  pkgs
}:
stdenv.mkDerivation {
  pname = "xmj";
  version = "1.17.2";
  src = fetchTarball {
    url = "https://mahjong.julianbradfield.org/Source/mj-1.17.2-src.tar.gz";
    sha256 = "sha256:1a60r46kp0g4g05w28kw3i8i7cv53p0212jq6cm34xpvrq9bdnik";
  };

  buildInputs = [
    perl
    pkg-config
    pkgs.gtk2
  ];

  installPhase = ''
    mkdir -p $out/bin
    mv xmj $out/bin
    mv mj-server $out/bin
    mv mj-player $out/bin
  '';
}
