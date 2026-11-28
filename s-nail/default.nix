{
  lib,
  stdenv,
  fetchurl,
  perl,
  ncurses,
  openssl,
  libidn2
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "s-nail";
  version = "14.9.25";

  src = fetchurl {
    url = "https://www.sdaoden.eu/downloads/s-nail-${finalAttrs.version}.tar.xz";
    hash = "sha256-IP8FW+mCm2nUbrxADf5RakDSh9fOgQx0NV1r3Boo2Kk=";
  };

  nativeBuildInputs = [ perl ];
  buildInputs = [ ncurses openssl libidn2 ];

  strictDeps = true;
  dontConfigure = true;
  enableParallelBuilding = true;

  buildPhase = ''
    runHook preBuild

    make config \
      OPT_GSSAPI=no \
      OPT_POP3=no \
      VAL_PAGER=less \
      VAL_PREFIX=/ \
      VAL_SYSCONFDIR=/etc \
      VAL_MAIL=/var/spool/mail
    make build

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    make DESTDIR="$out" packager-install

    runHook postInstall
  '';

  meta = {
    description = "Environment for sending and receiving mail";
    homepage = "https://www.sdaoden.eu/code.html#s-mailx";
    platforms = lib.platforms.unix;
    license = lib.licenses.isc;
    mainProgram = "s-nail";
  };
})
