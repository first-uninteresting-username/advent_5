{pkgs, ...}: {
  packages = with pkgs; [
    git
    vscode-langservers-extracted
    emmet-language-server
    superhtml
    prettier
  ];

  git-hooks.hooks = {
    check-added-large-files.enable = true;
    check-merge-conflicts.enable = true;
    detect-private-keys.enable = true;
    end-of-file-fixer = {
      enable = true;
      excludes = ["devenv.lock"];
    };
    trim-trailing-whitespace.enable = true;
    check-json.enable = true;
    check-yaml.enable = true;
    alejandra.enable = true;
  };

  scripts.preview.exec = ''
    ${pkgs.live-server}/bin/live-server "$DEVENV_ROOT/src" -o -H 127.0.0.1 -p 8081
  '';
}
