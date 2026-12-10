{
  lib,
  rustPlatform,
  fetchFromGitHub,
  versionCheckHook,
  nix-update-script,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "bedside";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "theontho";
    repo = "bedside";
    tag = "v${finalAttrs.version}";
    hash = "sha256-CfAb8cg8VWH4DBkaEprr5XwgA18WaNXytJ4AkB43brk=";
  };

  cargoHash = "sha256-ayQaDcSccOcry/DR/xI5M1dt3W7sKpfKNHBM60GnO5Y=";

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Top-style system monitor with history, a fleet view and a read-only API";
    homepage = "https://theontho.github.io/bedside/";
    changelog = "https://github.com/theontho/bedside/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    mainProgram = "bedside";
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    maintainers = with lib.maintainers; [ theontho ];
  };
})
