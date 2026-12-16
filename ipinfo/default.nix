{
  lib,
  fetchFromGitHub,
  buildGoModule
}:

buildGoModule {
  pname = "ipinfo";
  version = "20261216";

  src = fetchFromGitHub {
    owner = "Ypnose";
    repo = "gools";
    rev = "1545bd5ee85d974d24389ac9f37b663db1139139";
    hash = "sha256-PiKuGrQgzRztJw3FgVpF1ZS2D3DQuJZeYvWxUEtQt8o=";
  };

  vendorHash = null;

  modRoot = "ipinfo";

  ldflags = [ "-s" "-w" ];

  meta = {
    description = "Simple tool to gather information from IPinfo.io";
    homepage = "https://github.com/Ypnose/gools";
    platforms = lib.platforms.unix;
    license = lib.licenses.bsd3;
    mainProgram = "ipinfo";
  };
}
