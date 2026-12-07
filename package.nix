{ lib, stdenvNoCC, glib }:
stdenvNoCC.mkDerivation {
  pname = "gnome-shell-extension-lockscreen-clock";
  version = "51.1";
  src = lib.cleanSource ./.;
  nativeBuildInputs = [ glib ];
  dontBuild = true;
  installPhase = ''
    runHook preInstall
    destination="$out/share/gnome-shell/extensions/CustomizeClockOnLockScreen@pratap.fastmail.fm"
    mkdir -p "$destination"
    cp -r src/v-45-46-47-48-49-50/. "$destination/"
    rm -rf "$destination/.git" "$destination/tests" "$destination/flake.nix" "$destination/flake.lock"
    glib-compile-schemas --strict "$destination/schemas"
    runHook postInstall
  '';
  passthru.extensionUuid = "CustomizeClockOnLockScreen@pratap.fastmail.fm";
  meta = { license = lib.licenses.gpl3Only; platforms = lib.platforms.linux; };
}
