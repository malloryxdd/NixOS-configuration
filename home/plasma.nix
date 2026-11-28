{ lib, configDir, inputs, pkgs, profile, ... }:
{
	imports = [ inputs.plasma-manager.homeModules.plasma-manager ];
	programs.plasma = {
		enable = true;
		workspace = {
			clickItemTo = "select";
			widgetStyle = "Windows";
			colorScheme = "nordicbluish";
			cursor.theme = "Nordic-cursors";
			iconTheme = "Nordic-bluish";
			splashScreen.theme = "Nordic-bluish";
			wallpaperSlideShow = {
				path = "${configDir}/home/wallpapers";
				interval = 450;
			};
		};
		configFile = {
			"kdeglobals"."General"."TerminalApplication" = "kitty";
			"kdeglobals"."General"."TerminalService" = "kitty.desktop";
		};
		panels = [
			{
				location = "top";
				height = 25;
				floating = false;
				hiding = "none";
				lengthMode = "fill";
				screen = "all";
				widgets = [
					{
						kickoff = {
							icon = "nix-snowflake-white";
							sortAlphabetically = true;
						};
					} 
					"org.kde.milou"
					"org.kde.plasma.timer"
					"org.kde.plasma.weather"
					"org.kde.plasma.panelspacer"
					{
						name = "plasmusic-toolbar";
						config.General = {
							preferredSource = "spotify";
						};
					}
					"org.kde.plasma.systemtray"
					{
						systemMonitor = {
							title = "CPU";
							displayStyle = "org.kde.ksysguard.piechart";
							sensors = [{ name = "cpu/all/usage"; color = "180,190,254"; label = "CPU"; }];
						};
					}
					{
						systemMonitor = {
							title = "RAM";
							displayStyle = "org.kde.ksysguard.piechart";
							sensors = [{ name = "memory/physical/usedPercent"; color = "180,190,254"; label = "RAM"; }];
						};
					}
					{
						digitalClock = {
							date.enable = false;
							time.format = "24h";
							calendar.firstDayOfWeek = "monday";
						};
					}
				];
			}
			{
				location = "bottom";
				height = 45;
				floating = false;
				hiding = "dodgewindows";
				screen = "all";
				lengthMode = "fit";
				widgets = [
					{
						iconTasks = {
							launchers = [
								"applications:org.kde.dolphin.desktop"
								"applications:librewolf.desktop"
								"applications:spotify.desktop"
							] ++ lib.optionals (profile == "gaming") [
								"applications:discord.desktop"
								"applications:steam.desktop"
								"applications:heroic.desktop"
							];
							appearance.showTooltips = true;
						};
					}
				];
			}
		];

		fonts = {
			general = {
				family = "Iosevka Nerd Font";
				pointSize = 16;
			};
			fixedWidth = {
				family = "Iosevka Nerd Font";	
				pointSize = 16;
			};
			windowTitle = {
				family = "Iosevka Nerd Font";
				pointSize = 16;
			};
			small = {
				family = "Iosevka Nerd Font";
				pointSize = 14;
			};
			menu = {
				family = "Iosevka Nerd Font";
				pointSize = 16;
			};
		};
	};
}
