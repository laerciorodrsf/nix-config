{ pkgs, ... }: 
{
  programs.git = {
    enable = true;
    settings.user = {
      name = "Laércio Rodrigues";
      email = "302305945+laerciorodrsf@users.noreply.github.com";
    };
    settings.alias = {
      cm = "commit";
      co = "checkout";
      s = "status";
    };
  };
}