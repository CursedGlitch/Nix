{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀▀ █▀▄█    █▀▀ █▀█ █▀▄ █▀▀
# █ ▓ ▓▀  ▓▀  █  ▓    ▓░  █ ▓ █ ▓ ▓▀
# ▀▀▀ ▀   ▀▀▀ ▀  ▀    ▀▀▀ ▀▀▀ ▀▀  ▀▀▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────

let
  # Main configuration
  opencodeConfig = {
    "$schema" = "https://opencode.ai/config.json";
    # Default AI model
    model = "opencode/deepseek-v4.1-flash-free";
    update = "disable";
    # External model providers
    providers.openrouter = {
      name = "OpenRouter";
    };
    formatter = true;

    experimental.todo = true;

    # Define security permission rules
    permissions = [
      {
        action = "shell";
        resource = "git push *";
        effect = "ask";
      }
      {
        action = "shell";
        resource = "sudo *";
        effect = "ask";
      }
      {
        action = "shell";
        resource = "rm -rf *";
        effect = "ask";
      }
    ];
    # Define custom slash commands
    commands = {
      review = {
        description = "Revisa el diff actual";
        template = "Revisa los cambios actuales: errores, casos borde y tests faltantes.";
      };
      test = {
        description = "Ejecuta las pruebas del proyecto";
        template = "Detecta el runner del proyecto y ejecuta sus tests. Resume fallos.";
      };
    };
  };

  # CLI user interface configuration
  cliConfig = {
    "$schema" = "https://opencode.ai/v2/cli.json";
    theme.name = "tokyonight";
    session = {
      sidebar = "hide";
      scrollbar = false;
      thinking = "show";
      markdown = "rendered";
      grouping = "auto";
    };
    # Configure session tab appearance
    tabs = {
      indicators = "status";
      layout = "horizontal";
    };
    diffs.view = "auto";
    attention.sound = true;
    terminal.title = true;
  };

in
{
  home.packages = [ pkgs.opencode ]; 
  
  # ── Configuration Directory ──
  xdg.configFile = {
    "opencode/opencode.json" = {
      text = builtins.toJSON opencodeConfig;
      force = true;
    };
    "opencode/cli.json" = {
      text = builtins.toJSON cliConfig;
      force = true;
    };

    "opencode/AGENTS.md" = {
      text = ''
        - Responde siempre en español, claro y directo.
        - Explica decisiones técnicas breves, sin relleno.
        - Muestra comandos completos, no fragmentos.
        - Antes de proponer un commit, enseña el diff.
      '';
      force = true;
    };

    "opencode/agents/reviewer.md" = {
      text = ''
        ---
        description: Revisa cambios sin modificarlos
        mode: subagent
        permissions:
          - action: edit
            resource: "*"
            effect: deny
          - action: shell
            resource: "*"
            effect: deny
        ---
        Revisa los cambios actuales. Lista hallazgos por severidad con archivo y línea.
      '';
      force = true;
    };
  };
}
