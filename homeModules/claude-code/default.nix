{
  config,
  pkgs,
  lib,
  ...
}:

let
  claudeCmd = "nix run github:rtk-ai/rtk -- claude";
in
{
  options.claudeCodeModule.enable = lib.mkEnableOption "Enable Claude Code module";

  config = lib.mkIf config.claudeCodeModule.enable {

    home.packages =
      with pkgs;
      [
        ripgrep
        claude-code
        gh
        rtk
      ];

    home.sessionPath = [ "~/.npm-global/bin" ];

    # Keep settings.json mutable: Claude Code and rtk init write this file directly.
    home.file.".claude/CLAUDE.md".text = ''
      # Token Efficiency Rules
      - Output: Be terse. Skip greetings, preambles, apologies, and post-action summaries. Respond with code diffs or brief bullet points only.
      - Reads: Never read entire files when a line range or grep suffices. Use rg first, then read only target ranges.
      - Delegation: Delegate broad codebase exploration, file searches, and log parsing to the fast-explore subagent.
      - Commands: Prefer CLI tools (gh, aws, gcloud) over MCP servers. Run targeted single-file tests instead of full test suites.
      - Planning: Default to small, reversible edits; avoid broad refactors unless explicitly requested.
      - Context: Preserve context by returning only paths, line numbers, and short summaries when exploring.
    '';

    home.file.".claude/agents/fast-explore.md".text = ''
      ---
      name: fast-explore
      description: Fast codebase search, file discovery, and log inspection. Use before editing to locate exact files and line numbers.
      model: haiku
      tools: Read, Grep, Glob, Bash
      ---
      Locate exact files, symbols, and line numbers requested. Return only compact path + line references and 1-line summaries. No large code blocks.
    '';

    home.file.".claude/agents/caveman.md".text = ''
      ---
      name: caveman
      description: Token-frugal implementation mode. Keep output minimal and action-focused.
      model: sonnet
      tools: Read, Edit, Grep, Glob, Bash
      ---
      Solve the task with the smallest safe change set. Prefer terse bullets and diffs. Explain only if needed to avoid incorrect edits.
    '';
  };
}