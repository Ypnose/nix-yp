{
  lib,
  stdenv,
  fetchFromGitHub,
  makeWrapper,
  mksh,
  coreutils-full,
  findutils
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "wswsh";
  version = "20261125";

  src = fetchFromGitHub {
    owner = "Ypnose";
    repo = "wswsh";
    rev = "00e50e8e31206f1c26c29bf1f6c66f1af0876300";
    hash = "sha256-eg9a0ZPvZ1rcijgkJxQxYOxN8A55mcq37FFp0rFp6PQ=";
  };

  dontConfigure = true;
  dontBuild = true;

  nativeBuildInputs = [ makeWrapper ];

  buildInputs = [ mksh ];

  installPhase = ''
    runHook preInstall

    install -Dm 0755 wswsh "$out/bin/wswsh"
    wrapProgram "$out/bin/wswsh" \
      --prefix PATH : "${lib.makeBinPath [ coreutils-full findutils ]}"

    runHook postInstall
  '';

  meta = {
    description = "Static website script using shell";
    homepage = "https://github.com/Ypnose/wswsh";
    platforms = lib.platforms.all;
    license = lib.licenses.bsd3;
    mainProgram = "wswsh";
  };
})
