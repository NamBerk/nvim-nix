{ pkgs, nix2nvimrc, ... }:
{
  configs."grug-far" = {
    plugins = with pkgs.vimPlugins; [
      grug-far-nvim
    ];
    setup.args = {
      headerMaxWidth = 80;
    };
    keymaps = map (nix2nvimrc.toKeymap { silent = true; }) [
      [
        "n"
        "<leader>sr"
        "<Cmd>GrugFar<CR>"
        { desc = "Search and Replace (GrugFar)"; }
      ]
      [
        "v"
        "<leader>sr"
        "<Cmd>lua require('grug-far').with_visual_selection()<CR>"
        { desc = "Search and Replace selection"; }
      ]
    ];
  };
}
