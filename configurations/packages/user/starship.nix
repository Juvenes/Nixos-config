{ ... }:

{
    programs.starship = {
        enable = true;
        enableFishIntegration = true;
        enableBashIntegration = true;

        settings = {
            add_newline = true;
            format = builtins.concatStringsSep "" [
                # Left: directory + git
                "$os"
                "$directory"
                "$git_branch"
                "$git_status"
                "$git_state"

                # Separator
                "$fill"

                # Right: language / infra context + meta
                "$nix_shell"
                "$docker_context"
                "$kubernetes"
                "$terraform"
                "$python"
                "$rust"
                "$nodejs"
                "$lua"
                "$package"
                "$cmd_duration"
                "\n"

                # Line 2: prompt character
                "$jobs"
                "$sudo"
                "$character"
            ];

            os = {
                disabled = false;
                format = "[$symbol ]($style)";
                symbols.NixOS = "";
            };

            # ── Directory ────────────────────────────────────────────────
            directory = {
                truncation_length = 3;
                truncate_to_repo = true;
                format = "[$path]($style)[$read_only]($read_only_style) ";
                read_only = "  ";

                substitutions = {
                    "Documents" = "󰈙 ";
                    "Downloads" = " ";
                    "Music" = "󰝚 ";
                    "Pictures" = " ";
                    ".dotfiles" = "󱂵 ";
                };
            };

            # ── Git ──────────────────────────────────────────────────────
            git_branch = {
                symbol = "";
                format = "[$symbol $branch(:$remote_branch)]($style) ";
                truncation_length = 30;
            };

            git_status = {
                format = "([$all_status$ahead_behind]($style))";
                conflicted = " ";
                ahead = " ⇡\${count}";
                behind = " ⇣\${count}";
                diverged = " ⇕⇡\${ahead_count}⇣\${behind_count}";
                untracked = " ?";
                stashed = " 󰏗";
                modified = " !";
                staged = " +";
                renamed = " »";
                deleted = " ✘";
            };

            git_state = {
                format = " \\([$state( $progress_current/$progress_total)]($style)\\)";
                rebase = "REBASING";
                merge = "MERGING";
                cherry_pick = "PICKING";
            };

            fill.symbol = " ";

            nix_shell = {
                symbol = "";
                format = "[$symbol $state( \\($name\\))]($style) ";
                impure_msg = "impure";
                pure_msg = "pure";
            };

            kubernetes = {
                disabled = false;
                symbol = "󱃾";
                format = "[$symbol $context(/$namespace)]($style) ";
                detect_files = [ "k8s" "kubernetes" ];
                detect_folders = [ "k8s" "kubernetes" ];
            };

            docker_context = {
                symbol = "";
                format = "[$symbol $context]($style) ";
                only_with_files = true;
                detect_files = [ "docker-compose.yml" "docker-compose.yaml" "Dockerfile" ];
            };

            terraform = {
                symbol = "󱁢";
                format = "[$symbol $workspace]($style) ";
                detect_files = [ ".terraform" "*.tf" ];
            };

            python = {
                symbol = "";
                format = "[$symbol \${version}( \\($virtualenv\\))]($style) ";
                detect_extensions = [ "py" ];
            };

            rust = {
                symbol = "";
                format = "[$symbol $version]($style) ";
            };

            nodejs = {
                symbol = "";
                format = "[$symbol $version]($style) ";
            };

            lua = {
                symbol = "";
                format = "[$symbol $version]($style) ";
            };

            package = {
                symbol = "󰏗";
                format = "[$symbol $version]($style) ";
            };

            cmd_duration = {
                min_time = 2000;
                format = "[󰔛 $duration]($style) ";
                show_notifications = true;
                min_time_to_notify = 30000;
            };

            jobs = {
                symbol = "󰜎 ";
                format = "[$symbol$number]($style) ";
                threshold = 1;
            };

            username.disabled = true;
            hostname.disabled = true;
            git_metrics.disabled = true;
            status.disabled = true;
        };
    };
}
