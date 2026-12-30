{ config, pkgs, ... }:

{


   programs.git = {
    enable = true;
    settings.user = {
      name = "meelisdev";
      email = "meeliskriiva@gmail.com";
    };
  };


}
