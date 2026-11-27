{ pkgs, ... }:
{
  configs.bqf = {
    plugins = with pkgs.vimPlugins; [
      nvim-bqf
    ];

    setup.args = {
      auto_enable = true;
      auto_resize_height = true;
      preview = {
        win_height = 12;
        win_vheight = 12;
        delay_syntax = 80;
        border = "rounded";
      };
      filter = {
        fzf = {
          action_for = {
            "ctrl-s" = "split";
            "ctrl-v" = "vsplit";
            "ctrl-t" = "tab drop";
          };
          extra_opts = [ "--bind" "ctrl-o:toggle-all" "--prompt" "> " ];
        };
      };
    };
  };
}
