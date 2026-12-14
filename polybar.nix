{ pkgs, ... }:
{

  xsession.windowManager.i3 = {
    enable = true;
    config = {
      bars = [ ];
      startup = [
        {
          command = "systemctl --user restart polybar";
          always = true;
          notification = false;
        }
      ];
    };
  };

  services.polybar = {
    enable = true;
    package = pkgs.polybar.override {
      i3Support = true;
      pulseSupport = true;
    };
    script = "polybar main &";
    config = {
      "colors" = {
        background = "#3b4252";
        foreground = "#dfdfdf";
        primary = "#5294e2";
      };
      "bar/main" = {
        width = "100%";
        height = "24pt";
        background = "\${colors.background}";
        foreground = "\${colors.foreground}";
        separator = " | ";
        separator-foreground = "#666666";
        "font-0" = "monospace:size=10";
        "modules-left" = "i3";
        "modules-center" = "date";
        "modules-right" = "pulseaudio battery memory cpu";
      };
      "module/i3" = {
        type = "internal/i3";
        "label-focused" = "%index%";
        "label-focused-foreground" = "\${colors.primary}";
        "label-focused-padding" = 1;
        "label-unfocused" = "%index%";
        "label-unfocused-padding" = 1;
      };
      "module/date" = {
        type = "internal/date";
        interval = 1;
        date = "%Y-%m-%d %H:%M";
        label = "%date%";
      };
      "module/pulseaudio" = {
        type = "internal/pulseaudio";
        "label-volume" = "VOL %percentage%%";
        "label-muted" = "muted";
      };
      "module/memory" = {
        type = "internal/memory";
        label = "RAM %percentage_used%%";
      };
      "module/cpu" = {
        type = "internal/cpu";
        label = "CPU %percentage%%";
      };
      "module/battery" = {
	type = "internal/battery";
	battery = "BAT0";
	adapter = "AC";
	full-at = "98";

	label-charging = "CHR %percentage%%";
	label-discharging = "BAT %percentage%%";
          label-full = "FULL %percentage%%";
        };
    };
  };
}
