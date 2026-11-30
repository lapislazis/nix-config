{
  config,
  lib,
  pkgs,
  ...
}:
let
  grammars = config.plugins.treesitter.package.builtGrammars;
in
{
  plugins = {
    neo-tree.enable = true;
    noice.enable = true;
    oil.enable = true;
    telescope.enable = true;
  };

  globals = {
    mapleader = " ";
  };

  opts = {
    background = "light";

    termguicolors = true;
    wrap = false;
    number = true;
    relativenumber = true;
    signcolumn = "yes";

    shiftwidth = 4;
    tabstop = 4;
    softtabstop = 4;
    expandtab = false;
    smartindent = true;
    list = true;

    swapfile = false;
    backup = false;
    undofile = true;
    undodir = lib.nixvim.mkRaw ''vim.fn.stdpath("data") .. "/neovim/undodir"'';

    hlsearch = false;
    incsearch = true;

    # Fix cursor colour
    guicursor = "n-v-c-sm:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor,t:block-blinkon500-blinkoff500-TermCursor";

  };

  colorschemes.base16 = {
    enable = true;

    colorscheme = {
      base00 = "#f4e7d7";
      base01 = "#EBD9C3";
      base02 = "#5c5854";
      base03 = "#96836a";
      base04 = "#1b1a18";
      base05 = "#1b1a18";
      base06 = "#1b1a18";
      base07 = "#5c5854";
      base08 = "#d10541";
      base09 = "#346600";
      base0A = "#696e00";
      base0B = "#965c00";
      base0C = "#0a784e";
      base0D = "#2b4c8c";
      base0E = "#715c0f";
      base0F = "#614e00";
    };

    settings = {
      # transparent_background = true;
      # no_italic = true;
      # no_bold = true;
      # theme = lotus;
    };
  };

  diagnostic.settings = {
    virtual_text.enable = true;
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>fp";
      action = lib.nixvim.mkRaw ''require("telescope.builtin").find_files'';

      options = {
        silent = true;
        desc = "Find files";
      };
    }
    {
      mode = "n";
      key = "<leader>ff";
      action = lib.nixvim.mkRaw ''require("telescope.builtin").live_grep'';

      options = {
        silent = true;
        desc = "Live grep";
      };
    }
    {
      mode = "n";
      key = "<leader>fe";
      action = lib.nixvim.mkRaw ''function() vim.cmd.Neotree("toggle") end'';

      options = {
        silent = true;
        desc = "Toggle file tree";
      };
    }
    {
      mode = "n";
      key = "-";
      action = ":Oil<CR>";
    }
  ];

  files."ftplugin/nix.lua".localOpts = {
    shiftwidth = 2;
    tabstop = 2;
    softtabstop = 2;
    expandtab = true;
  };

  files."ftplugin/json.lua".localOpts = {
    shiftwidth = 2;
    tabstop = 2;
    softtabstop = 2;
    expandtab = true;
  };

  files."ftplugin/css.lua".localOpts = {
    shiftwidth = 2;
    tabstop = 2;
    softtabstop = 2;
    expandtab = true;
  };

  files."ftplugin/html.lua".localOpts = {
    shiftwidth = 2;
    tabstop = 2;
    softtabstop = 2;
    expandtab = true;
  };

  files."ftplugin/astro.lua".localOpts = {
    shiftwidth = 2;
    tabstop = 2;
    softtabstop = 2;
    expandtab = true;
  };

  files."ftplugin/typescript.lua".localOpts = {
    shiftwidth = 2;
    tabstop = 2;
    softtabstop = 2;
    expandtab = true;
  };

  files."ftplugin/javascript.lua".localOpts = {
    shiftwidth = 2;
    tabstop = 2;
    softtabstop = 2;
    expandtab = true;
  };

  files."ftplugin/rust.lua".localOpts = {
    expandtab = false;
  };

  plugins.mini-icons = {
    enable = true;
    mockDevIcons = true;
  };

  plugins.treesitter = {
    enable = true;
    highlight.enable = true;
    indent.enable = true;

    grammarPackages = [
      grammars.astro
      grammars.bash
      grammars.css
      grammars.gleam
      grammars.go
      grammars.javascript
      grammars.json
      grammars.just
      grammars.lua
      grammars.markdown
      grammars.nix
      grammars.qmljs
      grammars.ruby
      grammars.rust
      grammars.svelte
      grammars.toml
      grammars.typescript
      grammars.xml
      grammars.yaml
    ];
  };

  plugins.conform-nvim = {
    enable = true;

    settings = {
      format_on_save = {
        timeout_ms = 500;
        lsp_format = "fallback";
      };

      formatters_by_ft = {
        astro = [ "prettier" ];
        css = [ "prettier" ];
        gleam = [ "gleam" ];
        go = [ "gofmt" ];
        html = [ "prettier" ];
        javascript = [ "prettier" ];
        json = [ "prettier" ];
        nix = [ "nixfmt" ];
        qml = [ "qmlformat" ];
        ruby = [ "rufo" ];
        rust = [ "rustfmt" ];
        svelte = [ "prettier" ];
        typescript = [ "prettier" ];
      };

      formatters = {
        gleam.command = lib.getExe pkgs.gleam;
        gofmt.command = lib.getExe' pkgs.go "gofmt";
        nixfmt.command = lib.getExe pkgs.nixfmt;
        prettier.command = lib.getExe pkgs.prettier;
        qmlformat.command = lib.getExe' pkgs.kdePackages.qtdeclarative "qmlformat";
        rufo.command = lib.getExe pkgs.rufo;
        rustfmt.command = lib.getExe pkgs.rustfmt;
      };
    };
  };

  plugins.lsp = {
    enable = true;

    servers = {
      astro.enable = true;
      gleam.enable = true;
      gopls.enable = true;
      html.enable = true;
      jsonls.enable = true;
      nixd.enable = true;
      svelte.enable = true;
      tailwindcss.enable = true;
      ts_ls.enable = true;
    };

    servers.rust_analyzer = {
      enable = true;
      installCargo = true;
      installRustc = true;
    };

    servers.cssls = {
      enable = true;
      settings.css.lint.unknownAtRules = "ignore";
    };

    servers.qmlls = {
      enable = true;

      cmd = [
        (lib.getExe' pkgs.kdePackages.qtdeclarative "qmlls")
        "-E"
      ];
    };
  };

  plugins.blink-cmp = {
    enable = true;

    settings.keymap = {
      preset = "enter";
      "<Tab>" = [ "select_next" ];
      "<S-Tab>" = [ "select_prev" ];
    };
  };

  extraPackages = [
    pkgs.ripgrep
  ];

}
