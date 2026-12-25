{
  # flake.modules.darwin.zed = { pkgs, ... }: {
  #   homebrew.casks = [ "zed" ];
  #
  #   environment.systemPackages = with pkgs; [
  #     nixd
  #     nil
  #   ];
  # };

  # flake.modules.homeManager.zed = {
  #   programs.zed-editor = {
  #     enable = false;
  #     package = null;
  #
  #     extensions = [ "nix" ];
  #
  #     mutableUserSettings = true;
  #     userSettings = {
  #       languages.python.language_servers = [
  #         "ty"
  #         "!basedpyright"
  #         "..."
  #       ];
  #
  #       git.inline_blame.enabled = false;
  #
  #       base_keymap = "Zed";
  #
  #       which_key = {
  #         delay_ms = 500;
  #         enabled = true;
  #       };
  #
  #       collaboration_panel.button = false;
  #       outline_panel.button = false;
  #
  #       project_panel = {
  #         dock = "right";
  #         hide_hidden = true;
  #         show_diagnostics = "off";
  #         scrollbar = { };
  #         starts_open = false;
  #       };
  #
  #       terminal = {
  #         font_family = "Maple Mono NF";
  #         option_as_meta = true;
  #       };
  #
  #       title_bar = {
  #         show = "always";
  #         show_sign_in = false;
  #       };
  #
  #       completion_menu_item_kind = "symbol";
  #       completions.words_min_length = 1;
  #
  #       vim.use_system_clipboard = "on_yank";
  #
  #       toolbar = {
  #         selections_menu = false;
  #         quick_actions = false;
  #         breadcrumbs = false;
  #       };
  #
  #       scrollbar.git_diff = true;
  #       relative_line_numbers = "enabled";
  #
  #       gutter = {
  #         git_gutter_width = "default";
  #         runnables = true;
  #         line_numbers = true;
  #       };
  #
  #       show_signature_help_after_edits = true;
  #       auto_signature_help = true;
  #
  #       buffer_font_size = 14.0;
  #       buffer_font_family = "Maple Mono";
  #
  #       theme = {
  #         mode = "system";
  #         light = "Gruvbox Light Soft";
  #         dark = "Gruvbox Dark";
  #       };
  #
  #       auto_update = false;
  #       suggest_extensions = false;
  #       restore_on_startup = "launchpad";
  #
  #       session.trust_all_worktrees = true;
  #
  #       use_system_prompts = false;
  #       use_system_path_prompts = false;
  #
  #       on_last_window_closed = "quit_app";
  #       when_closing_with_no_tabs = "close_window";
  #       cli_default_open_behavior = "new_window";
  #       default_open_behavior = "new_window";
  #
  #       disable_ai = true;
  #       on_new_window = "launchpad";
  #
  #       telemetry = {
  #         anthropic_retention = false;
  #         diagnostics = false;
  #         metrics = false;
  #       };
  #
  #       vim_mode = true;
  #     };
  #
  #     mutableUserKeymaps = true;
  #     userKeymaps = [
  #       {
  #         context = "Editor";
  #         bindings = {
  #           "g f" = "editor::Format";
  #         };
  #       }
  #       {
  #         context = "(VimControl && !menu) || (!Editor && !Terminal)";
  #         bindings = {
  #           "shift-l" = "vim::GoToTab";
  #         };
  #       }
  #       {
  #         context = "(VimControl && !menu) || (!Editor && !Terminal)";
  #         unbind = {
  #           "g t" = "vim::GoToTab";
  #         };
  #       }
  #       {
  #         context = "(VimControl && !menu) || (!Editor && !Terminal)";
  #         bindings = {
  #           "shift-h" = "vim::GoToPreviousTab";
  #         };
  #       }
  #       {
  #         context = "(VimControl && !menu) || (!Editor && !Terminal)";
  #         unbind = {
  #           "g shift-t" = "vim::GoToPreviousTab";
  #         };
  #       }
  #       {
  #         bindings = {
  #           "cmd-h" = "workspace::ActivatePaneLeft";
  #         };
  #       }
  #       {
  #         context = "Workspace";
  #         unbind = {
  #           "cmd-k cmd-left" = "workspace::ActivatePaneLeft";
  #         };
  #       }
  #       {
  #         bindings = {
  #           "cmd-l" = "workspace::ActivatePaneRight";
  #         };
  #       }
  #       {
  #         context = "Workspace";
  #         unbind = {
  #           "cmd-k cmd-right" = "workspace::ActivatePaneRight";
  #         };
  #       }
  #       {
  #         bindings = {
  #           "cmd-k" = "workspace::ActivatePaneUp";
  #         };
  #       }
  #       {
  #         context = "Workspace";
  #         unbind = {
  #           "cmd-k cmd-up" = "workspace::ActivatePaneUp";
  #         };
  #       }
  #       {
  #         bindings = {
  #           "cmd-j" = "workspace::ActivatePaneDown";
  #         };
  #       }
  #       {
  #         context = "Workspace";
  #         unbind = {
  #           "cmd-k cmd-down" = "workspace::ActivatePaneDown";
  #         };
  #       }
  #       {
  #         context = "AgentPanel";
  #         unbind = {
  #           "cmd-shift-e" = "project_panel::ToggleFocus";
  #         };
  #       }
  #       {
  #         bindings = {
  #           "cmd-t" = "terminal_panel::Toggle";
  #         };
  #       }
  #       {
  #         context = "Workspace";
  #         unbind = {
  #           "ctrl-<" = "terminal_panel::Toggle";
  #         };
  #       }
  #       {
  #         bindings = {
  #           "cmd-e" = "project_panel::Toggle";
  #         };
  #       }
  #       {
  #         context = "ProjectPanel";
  #         bindings = {
  #           "." = "project_panel::ToggleHideHidden";
  #         };
  #       }
  #       {
  #         context = "ProjectPanel && not_editing";
  #         bindings = {
  #           "a" = "project_panel::NewFile";
  #         };
  #       }
  #       {
  #         context = "ProjectPanel && not_editing";
  #         unbind = {
  #           "%" = "project_panel::NewFile";
  #         };
  #       }
  #       {
  #         context = "ProjectPanel && not_editing";
  #         bindings = {
  #           "r" = "project_panel::Rename";
  #         };
  #       }
  #       {
  #         context = "ProjectPanel && not_editing";
  #         unbind = {
  #           "shift-r" = "project_panel::Rename";
  #         };
  #       }
  #       {
  #         context = "ProjectPanel";
  #         bindings = {
  #           "shift-j" = "menu::SelectNext";
  #         };
  #       }
  #       {
  #         context = "ProjectPanel";
  #         unbind = {
  #           "shift-down" = "menu::SelectNext";
  #         };
  #       }
  #       {
  #         context = "ProjectPanel";
  #         bindings = {
  #           "shift-k" = "menu::SelectPrevious";
  #         };
  #       }
  #       {
  #         context = "ProjectPanel";
  #         unbind = {
  #           "shift-up" = "menu::SelectPrevious";
  #         };
  #       }
  #       {
  #         bindings = {
  #           "cmd-d" = "debug_panel::Toggle";
  #         };
  #       }
  #       {
  #         context = "Workspace";
  #         unbind = {
  #           "cmd-shift-d" = "debug_panel::ToggleFocus";
  #         };
  #       }
  #       {
  #         context = "Pane";
  #         bindings = {
  #           "cmd-q" = [
  #             "pane::CloseActiveItem"
  #             {
  #               close_pinned = false;
  #             }
  #           ];
  #         };
  #       }
  #       {
  #         context = "Pane";
  #         unbind = {
  #           "cmd-w" = [
  #             "pane::CloseActiveItem"
  #             {
  #               close_pinned = false;
  #             }
  #           ];
  #         };
  #       }
  #       {
  #         context = "Workspace";
  #         bindings = {
  #           "cmd-q" = [
  #             "pane::CloseActiveItem"
  #             {
  #               close_pinned = false;
  #             }
  #           ];
  #         };
  #       }
  #       {
  #         context = "Workspace";
  #         unbind = {
  #           "cmd-w" = [
  #             "pane::CloseActiveItem"
  #             {
  #               close_pinned = false;
  #             }
  #           ];
  #         };
  #       }
  #       {
  #         unbind = {
  #           "cmd-q" = "zed::Quit";
  #         };
  #       }
  #       {
  #         context = "Editor && (showing_code_actions || showing_completions)";
  #         bindings = {
  #           "tab" = "editor::ContextMenuNext";
  #         };
  #       }
  #       {
  #         context = "Editor && (showing_code_actions || showing_completions)";
  #         unbind = {
  #           "down" = "editor::ContextMenuNext";
  #         };
  #       }
  #       {
  #         context = "Editor && (showing_code_actions || showing_completions)";
  #         bindings = {
  #           "shift-tab" = "editor::ContextMenuPrevious";
  #         };
  #       }
  #       {
  #         context = "Editor && (showing_code_actions || showing_completions)";
  #         unbind = {
  #           "up" = "editor::ContextMenuPrevious";
  #         };
  #       }
  #       {
  #         context = "Editor && showing_signature_help && !showing_completions";
  #         bindings = {
  #           "shift-tab" = "editor::SignatureHelpPrevious";
  #         };
  #       }
  #       {
  #         context = "Editor && showing_signature_help && !showing_completions";
  #         unbind = {
  #           "up" = "editor::SignatureHelpPrevious";
  #         };
  #       }
  #       {
  #         context = "Editor && showing_signature_help && !showing_completions";
  #         bindings = {
  #           "tab" = "editor::SignatureHelpNext";
  #         };
  #       }
  #       {
  #         context = "Editor && showing_signature_help && !showing_completions";
  #         unbind = {
  #           "down" = "editor::SignatureHelpNext";
  #         };
  #       }
  #       {
  #         context = "vim_mode == normal";
  #         bindings = {
  #           "shift-u" = "vim::Redo";
  #         };
  #       }
  #       {
  #         context = "vim_mode == normal";
  #         unbind = {
  #           "ctrl-r" = "vim::Redo";
  #         };
  #       }
  #       {
  #         context = "Pane";
  #         bindings = {
  #           "cmd-shift-l" = "pane::ActivateNextItem";
  #         };
  #       }
  #       {
  #         context = "Pane";
  #         unbind = {
  #           "alt-cmd-right" = "pane::ActivateNextItem";
  #         };
  #       }
  #       {
  #         context = "Pane";
  #         bindings = {
  #           "cmd-shift-h" = "pane::ActivatePreviousItem";
  #         };
  #       }
  #       {
  #         context = "Pane";
  #         unbind = {
  #           "alt-cmd-left" = "pane::ActivatePreviousItem";
  #         };
  #       }
  #     ];
  #   };
  # };
}
