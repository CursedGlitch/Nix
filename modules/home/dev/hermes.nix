{ pkgs, inputs, config, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █ █ █▀▀ █▀█ █▀█▀█ █▀▀ █▀▀      █▀█ █▀▀ █▀▀ █▀▄█ ▀█▀
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      █▀▓ ▓▀  ▓▀▄ █   ▓ ▓▀  ▀▀▓      █▀▓ ▓░█ ▓▀  █  ▓  ▓░
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀ ▀ ▀▀▀ ▀ ▀ ▀   ▀ ▀▀▀ ▀▀▀      ▀ ▀ ▀▀▀ ▀▀▀ ▀  ▀  ▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  modelProvider = "openrouter";
  defaultModel = "deepseek/deepseek-chat";

  # Main Configuration
  hermesConfig = {
    _config_version = 46;
    model = {
      provider = modelProvider;
      default = defaultModel;
      streaming = true;
    };
    # ── Extra Providers ──
    providers.sandbase = {
      api = "https://api.sandbase.ai/v1";
      key_env = "SANDBASE_API_KEY";
      transport = "chat_completions";
      default_model = "deepseek/deepseek-v4.1-flash";
      context_length = 131072;
    };
    fallback_providers = [
      {
        provider = "custom:sandbase";
        model = "deepseek/deepseek-v4.1-flash";
      }
    ];
    updates.check = false;

    approvals = {
      mode = "manual";
      deny = [ "rm -rf /*" "*mkfs*" "dd if=* of=/dev/*" ];
    };
    quick_commands = {
      disk = {
        type = "exec";
        command = "df -h /";
      };
      nixgc = {
        type = "exec";
        command = "nix-collect-garbage --delete-older-than 7d";
      };
    };

    # Interface
    display = {
      interface = "tui";
      # Skins: default, ares, mono, slate, daylight, poseidon, sisyphus, charizard
      skin = "poseidon";
      tui_native = true;
      show_reasoning = true;
    };
  };

in
{
  # ── Secrets ──
  sops.templates."hermes.env".content = ''
    OPENROUTER_API_KEY=${config.sops.placeholder.openrouter_api_key}
    SANDBASE_API_KEY=${config.sops.placeholder.sandbase_api_key}
  '';

  home.packages = [ inputs.hermes-agent.packages.${pkgs.stdenv.hostPlatform.system}.default ];

  # ── Configuration ──
  home.file = {
    ".hermes/config.yaml".source = (pkgs.formats.yaml { }).generate "hermes-config.yaml" hermesConfig;
    ".hermes/.env".source = config.lib.file.mkOutOfStoreSymlink config.sops.templates."hermes.env".path;
    ".hermes/SOUL.md".text = ''
      - Responde siempre en español, claro y directo.
      - Explica decisiones técnicas breves, sin relleno.
      - Muestra comandos completos, no fragmentos.
      - Antes de proponer un commit, enseña el diff.
    '';
  };
}
