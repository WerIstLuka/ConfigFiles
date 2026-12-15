#!/bin/python3

import libGetConfig

# to include a directory use `/*` at the end
files = [
	"/home/luka/.bash_history",
	"/home/luka/.config/discord/Local Storage/leveldb/*",
	"/home/luka/.config/discord/settings.json",
	"/home/luka/.config/lutris/*",
	"/home/luka/.config/micro/buffers/history",
	"/home/luka/.config/Mullvad VPN/gui_settings.json",
	"/home/luka/.config/Vencord/settings/*",
	"/home/luka/.local/share/PrismLauncher/accounts.json",
	"/home/luka/.local/share/PrismLauncher/multimc.cfg",
	"/home/luka/.local/share/PrismLauncher/prismlauncher.cfg",
	"/home/luka/.local/share/PrismLauncher/prismlauncher_update.cfg",
	"/home/luka/.local/share/rhythmbox/audioscrobbler/sessions",
	"/home/luka/.local/share/rhythmbox/rhythmdb.xml",
	"/home/luka/.local/share/zoxide/db.zo",
	"/home/luka/.ssh/config",
	"/home/luka/.ssh/id_rsa*",

]

libGetConfig.CopyFiles(files)
