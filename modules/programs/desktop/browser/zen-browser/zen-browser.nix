{ inputs, self, ... }:

{
  flake.modules.homeManager.zen-browser = { lib, pkgs, ... }: {
    imports = [ inputs.zen-browser.homeModules.beta ];

    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;

      # Set native messaging hosts for browser-application communication
      nativeMessagingHosts = [ pkgs.firefoxpwa ];

      profiles.default = {
        settings = {
          "zen.tabs.vertical.right-side" = true;
          "zen.view.use-single-toolbar" = false;
          "zen.welcome-screen.seen" = true;
        };

        search = {
          force = true;
          default = "ddg";
        };

        containersForce = true; # Delete containers not declared here
        containers = {
          "Personal" = {
            color = "blue";
            icon = "fingerprint";
            id = 1;
          };
          "University" = {
            icon = "briefcase";
            id = 2;
          };
        };

        spacesForce = true; # Delete spaces not declared here
        spaces = {
          "Personal" = {
            position = 1000;
            icon = "👤";
            container = 1; # Personal

            pins = {
              "NixOS Search" = {
                url = "https://search.nixos.org/options?channel=unstable";
                position = 1001;
              };
            };
          };
          "Metafor" = {
            position = 2000;
            icon = "☦️";
            container = 2; # University

            pins = {
              "Flang AST" = {
                url = "https://github.com/llvm/llvm-project/blob/release/22.x/flang/include/flang/Parser/parse-tree.h";
                position = 2001;
              };
              "Fortran Grammar" = {
                url = "https://flang.llvm.org/docs/f2018-grammar.html";
                position = 2002;
              };
              "Notion" = {
                url = "https://app.notion.com";
                position = 2003;
              };
            };
          };
          "University" = {
            position = 3000;
            icon = "🏛️";
            container = 2; # University

            pins = {
              "Google Classroom" = {
                url = "https://classroom.google.com";
                position = 3001;
              };
              "Google Drive" = {
                url = "https://drive.google.com";
                position = 3002;
              };
            };
          };
        };

        pinsForce = true;

        # Essentials
        pins = {
          "Personal.Gemini" = {
            url = "https://gemini.google.com";
            position = 101;
            isEssential = true;
            container = 1; # Personal
          };
          "Personal.GitHub" = {
            url = "https://github.com";
            position = 102;
            isEssential = true;
            container = 1; # Personal
          };
          "Uni.Gemini" = {
            url = "https://gemini.google.com";
            position = 201;
            isEssential = true;
            container = 2; # University
          };
          "Uni.GitHub" = {
            url = "https://github.com";
            position = 202;
            isEssential = true;
            container = 2; # University
          };
          "Uni.Moodle" = {
            url = "https://moodle2627.up.pt";
            position = 203;
            isEssential = true;
            container = 2; # University
          };
          "Uni.Sigarra" = {
            url = "https://sigarra.up.pt/feup";
            position = 204;
            isEssential = true;
            container = 2; # University
          };
        };

        # Set theme (Catppuccin)
        presets.catppuccin = {
          enable = true;
          flavor = "Mocha";
          accent = "Blue";
        };

        # Set placement of extension buttons
        extensionButtons = {
          zen-sidebar-top-buttons = [
            "{446900e4-71c2-419f-a6a7-df9c091e268b}" # Bitwarden
          ];
        };
      };

      policies.ExtensionSettings = lib.mkMerge [
        # Install extensions
        (self.lib.mkExtensionSettings {
          "uBlock0@raymondhill.net" = "ublock-origin";
          "{446900e4-71c2-419f-a6a7-df9c091e268b}" = "bitwarden-password-manager";
          "87677a2c52b84ad3a151a4a72f5bd3c4@jetpack" = "grammarly-1";
        })

        # Additional settings
        {
          "{446900e4-71c2-419f-a6a7-df9c091e268b}".private_browsing = true; # Allow Bitwarden to run in private windows
        }
      ];
    };
  };
}
