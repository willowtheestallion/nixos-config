{ config, pkgs, ... }:
{
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    btop
    rmpc
    nixfmt
    fuzzel
    wlogout
    waybar
    autotiling-rs
    libnotify
    yt-dlp
    mpv
    fzf
    grim
    slurp
    swappy
    ffmpeg
    wf-recorder
    kdePackages.kdenlive
    wl-clipboard
    sway-contrib.grimshot
    fastfetch
    gh
    yazi
  ];


  programs.git = {
    enable = true;
    #core identity and settings
    settings = {
      user = {
        name = "willowtheestallion";
        email = "stevesamuel272@gmail.com";
      };
      init.defaultBranch = "main";
      push.autoSetupRemote = true;
    };
    lfs.enable = true;
  };
  services.mako.enable = true;
  services.mpd = {
    enable = true;
    musicDirectory = "/home/sam/Music";
    extraConfig = ''
                 audio_output {
                 type "pipewire"
                 name "PipeWire Sound Server"
          
      	}
    '';
  };
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    extraPackages = with pkgs; [
      ripgrep
      fd
    ];

    plugins = with pkgs.vimPlugins; [
      plenary-nvim
      telescope-nvim
    ];

    initLua = ''
      vim.opt.number = true
      vim.opt.relativenumber = true
    '';
  };

}
