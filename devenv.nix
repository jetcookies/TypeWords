{
  pkgs,
  lib,
  ...
}:
{
  languages = {
    javascript = {
      enable = true;
      corepack.enable = true;
      lsp.enable = true;
      npm.enable = true;
      pnpm.enable = true;
      pnpm.install.enable = true;
    };
    typescript = {
      enable = true;
      lsp.enable = true;
    };
  };

  services.caddy = {
    enable = true;
  };


  processes = {
    server = {
      exec = "pnpm run dev";
    };
  };
}
