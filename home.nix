{ config, pkgs, ...}:
{
	home.stateVersion = "26.11";
	
	home.packages = with pkgs; [
	 htop
	 rmpc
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
}
