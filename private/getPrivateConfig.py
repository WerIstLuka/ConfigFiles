#!/bin/python3

import libGetConfig

# to include a directory use `/*` at the end
files = [
	"/home/luka/.config/discord/Local Storage/leveldb/*",
	"/home/luka/.config/discord/settings.json",
	"/home/luka/.config/lutris/*",
	"/home/luka/.config/Mullvad VPN/gui_settings.json",
	"/home/luka/.config/Vencord/settings/*",
	"/home/luka/.local/share/rhythmbox/audioscrobbler/sessions",
	"/home/luka/.local/share/rhythmbox/rhythmdb.xml",
	"/home/luka/.ssh/config",
	"/home/luka/.ssh/id_rsa*",
]

libGetConfig.CopyFiles(files)
