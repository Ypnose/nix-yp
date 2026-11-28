{
  lib,
  fetchFromGitHub,
  buildGoModule
}:

buildGoModule {
  pname = "csvview";
  version = "20261127";

  src = fetchFromGitHub {
    owner = "Ypnose";
    repo = "gools";
    rev = "a41c3ec30b16f89e52e6d5827d845d0f2e030eae";
    hash = "sha256-XybjnlKijiMjgSov9P4//4fjrCGMW8RqvSKoCB8Hfqk=";
  };

  vendorHash = "sha256-MX9kDTH1hTb4P8YHhqWzfRi18zog2kwxZmePuK6162Y=";

  modRoot = "csvview";

  ldflags = [ "-s" "-w" ];

  meta = {
    description = "Simple tool to view and edit CSV files";
    homepage = "https://github.com/Ypnose/gools";
    platforms = lib.platforms.unix;
    license = lib.licenses.bsd3;
    mainProgram = "csvview";
  };
}
