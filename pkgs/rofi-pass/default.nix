{
  lib,
  stdenv,
  fetchFromGitHub,
  makeBinaryWrapper,
  coreutils,
  util-linuxMinimal,
  gnugrep,
  libnotify,
  pwgen,
  findutils,
  gawk,
  gnused,
  rofi,
  pass,
  pass-wayland,
  wl-clipboard,
  wtype,
  xclip,
  xdotool,
  xset,
  setxkbmap,
  backend ? "wayland",
}:

assert lib.assertOneOf "backend" backend [
  "wayland"
  "x11"
];

let
  isWayland = backend == "wayland";
  passWithOtp = (if isWayland then pass-wayland else pass).withExtensions (ext: [ ext.pass-otp ]);
in
stdenv.mkDerivation (finalAttrs: {
  pname = "rofi-pass-${backend}";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "yvnth";
    repo = "rofi-pass";
    tag = finalAttrs.version;
    hash = "sha256-NcWPpuj9GEqhMh/qr0TxqAVbHJLq+s0qYTLPhd+kGSY=";
  };

  nativeBuildInputs = [ makeBinaryWrapper ];

  dontBuild = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 rofi-pass.sh $out/bin/rofi-pass

    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/bin/rofi-pass \
      --prefix PATH : "${
        lib.makeBinPath (
          [
            coreutils
            util-linuxMinimal
            gnugrep
            libnotify
            pwgen
            findutils
            gawk
            gnused
            rofi
            passWithOtp
          ]
          ++ (
            if isWayland then
              [
                wl-clipboard
                wtype
              ]
            else
              [
                xclip
                xdotool
                xset
                setxkbmap
              ]
          )
        )
      }" \
      --set-default ROFI_PASS_BACKEND ${if isWayland then "wtype" else "xdotool"} \
      --set-default ROFI_PASS_CLIPBOARD_BACKEND ${if isWayland then "wl-clipboard" else "xclip"}
  '';

  meta = {
    description = "rofi frontend for pass";
    homepage = "https://github.com/yvnth/rofi-pass";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
    mainProgram = "rofi-pass";
  };
})
