{ pkgs, ... }: 

{
  stylix = {
    enable = true;
    # Valmis skeem paketist base16-schemes:
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
    
    # Taustapilt (soovi korral võib Stylix värvid ka sellest genereerida,
    # kui base16Scheme rida ära jätta):
    # image = ./wallpaper.jpg;

    polarity = "dark"; # "dark" või "light"

    targets = {

    firefox = {
        enable = true;
        # Kui kasutad konkreetseid profiilinimesid (nt pildilt "Isiklik" ja "Kool"),
        # tasub need täpsustada, kui Stylix vaikimisi kõiki ei puuduta:
        profileNames = [ "Isiklik" ];
      };
    };
   };

#    fonts = {
#      monospace = {
#        package = pkgs.nerd-fonts.jetbrains-mono;
#        name = "JetBrainsMono Nerd Font";
#      };
#      sansSerif = {
#        package = pkgs.dejavu_fonts;
#        name = "DejaVu Sans";
#      };
#      serif = {
#        package = pkgs.dejavu_fonts;
#        name = "DejaVu Serif";
#      };
#      sizes = {
#        terminal = 12;
#        applications = 11;
#      };
#    };

}
